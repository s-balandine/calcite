#' Create a Calcite Meter Component
#'
#' Creates a meter component for representing an available quantity or allotment
#' of a measurable unit within fixed bounds. Unlike a progress indicator, the
#' meter's `min` can be less than zero and `max` can be greater or less than 100.
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param value The component's value (number)
#' @param min The component's lowest allowed value (default: 0)
#' @param max The component's highest allowed value (default: 100)
#' @param low Optional low threshold value. When `fill_type = "range"`, displays a
#'   different color when above this threshold
#' @param high Optional high threshold value. When `fill_type = "range"`, displays a
#'   different color when above this threshold
#' @param appearance Visual style: "outline" (default), "outline-fill", or "solid"
#' @param disabled When TRUE, interaction is prevented and the component is
#'   displayed with lower opacity
#' @param fill_type Display style: "range" (default, colors based on `low`/`high`)
#'   or "single" (single color)
#' @param group_separator When TRUE, number values are displayed with a group
#'   separator according to the locale
#' @param label Accessible label for the component (required by Calcite)
#' @param numbering_system Unicode numeral system used for localization:
#'   "arab", "arabext", or "latn"
#' @param range_labels When TRUE, displays the values of `high`, `low`, `min`, and
#'   `max`
#' @param range_label_type Format of displayed range labels when `range_labels = TRUE`:
#'   "percent" (default) or "units"
#' @param scale Size of the component: "s" (small), "m" (medium), or "l" (large)
#' @param unit_label When `range_label_type = "units"` and either `value_label` or
#'   `range_labels` are TRUE, displays beside the `value` and/or `min` values
#' @param value_label When TRUE, displays the `value`
#' @param value_label_type Format of displayed value label when `value_label = TRUE`:
#'   "percent" (default) or "units"
#' @param ... Additional attributes passed to the component
#'
#' @details
#' ## Shiny Integration
#'
#' The meter is a read-only display component. Its values can be updated from the
#' server with [update_calcite()] which triggers the custom binding to reflect the
#' new state back to `input$id`.
#'
#' **Available properties in `input$id`:**
#' - `$value` - Current value
#' - `$min` / `$max` - Allowed bounds
#' - `$low` / `$high` - Range thresholds
#' - `$fillType` - Fill type in use
#' - Other component properties
#'
#' **Update from server:**
#' ```r
#' update_calcite("my_meter", value = 75)
#' ```
#'
#' @export
#' @return An object of class `calcite_component`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/meter/)
#' @examples
#' # Basic meter
#' calcite_meter(
#'   id = "my_meter",
#'   label = "Storage used",
#'   value = 40,
#'   min = 0,
#'   max = 100
#' )
#'
#' # Range meter with thresholds and labels
#' calcite_meter(
#'   id = "storage_meter",
#'   label = "Storage used",
#'   value = 75,
#'   min = 0,
#'   max = 100,
#'   low = 25,
#'   high = 75,
#'   fill_type = "range",
#'   value_label = TRUE,
#'   value_label_type = "units",
#'   unit_label = "GB"
#' )
#'
#' # Shiny example
#' if (interactive()) {
#'   library(shiny)
#'
#'   ui <- calcite_shell(
#'     calcite_card(
#'       heading = "Meter Example",
#'       calcite_meter(
#'         id = "my_meter",
#'         label = "Storage used",
#'         value = 40,
#'         min = 0,
#'         max = 100,
#'         low = 25,
#'         high = 75,
#'         value_label = TRUE
#'       ),
#'       calcite_slider(
#'         id = "meter_value",
#'         value = 40,
#'         min = 0,
#'         max = 100
#'       )
#'     )
#'   )
#'
#'   server <- function(input, output, session) {
#'     observeEvent(input$meter_value$value, {
#'       update_calcite("my_meter", value = input$meter_value$value)
#'     })
#'   }
#'
#'   shinyApp(ui, server)
#' }
calcite_meter <- function(
  id = NULL,
  value = NULL,
  min = 0,
  max = 100,
  low = NULL,
  high = NULL,
  appearance = NULL,
  disabled = NULL,
  fill_type = "range",
  group_separator = NULL,
  label = NULL,
  numbering_system = NULL,
  range_labels = NULL,
  range_label_type = "percent",
  scale = "m",
  unit_label = NULL,
  value_label = NULL,
  value_label_type = "percent",
  ...
) {
  # Validate appearance if provided
  if (!is.null(appearance)) {
    appearance <- rlang::arg_match(
      appearance,
      c("outline", "outline-fill", "solid")
    )
  }

  # Validate fill_type if provided
  if (!is.null(fill_type)) {
    fill_type <- rlang::arg_match(fill_type, c("single", "range"))
  }

  # Validate label types if provided
  if (!is.null(value_label_type)) {
    value_label_type <- rlang::arg_match(value_label_type, c("percent", "units"))
  }

  if (!is.null(range_label_type)) {
    range_label_type <- rlang::arg_match(range_label_type, c("percent", "units"))
  }

  # Validate numbering_system if provided
  if (!is.null(numbering_system)) {
    numbering_system <- rlang::arg_match(
      numbering_system,
      c("arab", "arabext", "latn")
    )
  }

  # Validate scale if provided
  if (!is.null(scale)) {
    scale <- rlang::arg_match(scale, c("s", "m", "l"))
  }

  # Build attributes list
  attribs <- compact(list(
    id = id,
    value = value,
    min = min,
    max = max,
    low = low,
    high = high,
    appearance = appearance,
    disabled = disabled,
    `fill-type` = fill_type,
    `group-separator` = group_separator,
    label = label,
    `numbering-system` = numbering_system,
    `range-labels` = range_labels,
    `range-label-type` = range_label_type,
    scale = scale,
    `unit-label` = unit_label,
    `value-label` = value_label,
    `value-label-type` = value_label_type
  ))

  # Combine with additional attributes
  attribs_extra <- rlang::dots_list(...)

  attribs <- c(
    attribs,
    attribs_extra[!names(attribs_extra) %in% names(attribs)]
  )

  attribs <- clean_attribs(attribs)

  # Custom binding for meter
  meter_binding <- htmltools::htmlDependency(
    name = "calcite-meter-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-meter.js"
  )

  res <- htmltools::tag(
    "calcite-meter",
    c(attribs, list(calcite_dependency(), meter_binding))
  )

  class(res) <- c("calcite_component", class(res))
  res
}
