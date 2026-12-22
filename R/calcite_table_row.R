#' Create a TableRow component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param alignment Specifies the vertical alignment of content within child `calcite-table-cell`s. - `"start"` positions content at the top of a `calcite-table-cell`. - `"center"` positions content in the middle of a `calcite-table-cell`. - `"end"` positions content at the bottom of a `calcite-table-cell`.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param selected When `true`, the component is selected.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name      |Attribute |Description                                                                                                                                                                                                                                                                                       |Values    |Reflects to Attribute |
#'  |:---------|:---------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:---------|:---------------------|
#'  |alignment |alignment |Specifies the vertical alignment of content within child `calcite-table-cell`s.  - `"start"` positions content at the top of a `calcite-table-cell`. - `"center"` positions content in the middle of a `calcite-table-cell`. - `"end"` positions content at the bottom of a `calcite-table-cell`. |Alignment |TRUE                  |
#'  |disabled  |disabled  |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                                                                                                                                          |boolean   |TRUE                  |
#'  |selected  |selected  |When `true`, the component is selected.                                                                                                                                                                                                                                                           |boolean   |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                 |Description                                             |
#'  |:---------------------|:-------------------------------------------------------|
#'  |calciteTableRowSelect |Fires when the selected state of the component changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                                |
#'  |:-----------------|:--------------------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-table-cell` or `calcite-table-header` elements. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/table-row/)
#'
#' @examples
#' calcite_table_row(
#'   disabled = TRUE
#' )
calcite_table_row <- function(
  ...,
  id = NULL,
  alignment = NULL,
  disabled = NULL,
  selected = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertChoice(alignment, choices = c("start", "center", "end"), null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertFlag(selected, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    alignment = alignment,
    disabled = disabled,
    selected = selected
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-table-row-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-table-row.js"
  )

  res <- htmltools::tag(
      "calcite-table-row",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
