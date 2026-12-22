#' Create a DropdownGroup component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param group_title When specified, displays a group title.
#' @param position The position of the group in the dropdown menu.
#' @param selection_mode Specifies the selection mode of the component. - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"none"` does not allow any selections.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name          |Attribute      |Description                                                                                                                                                                       |Values                  |Reflects to Attribute |
#'  |:-------------|:--------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |groupTitle    |group-title    |When specified, displays a group title.                                                                                                                                           |string &#124; undefined |TRUE                  |
#'  |position      |position       |The position of the group in the dropdown menu.                                                                                                                                   |number                  |FALSE                 |
#'  |selectionMode |selection-mode |Specifies the selection mode of the component.  - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"none"` does not allow any selections. |Check API reference     |TRUE                  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                 |
#'  |:-----------------|:-------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-dropdown-item`s. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/dropdown-group/)
#'
#' @examples
#' calcite_dropdown_group()
calcite_dropdown_group <- function(
  ...,
  id = NULL,
  group_title = NULL,
  position = NULL,
  selection_mode = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(group_title, null.ok = TRUE)
checkmate::assertNumber(position, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `group-title` = group_title,
    position = position,
    `selection-mode` = selection_mode
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-dropdown-group-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-dropdown-group.js"
  )

  res <- htmltools::tag(
      "calcite-dropdown-group",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
