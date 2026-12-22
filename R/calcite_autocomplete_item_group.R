#' Create a AutocompleteItemGroup component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param heading Specifies the component's heading text.
#' @param items Specifies the `calcite-autocomplete-item`s in the group.
#' @param label Specifies an accessible label for the component.
#' @param position Specifies the position of the group in the autocomplete menu.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name     |Attribute |Description                                                   |Values              |Reflects to Attribute |
#'  |:--------|:---------|:-------------------------------------------------------------|:-------------------|:---------------------|
#'  |heading  |heading   |Specifies the component's heading text.                       |string              |FALSE                 |
#'  |items    |NA        |Specifies the `calcite-autocomplete-item`s in the group.      |Check API reference |FALSE                 |
#'  |label    |label     |Specifies an accessible label for the component.              |any                 |FALSE                 |
#'  |position |position  |Specifies the position of the group in the autocomplete menu. |number              |FALSE                 |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                     |
#'  |:-----------------|:-----------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-autocomplete-item`s. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/autocomplete-item-group/)
#'
#' @examples
#' calcite_autocomplete_item_group(
#'   heading = 'example'
#' )
calcite_autocomplete_item_group <- function(
  ...,
  id = NULL,
  heading = NULL,
  items = NULL,
  label = NULL,
  position = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(heading, null.ok = TRUE)
checkmate::assertNumber(position, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    heading = heading,
    items = items,
    label = label,
    position = position
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-autocomplete-item-group-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-autocomplete-item-group.js"
  )

  res <- htmltools::tag(
      "calcite-autocomplete-item-group",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
