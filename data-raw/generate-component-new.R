library(dplyr)

options(calcite.overwrite = TRUE)

# The generated files (`R/calcite_*.R`, `inst/www/calcite-*.js`) are committed,
# so `file.exists()` is already TRUE on any re-run from a clean checkout. To
# avoid silently clobbering manual edits, the guards below refuse to overwrite
# unless the user explicitly opts in with `options(calcite.overwrite = TRUE)`
# (or `Sys.setenv(CALCITE_OVERWRITE = "true")`).
.overwrite_ok <- isTRUE(getOption("calcite.overwrite", FALSE)) ||
  isTRUE(tolower(Sys.getenv("CALCITE_OVERWRITE")) %in% "true")

json_raw <- yyjsonr::read_json_conn("https://unpkg.com/@esri/calcite-components@5.2.0/dist/docs/docs.json")

components_raw <- json_raw[["components"]] |>
  tibble::as_tibble()




api_json_raw <- yyjsonr::read_json_conn(
  "https://unpkg.com/@esri/calcite-components@5.2.0/dist/docs/api.json"
)


component_names <- yyjsonr::read_json_conn(
  "https://unpkg.com/@esri/calcite-components@5.2.0/dist/docs/api.json"
)[[c("modules", "declarations")]] |>
  dplyr::bind_rows() |>
  dplyr::filter(kind == 'class', name != 'TimeController') |>
  pull(name)


exclude <- c("usage", "dependents", "dependencies", "dependencyGraph", "parts", "listeners", "filePath", "readme", "overview", "encapsulation", "styles", "docsTags", "methods")

# `props`, `events` and `slots` come back from yyjsonr either as a data.frame
# or as an empty list (components with none of them). `nrow(list())` is NULL,
# so the later `!is.null(x) && nrow(x)` guard fails with
# "invalid 'y' type in 'x && y'" (and pmap_chr stops at index i). Normalize to
# a data.frame up front.
.as_df <- function(x) {
  if (is.null(x)) return(NULL)
  if (is.data.frame(x)) return(x)
  if (is.list(x) && !length(x)) return(NULL)
  tryCatch(as.data.frame(x), error = function(e) NULL)
}

components <- components_raw |>
  select(-exclude) |>
  mutate(
    deprecation = tidyr::replace_na(deprecation, ""),
    fn_name = heck::to_snek_case(tag),
    name = component_names
  ) |>
  select(name, fn_name, tag, docs, props, events, slots, deprecation) |>
  mutate(
    props = lapply(props, .as_df),
    events = lapply(events, .as_df),
    slots = lapply(slots, .as_df),
    across(where(is.character), \(.x) gsub("\n", " ", .x))
  )

components <- filter(components, !(fn_name %in% c(
  'calcite_accordion',
  'calcite_accordion_item',
  'calcite_action_group',
  'calcite_action',
  'calcite_alert',
  'calcite_block',
  'calcite_button',
  'calcite_date_picker',
  'calcite_dropdown',
  'calcite_dropdown_item',
  'calcite_input_message',
  'calcite_input_number',
  'calcite_input_text',
  'calcite_label',
  'calcite_link',
  'calcite_list',
  'calcite_list_item',
  'calcite_meter',
  'calcite_notice',
  'calcite_option',
  'calcite_panel',
  'calcite_segmented_control',
  'calcite_segmented_control_item',
  'calcite_select',
  'calcite_shell',
  'calcite_slider',
  'calcite_switch',
  'calcite_tile_group',
  'calcite_tile'
)))

# for now we filter out all of the components that have an API reference page
resps <- lapply(
  paste0("https://developers.arcgis.com/calcite-design-system/components/", gsub("calcite-", "", components$tag, fixed = TRUE)),
  \(url) {
    httr2::request(url) |>
      httr2::req_error(\(.x) FALSE)
  }
) |>
  httr2::req_perform_parallel()

has_api_ref_page <- !vapply(resps, httr2::resp_is_error, logical(1))

components <- components[has_api_ref_page, ]

make_prop_table <- function(.x) {
  md <- .x |>
    select(-any_of(c("complexType", "values", "docsTags", "values"))) |>
    select(Name = name, Attribute = attr, Description = docs, Values = type, `Reflects to Attribute` = reflectToAttr) |>
    mutate(
      across(where(is.character), \(.x) gsub("\n", " ", .x)),
      across(where(is.character), \(.x) ifelse(grepl("\\{|\\}|\\[|<", .x), "Check API reference", .x))
    ) |>
    knitr::kable()

  md_tbl <- paste("#' ", md, collapse = "\n")

  sprintf(
    "#' ## Properties\n\n#' The following properties are provided by this component: \n\n%s",
    md_tbl
  )
}

make_event_table <- function(.x) {
  md <- .x |>
    select(Event = event, Description = docs) |>
    mutate(across(where(is.character), \(.x) stringr::str_replace_all(.x, "\n+", " "))) |>
    knitr::kable()

  md_tbl <- paste("#' ", md, collapse = "\n")

  sprintf(
    "#' ## Events\n\n#' The following events are observed by shiny:\n\n%s",
    md_tbl
  )
}


make_slot_table <- function(.x) {
  md <- .x |>
    mutate(name = if_else(nzchar(name), name, "Default (unnamed)")) |>
    rename(Slot = name, Description = docs) |>
    knitr::kable()

  md_tbl <- paste("#' ", md, collapse = "\n")

  sprintf(
    "#' ## Slots\n\n#' The following slots are provided by this component: \n\n%s",
    md_tbl
  )
}

make_tables <- function(.props, .events, .slots) {
  tbls_vec <- character()

  if (!is.null(.props) && !rlang::is_empty(.props)) {
    tbls_vec <- append(tbls_vec, make_prop_table(.props))
  }

  if (!is.null(.events) && !rlang::is_empty(.events)) {
    tbls_vec <- append(tbls_vec, make_event_table(.events))
  }

  if (!is.null(.slots) && !rlang::is_empty(.slots)) {
    tbls_vec <- append(tbls_vec, make_slot_table(.slots))
  }

  paste(tbls_vec, collapse = "\n\n")
}

.fmt <- brio::read_file("data-raw/component-fmt.txt")

# --- Build a component function with explicit arguments ----------------------

# `slots` (like `props`/`events` in the docs JSON) can come back from
# yyjsonr either as a data.frame or as an empty list when the component has no
# slots. `nrow(list())` returns NULL, which makes `!is.null(slots) && nrow(slots)`
# fail with "invalid 'y' type in 'x && y'". Normalize to a data.frame first.
.to_snake <- function(x) {
  x <- gsub("([a-z0-9])([A-Z])", "\\1_\\2", x, perl = TRUE)
  x <- gsub("([A-Z]+)([A-Z][a-z])", "\\1_\\2", x, perl = TRUE)
  tolower(x)
}

# Parse the `type` field into a character vector when it is an enum of strings
.parse_enum <- function(type) {
  if (is.null(type) || is.na(type)) return(character())
  parts <- trimws(strsplit(type, "|", fixed = TRUE)[[1]])
  quoted <- grepl('^".*"$', parts)
  if (length(parts) >= 1 && any(quoted) && all(quoted | parts == "")) {
    gsub('^"|"$', "", parts[quoted])
  } else {
    character()
  }
}

# Known enumerations for named calcite types used in the docs.
NAMED_ENUMS <- list(
  Scale = c("s", "m", "l"),
  Status = c("invalid", "valid", "idle"),
  Alignment = c("start", "center", "end"),
  OverlayPositioning = c("absolute", "fixed"),
  FlipContext = c("both", "start", "end"),
  HeadingLevel = c("1", "2", "3", "4", "5", "6"),
  DisplayMode = c("float", "overlay", "dock"),
  TabPosition = c("top", "bottom"),
  HourFormat = c("user", "12", "24"),
  NumberingSystem = c("arab", "arabext", "latn"),
  LogicalFlowPosition = c("inline-start", "inline-end", "block-start", "block-end"),
  LogicalPlacement = c(
    "top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end",
    "left", "right"
  ),
  MenuPlacement = c(
    "top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end",
    "left", "left-start", "left-end", "right", "right-start", "right-end"
  ),
  OffsetStyle = c("user", "gmt", "utc"),
  Layout = c("inline", "grid", "horizontal", "vertical"),
  ArrowType = c("full", "partial", "none"),
  AutoplayType = c("on", "off", "paused"),
  TabLayout = c("inline", "center"),
  InputPlacement = c("start", "end"),
  PaginationPosition = c("top", "bottom"),
  TimeZoneMode = c("offset", "name")
)

# Return the checkmate assertion call (character scalar) for an argument given
# its type, or NULL when no safe check can be produced.
.validation_for <- function(arg, type) {
  if (is.null(type) || is.na(type)) return(NULL)
  type <- gsub("&#124;", "|", type, fixed = TRUE)
  parts <- trimws(strsplit(type, "|", fixed = TRUE)[[1]])

  enum <- .parse_enum(type)
  if (length(enum)) {
    choices <- paste0('"', enum, '"', collapse = ", ")
    return(paste0(
      "checkmate::assertChoice(", arg, ", choices = c(", choices,
      "), null.ok = TRUE)"
    ))
  }

  for (nm in names(NAMED_ENUMS)) {
    if (nm %in% parts) {
      choices <- paste0('"', NAMED_ENUMS[[nm]], '"', collapse = ", ")
      return(paste0(
        "checkmate::assertChoice(", arg, ", choices = c(", choices,
        "), null.ok = TRUE)"
      ))
    }
  }

  if (identical(parts, "boolean") ||
      (all(parts %in% c("boolean", "undefined")) && "boolean" %in% parts)) {
    return(paste0("checkmate::assertFlag(", arg, ", null.ok = TRUE)"))
  }
  if (identical(parts, "number") ||
      (all(parts %in% c("number", "undefined")) && "number" %in% parts)) {
    return(paste0("checkmate::assertNumber(", arg, ", null.ok = TRUE)"))
  }
  if (identical(parts, "string") ||
      (all(parts %in% c("string", "undefined", "IconName")) &&
        "string" %in% parts)) {
    return(paste0("checkmate::assertString(", arg, ", null.ok = TRUE)"))
  }
  NULL
}

# Returns the lines of the R function (signature + body) for one component.
make_component_function <- function(tag, fn_name, props, slots) {
  dep_name <- paste0(tag, "-binding")
  script <- paste0(tag, ".js")

  prop_args <- character()
  prop_entries <- character()
  validations <- c("checkmate::assertString(id, null.ok = TRUE)")

  if (!is.null(props) && nrow(props)) {
    for (i in seq_len(nrow(props))) {
      nm <- .to_snake(props$name[i])
      attr_name <- props$attr[i]
      type <- props$type[i]

      prop_args <- c(prop_args, paste0("  ", nm, " = NULL"))

      if (!is.na(attr_name) && nzchar(attr_name) && attr_name != "NA") {
        key <- if (grepl("-", attr_name)) paste0("`", attr_name, "`") else attr_name
        prop_entries <- c(prop_entries, paste0("    ", key, " = ", nm))
      } else {
        prop_entries <- c(prop_entries, paste0("    ", nm, " = ", nm))
      }

      v <- .validation_for(nm, type)
      if (!is.null(v)) {
        validations <- c(validations, v)
      }
    }
  }

  slot_args <- character()
  slot_content <- character()
  if (!is.null(slots) && nrow(slots)) {
    for (i in seq_len(nrow(slots))) {
      s <- slots$name[i]
      if (!nzchar(s)) next
      s_arg <- gsub("-", "_", s)
      if (s_arg %in% .to_snake(props$name)) next
      slot_args <- c(slot_args, paste0("  ", s_arg, " = NULL"))
      slot_content <- c(slot_content, paste0('    add_slot(', s_arg, ', "', s, '")'))
    }
  }

  sig <- c("  ...", "  id = NULL", prop_args, slot_args)

  lines <- c(
    paste0(fn_name, " <- function("),
    paste0(sig[-length(sig)], ","),
    sig[length(sig)],
    ") {"
  )

  if (length(validations)) {
    lines <- c(lines, "", "  # Validate arguments", validations)
  }

  entries <- c("    id = id", prop_entries)
  if (length(entries) > 1L) {
    entries[-length(entries)] <- paste0(entries[-length(entries)], ",")
  }

  lines <- c(
    lines,
    "",
    "  # Build attributes list",
    "  attribs <- compact(list(",
    entries,
    "  ))",
    "",
    "  # Get extra content from dots",
    "  attribs_extra <- rlang::dots_list(...)",
    "  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])",
    "  attribs <- clean_attribs(attribs)"
  )

  if (length(slot_content)) {
    sc <- slot_content
    if (length(sc) > 1L) sc[-length(sc)] <- paste0(sc[-length(sc)], ",")
    lines <- c(
      lines,
      "",
      "  # Collect slot content",
      "  slot_content <- compact(list(",
      sc,
      "  ))"
    )
  }

  lines <- c(
    lines,
    "",
    "  # Custom binding for the component",
    "  component_binding <- htmltools::htmlDependency(",
    paste0('    name = "', dep_name, '",'),
    "    version = calcite_version(),",
    '    src = c(file = system.file("www", package = "calcite")),',
    paste0('    script = "', script, '"'),
    "  )",
    "",
    "  res <- htmltools::tag(",
    paste0('      "', tag, '",'),
    "      c(",
    "        attribs,",
    if (length(slot_content)) "        slot_content," else NULL,
    "        list(calcite_dependency(), component_binding)",
    "      )",
    "    )",
    "",
    '  class(res) <- c("calcite_component", class(res))',
    "  res",
    "}"
  )

  paste(lines, collapse = "\n")
}


# Build the @param documentation lines for one component: id, each property
# (snake_case arg -> its description) and each named slot, mirroring the
# hand-written components.
make_component_params <- function(props, slots) {
  lines <- c("#' @param id Component ID (required for Shiny reactivity)")

  if (!is.null(props) && nrow(props)) {
    for (i in seq_len(nrow(props))) {
      nm <- .to_snake(props$name[i])
      desc <- props$docs[i]
      desc <- gsub("\\s+", " ", desc)
      desc <- trimws(desc)
      if (!nzchar(desc)) desc <- "Component property."
      lines <- c(lines, paste0("#' @param ", nm, " ", desc))
    }
  }

  if (!is.null(slots) && nrow(slots)) {
    for (i in seq_len(nrow(slots))) {
      s <- slots$name[i]
      if (!nzchar(s)) next
      s_arg <- gsub("-", "_", s)
      if (!is.null(props) && s_arg %in% .to_snake(props$name)) next
      desc <- slots$docs[i]
      desc <- gsub("\\s+", " ", desc)
      desc <- trimws(desc)
      if (!nzchar(desc)) desc <- "Slot content."
      lines <- c(lines, paste0("#' @param ", s_arg, " ", desc))
    }
  }

  paste(lines, collapse = "\n")
}

# Build an executable @examples body for one component, showing a few
# representative properties and its slots (mirrors the hand-written docs).
make_component_example <- function(fn_name, props, slots) {
  demo_value <- function(type) {
    if (is.null(type) || is.na(type)) return(NA_character_)
    t <- gsub("&#124;", "|", type, fixed = TRUE)
    parts <- trimws(strsplit(t, "|", fixed = TRUE)[[1]])
    quoted <- grepl('^".*"$', parts)
    if (any(quoted)) return(paste0("'", gsub('^"|"$', "", parts[quoted][1]), "'"))
    if ("boolean" %in% parts) return("TRUE")
    if ("number" %in% parts) return("1")
    if ("string" %in% parts || "IconName" %in% parts) return("'example'")
    if ("Scale" %in% parts) return("'m'")
    NA_character_
  }

  args <- character()

  if (!is.null(props) && nrow(props)) {
    pn <- .to_snake(props$name)
    pv <- vapply(props$type, demo_value, character(1))
    keep <- c("label", "heading", "description", "scale", "disabled", "open", "icon")
    for (i in seq_len(nrow(props))) {
      if (pn[i] %in% keep && !is.na(pv[i])) {
        args <- c(args, paste0("  ", pn[i], " = ", pv[i]))
      }
    }
  }

  if (!is.null(slots) && nrow(slots)) {
    for (i in seq_len(nrow(slots))) {
      s <- slots$name[i]
      if (!nzchar(s)) next
      s_arg <- gsub("-", "_", s)
      if (!is.null(props) && s_arg %in% .to_snake(props$name)) next
      args <- c(args, paste0("  ", s_arg, " = '", s, " content'"))
    }
  }

  if (!length(args)) return(paste0("#' ", fn_name, "()"))
  args[-length(args)] <- paste0(args[-length(args)], ",")
  body <- c(paste0(fn_name, "("), args, ")")
  paste(paste0("#' ", body), collapse = "\n")
}

make_doc_page <- function(.fmt, name, fn_name, tag, docs, props, events, slots, deprecation) {
  tables <- make_tables(props, events, slots)
  function_body <- make_component_function(tag, fn_name, props, slots)
  params <- make_component_params(props, slots)
  example <- make_component_example(fn_name, props, slots)

  glue::glue(.fmt, .open = "{{", .close = "}}")
}

# i <- 84

# make_tables(
#   components$props[[i]],
#   components$events[[i]],
#   components$slots[[i]]
# ) |>
#   cat()

# make_event_table(components$events[[24]]) |> cat()
# make_prop_table(components$props[[i]]) |> cat()
# components$props[[i]]


# --- Per-component Shiny bindings -------------------------------------------

# Build the JS file body for one component. The binding is a self-contained
# IIFE, mirroring the hand-written bindings (e.g. inst/www/calcite-flow.js),
# so there is no shared helper to depend on.
make_component_binding <- function(tag, fn_name, props, events) {
  # "calcite-action-bar" -> "calciteActionBar"
  camel <- gsub("-(.)", "\\U\\1\\E", tag, perl = TRUE)
  camel <- gsub("-", "", camel)

  prop_names <- if (is.null(props)) character() else props$name
  event_names <- if (is.null(events)) character() else events$event

  js_vec <- function(x) {
    if (!length(x)) return("[]")
    paste0(
      "[\n",
      paste0("      \"", x, "\"", collapse = ",\n"),
      "\n    ]"
    )
  }

  paste0(
    "// Custom Shiny input binding for ", tag, "\n",
    "(function () {\n",
    "  const binding = new Shiny.InputBinding();\n",
    "\n",
    "  const properties = ", js_vec(prop_names), ";\n",
    "  const events = ", js_vec(event_names), ";\n",
    "\n",
    "  $.extend(binding, {\n",
    "    find: function (scope) {\n",
    "      return $(scope).find(\"", tag, "\");\n",
    "    },\n",
    "\n",
    "    getId: function (el) {\n",
    "      return el.id;\n",
    "    },\n",
    "\n",
    "    getValue: function (el) {\n",
    "      const values = {};\n",
    "      properties.forEach((prop) => {\n",
    "        values[prop] = el[prop] ?? el.getAttribute(prop);\n",
    "      });\n",
    "      return values;\n",
    "    },\n",
    "\n",
    "    setValue: function (el, data) {\n",
    "      Object.entries(data).forEach(([key, value]) => {\n",
    "        if (properties.includes(key)) {\n",
    "          el[key] = value;\n",
    "        }\n",
    "      });\n",
    "      $(el).trigger(\"", camel, "InputBinding:updated\");\n",
    "    },\n",
    "\n",
    "    subscribe: function (el, callback) {\n",
    "      events.forEach((event) => {\n",
    "        $(el).on(`${event}.", camel, "InputBinding`, function () {\n",
    "          const currentValue = binding.getValue(el);\n",
    "          Shiny.setInputValue(el.id, currentValue);\n",
    "          for (const [key, value] of Object.entries(currentValue)) {\n",
    "            Shiny.setInputValue(`${el.id}_${key}`, { values: value });\n",
    "          }\n",
    "          callback(true);\n",
    "        });\n",
    "      });\n",
    "\n",
    "      $(el).on(\"", camel, "InputBinding:updated\", function () {\n",
    "        const currentValue = binding.getValue(el);\n",
    "        Shiny.setInputValue(el.id, currentValue);\n",
    "        for (const [key, value] of Object.entries(currentValue)) {\n",
    "          Shiny.setInputValue(`${el.id}_${key}`, { values: value });\n",
    "        }\n",
    "        callback(false);\n",
    "      });\n",
    "    },\n",
    "\n",
    "    unsubscribe: function (el) {\n",
    "      $(el).off(\".", camel, "InputBinding\");\n",
    "    },\n",
    "\n",
    "    receiveMessage: function (el, data) {\n",
    "      this.setValue(el, data);\n",
    "    },\n",
    "\n",
    "    getState: function (el) {\n",
    "      return this.getValue(el);\n",
    "    }\n",
    "  });\n",
    "\n",
    "  Shiny.inputBindings.register(binding, \"calcite.", camel, "\");\n",
    "})();\n"
  )
}

write_component_bindings <- function(components, dir = "inst/www") {
  # Components whose binding is hand-written (they have a custom Shiny binding
  # in inst/www/<tag>.js and must not be regenerated by the generic pipeline).
  manual <- c(
    "calcite-flow", "calcite-flow-item", "calcite-tree"
  )

  bindings <- purrr::pmap_chr(components, function(tag, fn_name, props, events, ...) {
    if (tag %in% manual) {
      # pmap_chr() requires a length-1 result per element; these entries are
      # dropped right below by `keep`, so return a placeholder rather than
      # NULL (which is length 0 and aborts pmap_chr).
      return("")
    }
    make_component_binding(tag, fn_name, props, events)
  })

  keep <- !vapply(components$tag, function(x) x %in% manual, logical(1))
  tags <- components$tag[keep]
  bindings <- bindings[keep]

  paths <- file.path(dir, paste0(tags, ".js"))

  existing <- file.exists(paths)
  if (any(existing) && !.overwrite_ok) {
    cli::cli_abort(
      c(
        "Refusing to overwrite existing binding files: {.file {paths[existing]}}",
        "i" = "Set {.code options(calcite.overwrite = TRUE)} to force regeneration."
      )
    )
  }

  for (i in seq_along(bindings)) {
    brio::write_lines(bindings[i], paths[i])
  }

  cli::cli_inform("Generated {length(paths)} binding files in {.path inst/www/}.")
}

# Generate one R file per component so that each component can be produced
# individually (e.g. `source("data-raw/generate-component-new.R")` followed by
# a single `make_component("calcite_button")`-like call, or by sourcing a
# single generated file).
all_definitions <- purrr::pmap_chr(components, make_doc_page, .fmt = .fmt)

component_files <- file.path("R", paste0(components$fn_name, ".R"))

existing <- file.exists(component_files)
if (any(existing) && !.overwrite_ok) {
  cli::cli_abort(
    c(
      "Refusing to overwrite existing component files: {.file {component_files[existing]}}",
      "i" = "Set {.code options(calcite.overwrite = TRUE)} to force regeneration."
    )
  )
}

for (i in seq_along(all_definitions)) {
  brio::write_lines(all_definitions[i], component_files[i])
}

cli::cli_inform("Generated {length(component_files)} component files in {.path R/}.")

write_component_bindings(components)

devtools::document()
