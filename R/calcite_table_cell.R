#' Create a TableCell component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param alignment Specifies the horizontal alignment of content within the component. - `"start"` positions content at the start of the component. - `"center"` positions content in the middle of the component. - `"end"` positions content at the end of the component.
#' @param col_span Specifies the number of columns the component should span.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param row_span Specifies the number of rows the component should span.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute |Description                                                                                                                                                                                                                                               |Values                  |Reflects to Attribute |
#'  |:----------------|:---------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |alignment        |alignment |Specifies the horizontal alignment of content within the component.  - `"start"` positions content at the start of the component. - `"center"` positions content in the middle of the component. - `"end"` positions content at the end of the component. |Alignment               |TRUE                  |
#'  |colSpan          |col-span  |Specifies the number of columns the component should span.                                                                                                                                                                                                |number &#124; undefined |TRUE                  |
#'  |messageOverrides |NA        |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                |Check API reference     |FALSE                 |
#'  |rowSpan          |row-span  |Specifies the number of rows the component should span.                                                                                                                                                                                                   |number &#124; undefined |TRUE                  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                      |
#'  |:-----------------|:------------------------------------------------|
#'  |Default (unnamed) |A slot for adding content, usually text content. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/table-cell/)
#'
#' @examples
#' calcite_table_cell()
calcite_table_cell <- function(
  ...,
  id = NULL,
  alignment = NULL,
  col_span = NULL,
  message_overrides = NULL,
  row_span = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertChoice(alignment, choices = c("start", "center", "end"), null.ok = TRUE)
checkmate::assertNumber(col_span, null.ok = TRUE)
checkmate::assertNumber(row_span, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    alignment = alignment,
    `col-span` = col_span,
    message_overrides = message_overrides,
    `row-span` = row_span
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-table-cell-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-table-cell.js"
  )

  res <- htmltools::tag(
      "calcite-table-cell",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
