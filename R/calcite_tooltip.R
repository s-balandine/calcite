#' Create a Tooltip component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param close_on_click Closes the component when the `referenceElement` is clicked.
#' @param label Specifies an accessible label for the component.
#' @param offset_distance Specifies the distance to position the component away from the `referenceElement`.
#' @param offset_skidding Specifies the distance to position the component along the `referenceElement`.
#' @param open When `true`, the component is open.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placement Determines where the component will be positioned relative to the `referenceElement`.
#' @param pointer_disabled When `true`, removes the caret pointer.
#' @param reference_element The `referenceElement` is used to position the component according to its `placement` value. Setting the value to an `HTMLElement` is preferred so the component does not need to query the DOM. However, a string `id` of the reference element can also be used. The component should not be placed within its own `referenceElement` to avoid unintended behavior.
#' @param scale Specifies the size of the component.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute           |Description                                                                                                                                                                                                                                                                                                                                                              |Values                                          |Reflects to Attribute |
#'  |:------------------|:-------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------------------------------|:---------------------|
#'  |closeOnClick       |close-on-click      |Closes the component when the `referenceElement` is clicked.                                                                                                                                                                                                                                                                                                             |boolean                                         |TRUE                  |
#'  |label              |label               |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                                         |string &#124; undefined                         |FALSE                 |
#'  |offsetDistance     |offset-distance     |Specifies the distance to position the component away from the `referenceElement`.                                                                                                                                                                                                                                                                                       |number                                          |TRUE                  |
#'  |offsetSkidding     |offset-skidding     |Specifies the distance to position the component along the `referenceElement`.                                                                                                                                                                                                                                                                                           |number                                          |TRUE                  |
#'  |open               |open                |When `true`, the component is open.                                                                                                                                                                                                                                                                                                                                      |boolean                                         |TRUE                  |
#'  |overlayPositioning |overlay-positioning |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.                     |OverlayPositioning                              |TRUE                  |
#'  |placement          |placement           |Determines where the component will be positioned relative to the `referenceElement`.                                                                                                                                                                                                                                                                                    |LogicalPlacement                                |TRUE                  |
#'  |pointerDisabled    |pointer-disabled    |When `true`, removes the caret pointer.                                                                                                                                                                                                                                                                                                                                  |boolean                                         |TRUE                  |
#'  |referenceElement   |reference-element   |The `referenceElement` is used to position the component according to its `placement` value.  Setting the value to an `HTMLElement` is preferred so the component does not need to query the DOM.  However, a string `id` of the reference element can also be used.  The component should not be placed within its own `referenceElement` to avoid unintended behavior. |ReferenceElement &#124; string &#124; undefined |FALSE                 |
#'  |scale              |scale               |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                                     |Scale                                           |TRUE                  |
#'  |topLayerDisabled   |top-layer-disabled  |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                                         |boolean                                         |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                     |Description                                                                                              |
#'  |:-------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteTooltipBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteTooltipBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteTooltipClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteTooltipOpen        |Fires when the component is open and animation is complete.                                              |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description             |
#'  |:-----------------|:-----------------------|
#'  |Default (unnamed) |A slot for adding text. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/tooltip/)
#'
#' @examples
#' calcite_tooltip(
#'   label = 'example',
#'   open = TRUE,
#'   scale = 'm'
#' )
calcite_tooltip <- function(
  ...,
  id = NULL,
  close_on_click = NULL,
  label = NULL,
  offset_distance = NULL,
  offset_skidding = NULL,
  open = NULL,
  overlay_positioning = NULL,
  placement = NULL,
  pointer_disabled = NULL,
  reference_element = NULL,
  scale = NULL,
  top_layer_disabled = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(close_on_click, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertNumber(offset_distance, null.ok = TRUE)
checkmate::assertNumber(offset_skidding, null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertChoice(placement, choices = c("top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end", "left", "right"), null.ok = TRUE)
checkmate::assertFlag(pointer_disabled, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `close-on-click` = close_on_click,
    label = label,
    `offset-distance` = offset_distance,
    `offset-skidding` = offset_skidding,
    open = open,
    `overlay-positioning` = overlay_positioning,
    placement = placement,
    `pointer-disabled` = pointer_disabled,
    `reference-element` = reference_element,
    scale = scale,
    `top-layer-disabled` = top_layer_disabled
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-tooltip-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-tooltip.js"
  )

  res <- htmltools::tag(
      "calcite-tooltip",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
