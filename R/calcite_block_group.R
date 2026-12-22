#' Create a BlockGroup component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param can_pull When provided, the method will be called to determine whether the element can be moved from the component.
#' @param can_put When provided, the method will be called to determine whether the element can be added from another `calcite-block-group`.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param drag_enabled When `true`, `calcite-block`s are sortable via a draggable button.
#' @param expand_mode Specifies the expansion mode of the component, where: `"multiple"` allows any number of `calcite-block`s to be expanded, `"single"` allows only one `calcite-block` to be expanded, and `"single-persist"` allows one `calcite-block` to be expanded and prevents collapsing.
#' @param group Specifies the component's group identifier. To drag elements from one `calcite-block-group` into another, both must have the same group value.
#' @param label Specifies an accessible label for the component. When `dragEnabled` is `true` and multiple group sorting is enabled with `group`, specifies the component's name for dragging between groups.
#' @param loading When `true`, a busy indicator is displayed.
#' @param scale Specifies the size of the component.
#' @param sort_disabled When `true`, and a `group` is defined, `calcite-block`s are no longer sortable.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name         |Attribute     |Description                                                                                                                                                                                                                                                                      |Values                                                                 |Reflects to Attribute |
#'  |:------------|:-------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------------------------------------|:---------------------|
#'  |canPull      |NA            |When provided, the method will be called to determine whether the element can be moved from the component.                                                                                                                                                                       |((detail: BlockDragDetail) => boolean &#124; "clone") &#124; undefined |FALSE                 |
#'  |canPut       |NA            |When provided, the method will be called to determine whether the element can be added from another `calcite-block-group`.                                                                                                                                                       |((detail: BlockDragDetail) => boolean) &#124; undefined                |FALSE                 |
#'  |disabled     |disabled      |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                                                                                                                         |boolean                                                                |TRUE                  |
#'  |dragEnabled  |drag-enabled  |When `true`, `calcite-block`s are sortable via a draggable button.                                                                                                                                                                                                               |boolean                                                                |TRUE                  |
#'  |expandMode   |expand-mode   |Specifies the expansion mode of the component, where:  `"multiple"` allows any number of `calcite-block`s to be expanded,  `"single"` allows only one `calcite-block` to be expanded, and  `"single-persist"` allows one `calcite-block` to be expanded and prevents collapsing. |Check API reference                                                    |TRUE                  |
#'  |group        |group         |Specifies the component's group identifier.  To drag elements from one `calcite-block-group` into another, both must have the same group value.                                                                                                                                  |string &#124; undefined                                                |TRUE                  |
#'  |label        |label         |Specifies an accessible label for the component.  When `dragEnabled` is `true` and multiple group sorting is enabled with `group`, specifies the component's name for dragging between groups.                                                                                   |string                                                                 |FALSE                 |
#'  |loading      |loading       |When `true`, a busy indicator is displayed.                                                                                                                                                                                                                                      |boolean                                                                |TRUE                  |
#'  |scale        |scale         |Specifies the size of the component.                                                                                                                                                                                                                                             |Scale                                                                  |TRUE                  |
#'  |sortDisabled |sort-disabled |When `true`, and a `group` is defined, `calcite-block`s are no longer sortable.                                                                                                                                                                                                  |boolean                                                                |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                        |Description                                                                                                |
#'  |:----------------------------|:----------------------------------------------------------------------------------------------------------|
#'  |calciteBlockGroupDragEnd     |Fires when the component's dragging has ended.                                                             |
#'  |calciteBlockGroupDragStart   |Fires when the component's dragging has started.                                                           |
#'  |calciteBlockGroupMoveHalt    |Fires when a user attempts to move an element using the sort menu and 'canPut' or 'canPull' returns falsy. |
#'  |calciteBlockGroupOrderChange |Fires when the component's item order changes.                                                             |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                 |
#'  |:-----------------|:-------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-block` elements. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/block-group/)
#'
#' @examples
#' calcite_block_group(
#'   disabled = TRUE,
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_block_group <- function(
  ...,
  id = NULL,
  can_pull = NULL,
  can_put = NULL,
  disabled = NULL,
  drag_enabled = NULL,
  expand_mode = NULL,
  group = NULL,
  label = NULL,
  loading = NULL,
  scale = NULL,
  sort_disabled = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertFlag(drag_enabled, null.ok = TRUE)
checkmate::assertString(group, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertFlag(loading, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(sort_disabled, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    can_pull = can_pull,
    can_put = can_put,
    disabled = disabled,
    `drag-enabled` = drag_enabled,
    `expand-mode` = expand_mode,
    group = group,
    label = label,
    loading = loading,
    scale = scale,
    `sort-disabled` = sort_disabled
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-block-group-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-block-group.js"
  )

  res <- htmltools::tag(
      "calcite-block-group",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
