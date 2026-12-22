#' Create a Pagination component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute        |Description                                                                                                                |Values                           |Reflects to Attribute |
#'  |:----------------|:----------------|:--------------------------------------------------------------------------------------------------------------------------|:--------------------------------|:---------------------|
#'  |groupSeparator   |group-separator  |When `true`, number values are displayed with a group separator corresponding to the language and country format.          |boolean                          |TRUE                  |
#'  |messageOverrides |NA               |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference              |FALSE                 |
#'  |numberingSystem  |numbering-system |Specifies the Unicode numeral system used by the component for localization.                                               |NumberingSystem &#124; undefined |FALSE                 |
#'  |pageSize         |page-size        |Specifies the number of items per page.                                                                                    |number                           |TRUE                  |
#'  |scale            |scale            |Specifies the size of the component.                                                                                       |Scale                            |TRUE                  |
#'  |startItem        |start-item       |Specifies the starting item number.                                                                                        |number                           |TRUE                  |
#'  |totalItems       |total-items      |Specifies the total number of items.                                                                                       |number                           |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                   |Description                           |
#'  |:-----------------------|:-------------------------------------|
#'  |calcitePaginationChange |Emits when the selected page changes. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param group_separator When `true`, number values are displayed with a group separator corresponding to the language and country format.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param page_size Specifies the number of items per page.
#' @param scale Specifies the size of the component.
#' @param start_item Specifies the starting item number.
#' @param total_items Specifies the total number of items.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/pagination/)
#' @examples
#' calcite_pagination(
#'   scale = 'm'
#' )
calcite_pagination <- function(
  ...,
  id = NULL,
  group_separator = NULL,
  message_overrides = NULL,
  numbering_system = NULL,
  page_size = NULL,
  scale = NULL,
  start_item = NULL,
  total_items = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(group_separator, null.ok = TRUE)
  checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
  checkmate::assertNumber(page_size, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertNumber(start_item, null.ok = TRUE)
  checkmate::assertNumber(total_items, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `group-separator` = group_separator,
    message_overrides = message_overrides,
    `numbering-system` = numbering_system,
    `page-size` = page_size,
    scale = scale,
    `start-item` = start_item,
    `total-items` = total_items
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-pagination-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-pagination.js"
  )

  res <- htmltools::tag(
      "calcite-pagination",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
