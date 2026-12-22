#' Create a TreeItem component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name        |Attribute     |Description                                                                                  |Values                       |Reflects to Attribute |
#'  |:-----------|:-------------|:--------------------------------------------------------------------------------------------|:----------------------------|:---------------------|
#'  |disabled    |disabled      |When `true`, interaction is prevented and the component is displayed with lower opacity.     |boolean                      |TRUE                  |
#'  |expanded    |expanded      |When `true`, expands the component and its contents.                                         |boolean                      |TRUE                  |
#'  |iconFlipRtl |icon-flip-rtl |When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`). |FlipContext &#124; undefined |TRUE                  |
#'  |iconStart   |icon-start    |Specifies an icon to display at the start of the component.                                  |IconName &#124; undefined    |TRUE                  |
#'  |label       |label         |Specifies an accessible label for the component.                                             |string &#124; undefined      |FALSE                 |
#'  |selected    |selected      |When `true`, the component is selected.                                                      |boolean                      |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                   |Description                                           |
#'  |:-----------------------|:-----------------------------------------------------|
#'  |calciteTreeItemCollapse |Fires when the component's content area is collapsed. |
#'  |calciteTreeItemExpand   |Fires when the component's content area is expanded.  |
#'  |calciteTreeItemSelect   |Fires when the component is selected or deselected.   |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                                                           |
#'  |:-----------------|:-----------------------------------------------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding text.                                                                               |
#'  |children          |A slot for adding nested `calcite-tree` elements.                                                     |
#'  |actions-end       |A slot for adding actions to the end of the component. It is recommended to use two or fewer actions. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param expanded When `true`, expands the component and its contents.
#' @param icon_flip_rtl When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).
#' @param icon_start Specifies an icon to display at the start of the component.
#' @param label Specifies an accessible label for the component.
#' @param selected When `true`, the component is selected.
#' @param children A slot for adding nested `calcite-tree` elements.
#' @param actions_end A slot for adding actions to the end of the component. It is recommended to use two or fewer actions.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/tree-item/)
#' @examples
#' calcite_tree_item(
#'   disabled = TRUE,
#'   label = 'example',
#'   children = 'children content',
#'   actions_end = 'actions-end content'
#' )
calcite_tree_item <- function(
  ...,
  id = NULL,
  disabled = NULL,
  expanded = NULL,
  icon_flip_rtl = NULL,
  icon_start = NULL,
  label = NULL,
  selected = NULL,
  children = NULL,
  actions_end = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertFlag(expanded, null.ok = TRUE)
  checkmate::assertChoice(icon_flip_rtl, choices = c("both", "start", "end"), null.ok = TRUE)
  checkmate::assertString(icon_start, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    disabled = disabled,
    expanded = expanded,
    `icon-flip-rtl` = icon_flip_rtl,
    `icon-start` = icon_start,
    label = label,
    selected = selected
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(children, "children"),
    add_slot(actions_end, "actions-end")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-tree-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-tree-item.js"
  )

  res <- htmltools::tag(
      "calcite-tree-item",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
