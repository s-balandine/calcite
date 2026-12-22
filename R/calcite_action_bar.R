#' Create a ActionBar component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param actions_end_group_label Specifies an accessible name for the last `calcite-action-group`.
#' @param actions_start_group_label Specifies an accessible name for the first `calcite-action-group`.
#' @param expand_disabled When `true`, the expand/collapse toggle button is not shown.
#' @param expanded When `true`, expands the component. The `expanded` or `textEnabled` state of `calcite-action`, `calcite-action-group`, and `calcite-action-menu` children is synced when this property is toggled, not during initialization. When a child `calcite-action` specifies `textEnabled` as `true`, its `text` initially displays adjacent to its `icon` regardless of expansion.
#' @param expand_position Specifies the position of the expand `calcite-action`.
#' @param expand_toggle_disabled When `true`, the expand/collapse toggle button is not shown.
#' @param floating When `true`, the component is in a floating state.
#' @param layout Specifies the layout direction of the actions.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param overflow_actions_disabled When `true`, disables automatically overflowing `calcite-action`s that won't fit into menus.
#' @param overflow_mode Specifies how the component handles `calcite-action`s that overflow the available space, where: `"collapse"` overflows actions that won't fit into menus, `"wrap"` allows the actions to wrap onto multiple lines, adding dividers between the wrapped rows or columns (has no effect when `layout` is `"grid"`), and `"none"` applies no overflow handling.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param position When `expandToggleDisabled` is `false`, specifies the expand toggle's chevron direction. - `"start"` positions the expand toggle's chevron away from the start of the component when `expanded` is `false`. - `"end"` positions the expand toggle's chevron away from the end of the component when `expanded` is `false`. When `expanded` is `true`, the chevron direction is reversed.
#' @param scale Specifies the size of the expand `calcite-action`.
#' @param selection_appearance Specifies the selection appearance of the component
#' @param actions_end A slot for adding `calcite-action`s that will appear at the end of the component, prior to the collapse/expand button.
#' @param actions_start A slot for adding `calcite-action`s that will appear at the start of the component. When `expandPosition` is `"start"`, actions in this slot will render after the collapse/expand button.
#' @param expand_tooltip A slot to set the `calcite-tooltip` for the expand toggle.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                    |Attribute                 |Description                                                                                                                                                                                                                                                                                                                                                                                |Values                                 |Reflects to Attribute |
#'  |:-----------------------|:-------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:--------------------------------------|:---------------------|
#'  |actionsEndGroupLabel    |actions-end-group-label   |Specifies an accessible name for the last `calcite-action-group`.                                                                                                                                                                                                                                                                                                                          |string &#124; undefined                |FALSE                 |
#'  |actionsStartGroupLabel  |actions-start-group-label |Specifies an accessible name for the first `calcite-action-group`.                                                                                                                                                                                                                                                                                                                         |string &#124; undefined                |FALSE                 |
#'  |expandDisabled          |expand-disabled           |When `true`, the expand/collapse toggle button is not shown.                                                                                                                                                                                                                                                                                                                               |boolean                                |TRUE                  |
#'  |expanded                |expanded                  |When `true`, expands the component.  The `expanded` or `textEnabled` state of `calcite-action`, `calcite-action-group`, and `calcite-action-menu` children is synced when this property is toggled, not during initialization. When a child `calcite-action` specifies `textEnabled` as `true`, its `text` initially displays adjacent to its `icon` regardless of expansion.              |boolean                                |TRUE                  |
#'  |expandPosition          |expand-position           |Specifies the position of the expand `calcite-action`.                                                                                                                                                                                                                                                                                                                                     |Check API reference                    |TRUE                  |
#'  |expandToggleDisabled    |expand-toggle-disabled    |When `true`, the expand/collapse toggle button is not shown.                                                                                                                                                                                                                                                                                                                               |boolean                                |TRUE                  |
#'  |floating                |floating                  |When `true`, the component is in a floating state.                                                                                                                                                                                                                                                                                                                                         |boolean                                |TRUE                  |
#'  |layout                  |layout                    |Specifies the layout direction of the actions.                                                                                                                                                                                                                                                                                                                                             |Check API reference                    |TRUE                  |
#'  |messageOverrides        |NA                        |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                                                                 |Check API reference                    |FALSE                 |
#'  |overflowActionsDisabled |overflow-actions-disabled |When `true`, disables automatically overflowing `calcite-action`s that won't fit into menus.                                                                                                                                                                                                                                                                                               |boolean                                |TRUE                  |
#'  |overflowMode            |overflow-mode             |Specifies how the component handles `calcite-action`s that overflow the available space, where:  `"collapse"` overflows actions that won't fit into menus,  `"wrap"` allows the actions to wrap onto multiple lines, adding dividers between the wrapped rows or columns (has no effect when `layout` is `"grid"`), and  `"none"` applies no overflow handling.                            |"collapse" &#124; "wrap" &#124; "none" |TRUE                  |
#'  |overlayPositioning      |overlay-positioning       |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.                                       |OverlayPositioning                     |TRUE                  |
#'  |position                |position                  |When `expandToggleDisabled` is `false`, specifies the expand toggle's chevron direction.  - `"start"` positions the expand toggle's chevron away from the start of the component when `expanded` is `false`. - `"end"` positions the expand toggle's chevron away from the end of the component when `expanded` is `false`.  When `expanded` is `true`, the chevron direction is reversed. |Check API reference                    |TRUE                  |
#'  |scale                   |scale                     |Specifies the size of the expand `calcite-action`.                                                                                                                                                                                                                                                                                                                                         |Scale                                  |TRUE                  |
#'  |selectionAppearance     |selection-appearance      |Specifies the selection appearance of the component                                                                                                                                                                                                                                                                                                                                        |Check API reference                    |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                           |
#'  |:------------------------|:-----------------------------------------------------|
#'  |calciteActionBarCollapse |Fires when the component's content area is collapsed. |
#'  |calciteActionBarExpand   |Fires when the component's content area is expanded.  |
#'  |calciteActionBarToggle   |Fires when the `expanded` property is toggled.        |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                                                                                                                                                |
#'  |:-----------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-action`s that will appear at the top of the component.                                                                                                          |
#'  |actions-end       |A slot for adding `calcite-action`s that will appear at the end of the component, prior to the collapse/expand button.                                                                     |
#'  |actions-start     |A slot for adding `calcite-action`s that will appear at the start of the component. When `expandPosition` is `"start"`, actions in this slot will render after the collapse/expand button. |
#'  |expand-tooltip    |A slot to set the `calcite-tooltip` for the expand toggle.                                                                                                                                 |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/action-bar/)
#'
#' @examples
#' calcite_action_bar(
#'   scale = 'm',
#'   actions_end = 'actions-end content',
#'   actions_start = 'actions-start content',
#'   expand_tooltip = 'expand-tooltip content'
#' )
calcite_action_bar <- function(
  ...,
  id = NULL,
  actions_end_group_label = NULL,
  actions_start_group_label = NULL,
  expand_disabled = NULL,
  expanded = NULL,
  expand_position = NULL,
  expand_toggle_disabled = NULL,
  floating = NULL,
  layout = NULL,
  message_overrides = NULL,
  overflow_actions_disabled = NULL,
  overflow_mode = NULL,
  overlay_positioning = NULL,
  position = NULL,
  scale = NULL,
  selection_appearance = NULL,
  actions_end = NULL,
  actions_start = NULL,
  expand_tooltip = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(actions_end_group_label, null.ok = TRUE)
checkmate::assertString(actions_start_group_label, null.ok = TRUE)
checkmate::assertFlag(expand_disabled, null.ok = TRUE)
checkmate::assertFlag(expanded, null.ok = TRUE)
checkmate::assertFlag(expand_toggle_disabled, null.ok = TRUE)
checkmate::assertFlag(floating, null.ok = TRUE)
checkmate::assertFlag(overflow_actions_disabled, null.ok = TRUE)
checkmate::assertChoice(overflow_mode, choices = c("collapse", "wrap", "none"), null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `actions-end-group-label` = actions_end_group_label,
    `actions-start-group-label` = actions_start_group_label,
    `expand-disabled` = expand_disabled,
    expanded = expanded,
    `expand-position` = expand_position,
    `expand-toggle-disabled` = expand_toggle_disabled,
    floating = floating,
    layout = layout,
    message_overrides = message_overrides,
    `overflow-actions-disabled` = overflow_actions_disabled,
    `overflow-mode` = overflow_mode,
    `overlay-positioning` = overlay_positioning,
    position = position,
    scale = scale,
    `selection-appearance` = selection_appearance
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(actions_end, "actions-end"),
    add_slot(actions_start, "actions-start"),
    add_slot(expand_tooltip, "expand-tooltip")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-action-bar-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-action-bar.js"
  )

  res <- htmltools::tag(
      "calcite-action-bar",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
