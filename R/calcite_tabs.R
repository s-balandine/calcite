#' Create a Tabs component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name            |Attribute         |Description                                                                                                                                        |Values      |Reflects to Attribute |
#'  |:---------------|:-----------------|:--------------------------------------------------------------------------------------------------------------------------------------------------|:-----------|:---------------------|
#'  |bordered        |bordered          |When `true`, displays the component with a folder style menu.                                                                                      |boolean     |TRUE                  |
#'  |lastTabClosable |last-tab-closable |When `true`, allows the last visible closable tab to keep its close button.                                                                        |boolean     |TRUE                  |
#'  |layout          |layout            |Specifies the layout of the `calcite-tab-nav`, justifying the `calcite-tab-title`s to the start (`"inline"`), or across and centered (`"center"`). |TabLayout   |TRUE                  |
#'  |position        |position          |Specifies the position of `calcite-tab-nav` and `calcite-tab-title` components in relation to the `calcite-tabs`.                                  |TabPosition |TRUE                  |
#'  |scale           |scale             |Specifies the size of the component.                                                                                                               |Scale       |TRUE                  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                            |
#'  |:-----------------|:--------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-tab`s.      |
#'  |title-group       |A slot for adding a `calcite-tab-nav`. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param bordered When `true`, displays the component with a folder style menu.
#' @param last_tab_closable When `true`, allows the last visible closable tab to keep its close button.
#' @param layout Specifies the layout of the `calcite-tab-nav`, justifying the `calcite-tab-title`s to the start (`"inline"`), or across and centered (`"center"`).
#' @param position Specifies the position of `calcite-tab-nav` and `calcite-tab-title` components in relation to the `calcite-tabs`.
#' @param scale Specifies the size of the component.
#' @param title_group A slot for adding a `calcite-tab-nav`.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/tabs/)
#' @examples
#' calcite_tabs(
#'   scale = 'm',
#'   title_group = 'title-group content'
#' )
calcite_tabs <- function(
  ...,
  id = NULL,
  bordered = NULL,
  last_tab_closable = NULL,
  layout = NULL,
  position = NULL,
  scale = NULL,
  title_group = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(bordered, null.ok = TRUE)
  checkmate::assertFlag(last_tab_closable, null.ok = TRUE)
  checkmate::assertChoice(layout, choices = c("inline", "center"), null.ok = TRUE)
  checkmate::assertChoice(position, choices = c("top", "bottom"), null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    bordered = bordered,
    `last-tab-closable` = last_tab_closable,
    layout = layout,
    position = position,
    scale = scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(title_group, "title-group")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-tabs-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-tabs.js"
  )

  res <- htmltools::tag(
      "calcite-tabs",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
