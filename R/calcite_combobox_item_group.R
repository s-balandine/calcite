#' Create a ComboboxItemGroup component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param ancestors Specifies the parent and grandparent `calcite-combobox-item`s, which are set on `calcite-combobox`.
#' @param label Specifies an accessible label for the component.
#' @param position Specifies the group's position in the `calcite-combobox` menu.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name      |Attribute |Description                                                                                         |Values              |Reflects to Attribute |
#'  |:---------|:---------|:---------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |ancestors |NA        |Specifies the parent and grandparent `calcite-combobox-item`s, which are set on `calcite-combobox`. |Check API reference |FALSE                 |
#'  |label     |label     |Specifies an accessible label for the component.                                                    |string              |FALSE                 |
#'  |position  |position  |Specifies the group's position in the `calcite-combobox` menu.                                      |number              |FALSE                 |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                 |
#'  |:-----------------|:-------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-combobox-item`s. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/combobox-item-group/)
#'
#' @examples
#' calcite_combobox_item_group(
#'   label = 'example'
#' )
calcite_combobox_item_group <- function(
  ...,
  id = NULL,
  ancestors = NULL,
  label = NULL,
  position = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertNumber(position, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    ancestors = ancestors,
    label = label,
    position = position
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-combobox-item-group-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-combobox-item-group.js"
  )

  res <- htmltools::tag(
      "calcite-combobox-item-group",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
