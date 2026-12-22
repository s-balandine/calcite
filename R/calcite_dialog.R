#' Create a Dialog component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param before_close Specifies a function to run before the component closes.
#' @param close_disabled When `true`, disables the component's close button.
#' @param description Specifies a description for the component.
#' @param drag_enabled When `true`, the component is draggable.
#' @param escape_disabled When `true`, disables the default close on escape behavior. By default, an open dialog can be dismissed by pressing the Esc key.
#' @param focus_trap_disabled When `true` and `modal` is `false`, prevents focus trapping.
#' @param focus_trap_options Specifies custom focus trap configuration on the component. - `"allowOutsideClick`" allows outside clicks. - `"initialFocus"` enables initial focus. - `"returnFocusOnDeactivate"` returns focus when not active. - `"extraContainers"` specifies additional focusable elements external to the trap, such as 3rd-party components appending elements to the document body. - `"setReturnFocus"` customizes the element to which focus is returned when the trap is deactivated. Return `false` to prevent focus return, or `undefined` to use the default behavior (returning focus to the element focused before activation).
#' @param fullscreen_disabled When `true`, the component will not display at fullscreen, which may be desired in limited display areas, such as mobile devices.
#' @param heading Specifies the component's heading text.
#' @param heading_level Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.
#' @param icon Specifies an icon to display.
#' @param icon_flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the component's `icon`.
#' @param kind Specifies the component's kind, which determines the top border styling.
#' @param loading When `true`, a busy indicator is displayed.
#' @param menu_open When `true`, the action menu items in the `header-menu-actions` slot are open.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param modal When `true`, displays a scrim blocking interaction underneath the component.
#' @param open When `true`, displays and positions the component.
#' @param outside_close_disabled When `true` and `modal` is `true`, disables the closing of the component when clicked outside.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placement Specifies the component's placement.
#' @param resizable When `true`, the component is resizable.
#' @param scale Specifies the size of the component.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param width Specifies the component's width.
#' @param width_scale Specifies the component's width.
#' @param custom_content A slot for displaying custom content. Will prevent the rendering of any default component UI, except for `box-shadow` and `corner-radius`.
#' @param action_bar A slot for adding a `calcite-action-bar` to the component.
#' @param alerts A slot for adding `calcite-alert`s to the component.
#' @param content_bottom A slot for adding content below the unnamed (default) slot and - if populated - the `footer` slot.
#' @param content_top A slot for adding content above the unnamed (default) slot and - if populated - below the `action-bar` slot.
#' @param header_actions_start A slot for adding actions or content to the starting side of the component's header.
#' @param header_actions_end A slot for adding actions or content to the ending side of the component's header.
#' @param header_content A slot for adding custom content to the component's header.
#' @param header_top A slot for adding custom content above the header actions and content.
#' @param header_menu_actions A slot for adding an overflow menu with actions inside a `calcite-dropdown`.
#' @param fab A slot for adding a `calcite-fab` (floating action button) to perform an action.
#' @param footer A slot for adding custom content to the component's footer. Should not be used with the `footer-start` or `footer-end` slots.
#' @param footer_end A slot for adding a trailing footer custom content. Should not be used with the `footer` slot.
#' @param footer_start A slot for adding a leading footer custom content. Should not be used with the `footer` slot.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                 |Attribute              |Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |Values                        |Reflects to Attribute |
#'  |:--------------------|:----------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------------|:---------------------|
#'  |beforeClose          |NA                     |Specifies a function to run before the component closes.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |Check API reference           |FALSE                 |
#'  |closeDisabled        |close-disabled         |When `true`, disables the component's close button.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |boolean                       |TRUE                  |
#'  |description          |description            |Specifies a description for the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |string &#124; undefined       |FALSE                 |
#'  |dragEnabled          |drag-enabled           |When `true`, the component is draggable.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |boolean                       |TRUE                  |
#'  |escapeDisabled       |escape-disabled        |When `true`, disables the default close on escape behavior.  By default, an open dialog can be dismissed by pressing the Esc key.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |boolean                       |TRUE                  |
#'  |focusTrapDisabled    |focus-trap-disabled    |When `true` and `modal` is `false`, prevents focus trapping.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |boolean                       |TRUE                  |
#'  |focusTrapOptions     |NA                     |Specifies custom focus trap configuration on the component.  - `"allowOutsideClick`" allows outside clicks. - `"initialFocus"` enables initial focus. - `"returnFocusOnDeactivate"` returns focus when not active. - `"extraContainers"` specifies additional focusable elements external to the trap, such as 3rd-party components appending elements to the document body. - `"setReturnFocus"` customizes the element to which focus is returned when the trap is deactivated. Return `false` to prevent focus return, or `undefined` to use the default behavior (returning focus to the element focused before activation). |Check API reference           |FALSE                 |
#'  |fullscreenDisabled   |fullscreen-disabled    |When `true`, the component will not display at fullscreen, which may be desired in limited display areas, such as mobile devices.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |boolean                       |TRUE                  |
#'  |heading              |heading                |Specifies the component's heading text.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |string &#124; undefined       |FALSE                 |
#'  |headingLevel         |heading-level          |Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |HeadingLevel &#124; undefined |TRUE                  |
#'  |icon                 |icon                   |Specifies an icon to display.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |IconName &#124; undefined     |TRUE                  |
#'  |iconFlipRtl          |icon-flip-rtl          |When `true` and the element direction is right-to-left (`"rtl"`), flips the component's `icon`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |boolean                       |TRUE                  |
#'  |kind                 |kind                   |Specifies the component's kind, which determines the top border styling.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |Check API reference           |TRUE                  |
#'  |loading              |loading                |When `true`, a busy indicator is displayed.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |boolean                       |TRUE                  |
#'  |menuOpen             |menu-open              |When `true`, the action menu items in the `header-menu-actions` slot are open.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |boolean                       |TRUE                  |
#'  |messageOverrides     |NA                     |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |Check API reference           |FALSE                 |
#'  |modal                |modal                  |When `true`, displays a scrim blocking interaction underneath the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |boolean                       |TRUE                  |
#'  |open                 |open                   |When `true`, displays and positions the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |boolean                       |TRUE                  |
#'  |outsideCloseDisabled |outside-close-disabled |When `true` and `modal` is `true`, disables the closing of the component when clicked outside.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |boolean                       |TRUE                  |
#'  |overlayPositioning   |overlay-positioning    |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.                                                                                                                                                                                                                                                                             |OverlayPositioning            |TRUE                  |
#'  |placement            |placement              |Specifies the component's placement.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |DialogPlacement               |TRUE                  |
#'  |resizable            |resizable              |When `true`, the component is resizable.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |boolean                       |TRUE                  |
#'  |scale                |scale                  |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |Scale                         |TRUE                  |
#'  |topLayerDisabled     |top-layer-disabled     |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                                                                                                                                                                                                                                                                                                 |boolean                       |TRUE                  |
#'  |width                |width                  |Specifies the component's width.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |Check API reference           |TRUE                  |
#'  |widthScale           |width-scale            |Specifies the component's width.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |Scale                         |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                                                                              |
#'  |:------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteDialogBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteDialogBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteDialogClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteDialogOpen        |Fires when the component is opened and animation is complete.                                            |
#'  |calciteDialogScroll      |Fires when the component's content is scrolled.                                                          |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot                 |Description                                                                                                                                |
#'  |:--------------------|:------------------------------------------------------------------------------------------------------------------------------------------|
#'  |Default (unnamed)    |A slot for adding content.                                                                                                                 |
#'  |custom-content       |A slot for displaying custom content. Will prevent the rendering of any default component UI, except for `box-shadow` and `corner-radius`. |
#'  |action-bar           |A slot for adding a `calcite-action-bar` to the component.                                                                                 |
#'  |alerts               |A slot for adding `calcite-alert`s to the component.                                                                                       |
#'  |content-bottom       |A slot for adding content below the unnamed (default) slot and - if populated - the `footer` slot.                                         |
#'  |content-top          |A slot for adding content above the unnamed (default) slot and - if populated - below the `action-bar` slot.                               |
#'  |header-actions-start |A slot for adding actions or content to the starting side of the component's header.                                                       |
#'  |header-actions-end   |A slot for adding actions or content to the ending side of the component's header.                                                         |
#'  |header-content       |A slot for adding custom content to the component's header.                                                                                |
#'  |header-top           |A slot for adding custom content above the header actions and content.                                                                     |
#'  |header-menu-actions  |A slot for adding an overflow menu with actions inside a `calcite-dropdown`.                                                               |
#'  |heading              |A slot for adding content to the heading area of the default header. Takes precedence over the `heading` property.                         |
#'  |description          |A slot for adding content to the description area of the default header. Takes precedence over the `description` property.                 |
#'  |fab                  |A slot for adding a `calcite-fab` (floating action button) to perform an action.                                                           |
#'  |footer               |A slot for adding custom content to the component's footer. Should not be used with the `footer-start` or `footer-end` slots.              |
#'  |footer-end           |A slot for adding a trailing footer custom content. Should not be used with the `footer` slot.                                             |
#'  |footer-start         |A slot for adding a leading footer custom content. Should not be used with the `footer` slot.                                              |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/dialog/)
#'
#' @examples
#' calcite_dialog(
#'   description = 'example',
#'   heading = 'example',
#'   icon = 'example',
#'   open = TRUE,
#'   scale = 'm',
#'   custom_content = 'custom-content content',
#'   action_bar = 'action-bar content',
#'   alerts = 'alerts content',
#'   content_bottom = 'content-bottom content',
#'   content_top = 'content-top content',
#'   header_actions_start = 'header-actions-start content',
#'   header_actions_end = 'header-actions-end content',
#'   header_content = 'header-content content',
#'   header_top = 'header-top content',
#'   header_menu_actions = 'header-menu-actions content',
#'   fab = 'fab content',
#'   footer = 'footer content',
#'   footer_end = 'footer-end content',
#'   footer_start = 'footer-start content'
#' )
calcite_dialog <- function(
  ...,
  id = NULL,
  before_close = NULL,
  close_disabled = NULL,
  description = NULL,
  drag_enabled = NULL,
  escape_disabled = NULL,
  focus_trap_disabled = NULL,
  focus_trap_options = NULL,
  fullscreen_disabled = NULL,
  heading = NULL,
  heading_level = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  kind = NULL,
  loading = NULL,
  menu_open = NULL,
  message_overrides = NULL,
  modal = NULL,
  open = NULL,
  outside_close_disabled = NULL,
  overlay_positioning = NULL,
  placement = NULL,
  resizable = NULL,
  scale = NULL,
  top_layer_disabled = NULL,
  width = NULL,
  width_scale = NULL,
  custom_content = NULL,
  action_bar = NULL,
  alerts = NULL,
  content_bottom = NULL,
  content_top = NULL,
  header_actions_start = NULL,
  header_actions_end = NULL,
  header_content = NULL,
  header_top = NULL,
  header_menu_actions = NULL,
  fab = NULL,
  footer = NULL,
  footer_end = NULL,
  footer_start = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(close_disabled, null.ok = TRUE)
checkmate::assertString(description, null.ok = TRUE)
checkmate::assertFlag(drag_enabled, null.ok = TRUE)
checkmate::assertFlag(escape_disabled, null.ok = TRUE)
checkmate::assertFlag(focus_trap_disabled, null.ok = TRUE)
checkmate::assertFlag(fullscreen_disabled, null.ok = TRUE)
checkmate::assertString(heading, null.ok = TRUE)
checkmate::assertChoice(heading_level, choices = c("1", "2", "3", "4", "5", "6"), null.ok = TRUE)
checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
checkmate::assertFlag(loading, null.ok = TRUE)
checkmate::assertFlag(menu_open, null.ok = TRUE)
checkmate::assertFlag(modal, null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertFlag(outside_close_disabled, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertFlag(resizable, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)
checkmate::assertChoice(width_scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    before_close = before_close,
    `close-disabled` = close_disabled,
    description = description,
    `drag-enabled` = drag_enabled,
    `escape-disabled` = escape_disabled,
    `focus-trap-disabled` = focus_trap_disabled,
    focus_trap_options = focus_trap_options,
    `fullscreen-disabled` = fullscreen_disabled,
    heading = heading,
    `heading-level` = heading_level,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    kind = kind,
    loading = loading,
    `menu-open` = menu_open,
    message_overrides = message_overrides,
    modal = modal,
    open = open,
    `outside-close-disabled` = outside_close_disabled,
    `overlay-positioning` = overlay_positioning,
    placement = placement,
    resizable = resizable,
    scale = scale,
    `top-layer-disabled` = top_layer_disabled,
    width = width,
    `width-scale` = width_scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(custom_content, "custom-content"),
    add_slot(action_bar, "action-bar"),
    add_slot(alerts, "alerts"),
    add_slot(content_bottom, "content-bottom"),
    add_slot(content_top, "content-top"),
    add_slot(header_actions_start, "header-actions-start"),
    add_slot(header_actions_end, "header-actions-end"),
    add_slot(header_content, "header-content"),
    add_slot(header_top, "header-top"),
    add_slot(header_menu_actions, "header-menu-actions"),
    add_slot(fab, "fab"),
    add_slot(footer, "footer"),
    add_slot(footer_end, "footer-end"),
    add_slot(footer_start, "footer-start")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-dialog-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-dialog.js"
  )

  res <- htmltools::tag(
      "calcite-dialog",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
