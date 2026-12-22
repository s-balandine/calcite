#' Create a Tree component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param lines When `true`, displays indentation guide lines.
#' @param scale Specifies the component's size.
#' @param selected_items Specifies the component's selected items.
#' @param selection_mode Specifies the selection mode of the component. - `"ancestors"` displays with a checkbox and allows any number of selections from corresponding parent and child selections. - `"children"` allows any number of selections from one parent from corresponding parent and child selections. - `"multichildren"` allows any number of selections from corresponding parent and child selections. - `"multiple"` allows any number of selections. - `"none"` allows no selections. - `"single"` allows one selection. - `"single-persist"` allows and requires one selection.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name          |Attribute      |Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |Values              |Reflects to Attribute |
#'  |:-------------|:--------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |lines         |lines          |When `true`, displays indentation guide lines.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |boolean             |TRUE                  |
#'  |scale         |scale          |Specifies the component's size.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |Scale               |TRUE                  |
#'  |selectedItems |NA             |Specifies the component's selected items.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |Check API reference |FALSE                 |
#'  |selectionMode |selection-mode |Specifies the selection mode of the component.  - `"ancestors"` displays with a checkbox and allows any number of selections from corresponding parent and child selections. - `"children"` allows any number of selections from one parent from corresponding parent and child selections. - `"multichildren"` allows any number of selections from corresponding parent and child selections. - `"multiple"` allows any number of selections. - `"none"` allows no selections. - `"single"` allows one selection. - `"single-persist"` allows and requires one selection. |SelectionMode       |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event             |Description                                                 |
#'  |:-----------------|:-----------------------------------------------------------|
#'  |calciteTreeSelect |Fires when the user selects/deselects `calcite-tree-items`. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                              |
#'  |:-----------------|:----------------------------------------|
#'  |Default (unnamed) |A slot for `calcite-tree-item` elements. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/tree/)
#'
#' @examples
#' calcite_tree(
#'   scale = 'm'
#' )
calcite_tree <- function(
  ...,
  id = NULL,
  lines = NULL,
  scale = NULL,
  selected_items = NULL,
  selection_mode = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(lines, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    lines = lines,
    scale = scale,
    selected_items = selected_items,
    `selection-mode` = selection_mode
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-tree-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-tree.js"
  )

  res <- htmltools::tag(
      "calcite-tree",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
