#' Create a Popover component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param auto_close When `true`, clicking outside of the component automatically closes open `calcite-popover`s.
#' @param closable When `true`, displays a close button in the component.
#' @param flip_disabled When `true`, prevents flipping the component's placement when overlapping its `referenceElement`.
#' @param flip_placements Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.
#' @param focus_trap_disabled When `true`, prevents focus trapping.
#' @param focus_trap_options Specifies custom focus trap configuration on the component. - `"allowOutsideClick`" allows outside clicks. - `"initialFocus"` enables initial focus. - `"returnFocusOnDeactivate"` returns focus when not active. - `"extraContainers"` specifies additional focusable elements external to the trap, such as 3rd-party components appending elements to the document body. - `"setReturnFocus"` customizes the element to which focus is returned when the trap is deactivated. Return `false` to prevent focus return, or `undefined` to use the default behavior (returning focus to the element focused before activation).
#' @param heading Specifies the component's heading text.
#' @param heading_level Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.
#' @param label Specifies an accessible label for the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param offset_distance Specifies the distance to position the component away from the `referenceElement`.
#' @param offset_skidding Specifies the distance to position the component along the `referenceElement`.
#' @param open When `true`, displays and positions the component.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placement Determines where the component will be positioned relative to the `referenceElement`.
#' @param pointer_disabled When `true`, removes the caret pointer.
#' @param reference_element The `referenceElement` is used to position the component according to its `placement` value. Setting the value to an `HTMLElement` is preferred so the component does not need to query the DOM. However, a string `id` of the reference element can also be used. The component should not be placed within its own `referenceElement` to avoid unintended behavior.
#' @param scale Specifies the size of the component.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param trigger_disabled When `true`, disables automatically toggling the component when its `referenceElement` has been triggered. This property can be set to `true` to manage when the component is open.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute           |Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |Values                         |Reflects to Attribute |
#'  |:------------------|:-------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:------------------------------|:---------------------|
#'  |autoClose          |auto-close          |When `true`, clicking outside of the component automatically closes open `calcite-popover`s.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |boolean                        |TRUE                  |
#'  |closable           |closable            |When `true`, displays a close button in the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |boolean                        |TRUE                  |
#'  |flipDisabled       |flip-disabled       |When `true`, prevents flipping the component's placement when overlapping its `referenceElement`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |boolean                        |TRUE                  |
#'  |flipPlacements     |NA                  |Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |Check API reference            |FALSE                 |
#'  |focusTrapDisabled  |focus-trap-disabled |When `true`, prevents focus trapping.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |boolean                        |TRUE                  |
#'  |focusTrapOptions   |NA                  |Specifies custom focus trap configuration on the component.  - `"allowOutsideClick`" allows outside clicks. - `"initialFocus"` enables initial focus. - `"returnFocusOnDeactivate"` returns focus when not active. - `"extraContainers"` specifies additional focusable elements external to the trap, such as 3rd-party components appending elements to the document body. - `"setReturnFocus"` customizes the element to which focus is returned when the trap is deactivated. Return `false` to prevent focus return, or `undefined` to use the default behavior (returning focus to the element focused before activation). |Check API reference            |FALSE                 |
#'  |heading            |heading             |Specifies the component's heading text.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |string &#124; undefined        |FALSE                 |
#'  |headingLevel       |heading-level       |Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |HeadingLevel &#124; undefined  |TRUE                  |
#'  |label              |label               |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |string                         |FALSE                 |
#'  |messageOverrides   |NA                  |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |Check API reference            |FALSE                 |
#'  |offsetDistance     |offset-distance     |Specifies the distance to position the component away from the `referenceElement`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |number                         |TRUE                  |
#'  |offsetSkidding     |offset-skidding     |Specifies the distance to position the component along the `referenceElement`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |number                         |TRUE                  |
#'  |open               |open                |When `true`, displays and positions the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |boolean                        |TRUE                  |
#'  |overlayPositioning |overlay-positioning |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.                                                                                                                                                                                                                                                                             |OverlayPositioning             |TRUE                  |
#'  |placement          |placement           |Determines where the component will be positioned relative to the `referenceElement`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |LogicalPlacement               |TRUE                  |
#'  |pointerDisabled    |pointer-disabled    |When `true`, removes the caret pointer.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |boolean                        |TRUE                  |
#'  |referenceElement   |reference-element   |The `referenceElement` is used to position the component according to its `placement` value.  Setting the value to an `HTMLElement` is preferred so the component does not need to query the DOM.  However, a string `id` of the reference element can also be used.  The component should not be placed within its own `referenceElement` to avoid unintended behavior.                                                                                                                                                                                                                                                         |ReferenceElement &#124; string |FALSE                 |
#'  |scale              |scale               |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |Scale                          |TRUE                  |
#'  |topLayerDisabled   |top-layer-disabled  |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                                                                                                                                                                                                                                                                                                 |boolean                        |TRUE                  |
#'  |triggerDisabled    |trigger-disabled    |When `true`, disables automatically toggling the component when its `referenceElement` has been triggered.  This property can be set to `true` to manage when the component is open.                                                                                                                                                                                                                                                                                                                                                                                                                                             |boolean                        |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                     |Description                                                                                              |
#'  |:-------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calcitePopoverBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calcitePopoverBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calcitePopoverClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calcitePopoverOpen        |Fires when the component is open and animation is complete.                                              |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                       |
#'  |:-----------------|:---------------------------------|
#'  |Default (unnamed) |A slot for adding custom content. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/popover/)
#'
#' @examples
#' calcite_popover(
#'   heading = 'example',
#'   label = 'example',
#'   open = TRUE,
#'   scale = 'm'
#' )
calcite_popover <- function(
  ...,
  id = NULL,
  auto_close = NULL,
  closable = NULL,
  flip_disabled = NULL,
  flip_placements = NULL,
  focus_trap_disabled = NULL,
  focus_trap_options = NULL,
  heading = NULL,
  heading_level = NULL,
  label = NULL,
  message_overrides = NULL,
  offset_distance = NULL,
  offset_skidding = NULL,
  open = NULL,
  overlay_positioning = NULL,
  placement = NULL,
  pointer_disabled = NULL,
  reference_element = NULL,
  scale = NULL,
  top_layer_disabled = NULL,
  trigger_disabled = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(auto_close, null.ok = TRUE)
checkmate::assertFlag(closable, null.ok = TRUE)
checkmate::assertFlag(flip_disabled, null.ok = TRUE)
checkmate::assertFlag(focus_trap_disabled, null.ok = TRUE)
checkmate::assertString(heading, null.ok = TRUE)
checkmate::assertChoice(heading_level, choices = c("1", "2", "3", "4", "5", "6"), null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertNumber(offset_distance, null.ok = TRUE)
checkmate::assertNumber(offset_skidding, null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertChoice(placement, choices = c("top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end", "left", "right"), null.ok = TRUE)
checkmate::assertFlag(pointer_disabled, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)
checkmate::assertFlag(trigger_disabled, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `auto-close` = auto_close,
    closable = closable,
    `flip-disabled` = flip_disabled,
    flip_placements = flip_placements,
    `focus-trap-disabled` = focus_trap_disabled,
    focus_trap_options = focus_trap_options,
    heading = heading,
    `heading-level` = heading_level,
    label = label,
    message_overrides = message_overrides,
    `offset-distance` = offset_distance,
    `offset-skidding` = offset_skidding,
    open = open,
    `overlay-positioning` = overlay_positioning,
    placement = placement,
    `pointer-disabled` = pointer_disabled,
    `reference-element` = reference_element,
    scale = scale,
    `top-layer-disabled` = top_layer_disabled,
    `trigger-disabled` = trigger_disabled
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-popover-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-popover.js"
  )

  res <- htmltools::tag(
      "calcite-popover",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
