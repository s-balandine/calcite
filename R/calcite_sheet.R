#' Create a Sheet component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param before_close Passes a function to run before the component closes.
#' @param display_mode Specifies the display mode - `"float"` separates content from main layout, and `"overlay"` displays on top of center content.
#' @param escape_disabled When `true`, disables the default close on escape behavior.
#' @param focus_trap_disabled When `true`, prevents focus trapping.
#' @param focus_trap_options Specifies custom focus trap configuration on the component. - `"allowOutsideClick"` allows outside clicks. - `"initialFocus"` enables initial focus. - `"returnFocusOnDeactivate"` returns focus when not active. - `"extraContainers"` specifies additional focusable elements external to the trap, such as 3rd-party components appending elements to the document body. - `"setReturnFocus"` customizes the element to which focus is returned when the trap is deactivated. Return `false` to prevent focus return, or `undefined` to use the default behavior (returning focus to the element focused before activation).
#' @param height Specifies the component's height.
#' @param height_scale When `position` is `"block-start"` or `"block-end"`, specifies the component's height.
#' @param label Specifies an accessible label for the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param modal_disabled When `true`, disables the default modal behavior, allowing interaction with content outside the component.
#' @param open When `true`, displays and positions the component.
#' @param outside_close_disabled When `true` and `modalDisabled` is `false`, disables the closing of the component when clicked outside.
#' @param position Determines where the component will be positioned.
#' @param resizable When `true`, the component is resizable.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param width Specifies the component's width.
#' @param width_scale When `position` is `"inline-start"` or `"inline-end"`, specifies the component's width.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                 |Attribute              |Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |Values                  |Reflects to Attribute |
#'  |:--------------------|:----------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |beforeClose          |NA                     |Passes a function to run before the component closes.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |Check API reference     |FALSE                 |
#'  |displayMode          |display-mode           |Specifies the display mode - `"float"` separates content from main layout, and `"overlay"` displays on top of center content.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |DisplayMode             |TRUE                  |
#'  |escapeDisabled       |escape-disabled        |When `true`, disables the default close on escape behavior.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |boolean                 |TRUE                  |
#'  |focusTrapDisabled    |focus-trap-disabled    |When `true`, prevents focus trapping.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |boolean                 |TRUE                  |
#'  |focusTrapOptions     |NA                     |Specifies custom focus trap configuration on the component.  - `"allowOutsideClick"` allows outside clicks. - `"initialFocus"` enables initial focus. - `"returnFocusOnDeactivate"` returns focus when not active. - `"extraContainers"` specifies additional focusable elements external to the trap, such as 3rd-party components appending elements to the document body. - `"setReturnFocus"` customizes the element to which focus is returned when the trap is deactivated. Return `false` to prevent focus return, or `undefined` to use the default behavior (returning focus to the element focused before activation). |Check API reference     |FALSE                 |
#'  |height               |height                 |Specifies the component's height.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |Height &#124; undefined |TRUE                  |
#'  |heightScale          |height-scale           |When `position` is `"block-start"` or `"block-end"`, specifies the component's height.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |Scale                   |TRUE                  |
#'  |label                |label                  |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |string                  |FALSE                 |
#'  |messageOverrides     |NA                     |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |Check API reference     |FALSE                 |
#'  |modalDisabled        |modal-disabled         |When `true`, disables the default modal behavior, allowing interaction with content outside the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |boolean                 |TRUE                  |
#'  |open                 |open                   |When `true`, displays and positions the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |boolean                 |TRUE                  |
#'  |outsideCloseDisabled |outside-close-disabled |When `true` and `modalDisabled` is `false`, disables the closing of the component when clicked outside.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |boolean                 |TRUE                  |
#'  |position             |position               |Determines where the component will be positioned.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |LogicalFlowPosition     |TRUE                  |
#'  |resizable            |resizable              |When `true`, the component is resizable.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |boolean                 |TRUE                  |
#'  |topLayerDisabled     |top-layer-disabled     |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                                                                                                                                                                                                                                                                                                 |boolean                 |TRUE                  |
#'  |width                |width                  |Specifies the component's width.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |Check API reference     |TRUE                  |
#'  |widthScale           |width-scale            |When `position` is `"inline-start"` or `"inline-end"`, specifies the component's width.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |Scale                   |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                   |Description                                                                                              |
#'  |:-----------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteSheetBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteSheetBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteSheetClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteSheetOpen        |Fires when the component is open and animation is complete.                                              |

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
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/sheet/)
#'
#' @examples
#' calcite_sheet(
#'   label = 'example',
#'   open = TRUE
#' )
calcite_sheet <- function(
  ...,
  id = NULL,
  before_close = NULL,
  display_mode = NULL,
  escape_disabled = NULL,
  focus_trap_disabled = NULL,
  focus_trap_options = NULL,
  height = NULL,
  height_scale = NULL,
  label = NULL,
  message_overrides = NULL,
  modal_disabled = NULL,
  open = NULL,
  outside_close_disabled = NULL,
  position = NULL,
  resizable = NULL,
  top_layer_disabled = NULL,
  width = NULL,
  width_scale = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertChoice(display_mode, choices = c("float", "overlay", "dock"), null.ok = TRUE)
checkmate::assertFlag(escape_disabled, null.ok = TRUE)
checkmate::assertFlag(focus_trap_disabled, null.ok = TRUE)
checkmate::assertChoice(height_scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertFlag(modal_disabled, null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertFlag(outside_close_disabled, null.ok = TRUE)
checkmate::assertChoice(position, choices = c("inline-start", "inline-end", "block-start", "block-end"), null.ok = TRUE)
checkmate::assertFlag(resizable, null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)
checkmate::assertChoice(width_scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    before_close = before_close,
    `display-mode` = display_mode,
    `escape-disabled` = escape_disabled,
    `focus-trap-disabled` = focus_trap_disabled,
    focus_trap_options = focus_trap_options,
    height = height,
    `height-scale` = height_scale,
    label = label,
    message_overrides = message_overrides,
    `modal-disabled` = modal_disabled,
    open = open,
    `outside-close-disabled` = outside_close_disabled,
    position = position,
    resizable = resizable,
    `top-layer-disabled` = top_layer_disabled,
    width = width,
    `width-scale` = width_scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-sheet-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-sheet.js"
  )

  res <- htmltools::tag(
      "calcite-sheet",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
