#' Create a ActionPad component
#'
#' in v5.0.0, removal target v6.0.0 - Use the `calcite-action-bar` component instead.
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param actions_end_group_label Specifies the accessible label for the last `calcite-action-group`.
#' @param expand_disabled When `true`, the expand-toggling behavior is disabled.
#' @param expanded When `true`, expands the component and its contents.
#' @param layout Specifies the layout of the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param position Specifies the position of the component depending on the element's `dir` property.
#' @param scale Specifies the size of the expand `calcite-action`.
#' @param selection_appearance Specifies the selection appearance of the component
#' @param expand_tooltip A slot to set the `calcite-tooltip` for the expand toggle.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                 |Attribute               |Description                                                                                                                                                                                                                                                                                                                                          |Values                  |Reflects to Attribute |
#'  |:--------------------|:-----------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |actionsEndGroupLabel |actions-end-group-label |Specifies the accessible label for the last `calcite-action-group`.                                                                                                                                                                                                                                                                                  |string &#124; undefined |FALSE                 |
#'  |expandDisabled       |expand-disabled         |When `true`, the expand-toggling behavior is disabled.                                                                                                                                                                                                                                                                                               |boolean                 |TRUE                  |
#'  |expanded             |expanded                |When `true`, expands the component and its contents.                                                                                                                                                                                                                                                                                                 |boolean                 |TRUE                  |
#'  |layout               |layout                  |Specifies the layout of the component.                                                                                                                                                                                                                                                                                                               |Check API reference     |TRUE                  |
#'  |messageOverrides     |NA                      |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                           |Check API reference     |FALSE                 |
#'  |overlayPositioning   |overlay-positioning     |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`. |OverlayPositioning      |TRUE                  |
#'  |position             |position                |Specifies the position of the component depending on the element's `dir` property.                                                                                                                                                                                                                                                                   |Check API reference     |TRUE                  |
#'  |scale                |scale                   |Specifies the size of the expand `calcite-action`.                                                                                                                                                                                                                                                                                                   |Scale                   |TRUE                  |
#'  |selectionAppearance  |selection-appearance    |Specifies the selection appearance of the component                                                                                                                                                                                                                                                                                                  |Check API reference     |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                           |
#'  |:------------------------|:-----------------------------------------------------|
#'  |calciteActionPadCollapse |Fires when the component's content area is collapsed. |
#'  |calciteActionPadExpand   |Fires when the component's content area is expanded.  |
#'  |calciteActionPadToggle   |Fires when the `expanded` property is toggled.        |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                |
#'  |:-----------------|:----------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-action`s to the component.      |
#'  |expand-tooltip    |A slot to set the `calcite-tooltip` for the expand toggle. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/action-pad/)
#'
#' @examples
#' calcite_action_pad(
#'   scale = 'm',
#'   expand_tooltip = 'expand-tooltip content'
#' )
calcite_action_pad <- function(
  ...,
  id = NULL,
  actions_end_group_label = NULL,
  expand_disabled = NULL,
  expanded = NULL,
  layout = NULL,
  message_overrides = NULL,
  overlay_positioning = NULL,
  position = NULL,
  scale = NULL,
  selection_appearance = NULL,
  expand_tooltip = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(actions_end_group_label, null.ok = TRUE)
checkmate::assertFlag(expand_disabled, null.ok = TRUE)
checkmate::assertFlag(expanded, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `actions-end-group-label` = actions_end_group_label,
    `expand-disabled` = expand_disabled,
    expanded = expanded,
    layout = layout,
    message_overrides = message_overrides,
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
    add_slot(expand_tooltip, "expand-tooltip")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-action-pad-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-action-pad.js"
  )

  res <- htmltools::tag(
      "calcite-action-pad",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
