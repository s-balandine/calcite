#' Create a FlowItem component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param before_back Specifies a function to run before the component is removed from its parent `calcite-flow`.
#' @param before_close Specifies a function to run before the component closes.
#' @param closable When `true`, displays a close button in the trailing side of the component's header.
#' @param closed When `true`, hides the component.
#' @param collapsed When `true`, hides the component's content area.
#' @param collapse_direction When `collapsible` is `true`, specifies the direction of the collapse icon.
#' @param collapsible When `true`, the component is collapsible.
#' @param description Specifies a description for the component.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param heading Specifies the component's heading text.
#' @param heading_level Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.
#' @param icon Specifies an icon to display.
#' @param icon_flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`.
#' @param loading When `true`, a busy indicator is displayed.
#' @param menu_open When `true`, the action menu items in the `header-menu-actions` slot are open.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param scale Specifies the size of the component.
#' @param selected When `true`, the component is displayed within a parent `calcite-flow`.
#' @param show_back_button When `true`, displays a back button in the component's header.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param action_bar A slot for adding a `calcite-action-bar` to the component.
#' @param alerts A slot for adding `calcite-alert`s to the component.
#' @param content_top A slot for adding content above the unnamed (default) slot and below the action-bar slot (if populated).
#' @param content_bottom A slot for adding content below the unnamed (default) slot and above the footer slot (if populated)
#' @param header_top A slot for adding custom content above the header actions and content.
#' @param header_actions_start A slot for adding `calcite-action`s or content to the start side of the component's header.
#' @param header_actions_end A slot for adding `calcite-action`s or content to the end side of the component's header.
#' @param header_content A slot for adding custom content to the component's header.
#' @param header_menu_actions A slot for adding an overflow menu with `calcite-action`s inside a `calcite-dropdown`.
#' @param fab A slot for adding a `calcite-fab` (floating action button) to perform an action.
#' @param footer A slot for adding custom content to the component's footer. Should not be used with the `footer-start` or `footer-end` slots.
#' @param footer_end A slot for adding a trailing footer custom content. Should not be used with the `footer` slot.
#' @param footer_start A slot for adding a leading footer custom content. Should not be used with the `footer` slot.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute           |Description                                                                                                                                                                                                                                                                                                                                          |Values                        |Reflects to Attribute |
#'  |:------------------|:-------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------------|:---------------------|
#'  |beforeBack         |NA                  |Specifies a function to run before the component is removed from its parent `calcite-flow`.                                                                                                                                                                                                                                                          |Check API reference           |FALSE                 |
#'  |beforeClose        |NA                  |Specifies a function to run before the component closes.                                                                                                                                                                                                                                                                                             |Check API reference           |FALSE                 |
#'  |closable           |closable            |When `true`, displays a close button in the trailing side of the component's header.                                                                                                                                                                                                                                                                 |boolean                       |TRUE                  |
#'  |closed             |closed              |When `true`, hides the component.                                                                                                                                                                                                                                                                                                                    |boolean                       |TRUE                  |
#'  |collapsed          |collapsed           |When `true`, hides the component's content area.                                                                                                                                                                                                                                                                                                     |boolean                       |TRUE                  |
#'  |collapseDirection  |collapse-direction  |When `collapsible` is `true`, specifies the direction of the collapse icon.                                                                                                                                                                                                                                                                          |CollapseDirection             |FALSE                 |
#'  |collapsible        |collapsible         |When `true`, the component is collapsible.                                                                                                                                                                                                                                                                                                           |boolean                       |TRUE                  |
#'  |description        |description         |Specifies a description for the component.                                                                                                                                                                                                                                                                                                           |string &#124; undefined       |FALSE                 |
#'  |disabled           |disabled            |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                                                                                                                                                                             |boolean                       |TRUE                  |
#'  |heading            |heading             |Specifies the component's heading text.                                                                                                                                                                                                                                                                                                              |string &#124; undefined       |FALSE                 |
#'  |headingLevel       |heading-level       |Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.                                                                                                                                                                                                                     |HeadingLevel &#124; undefined |TRUE                  |
#'  |icon               |icon                |Specifies an icon to display.                                                                                                                                                                                                                                                                                                                        |IconName &#124; undefined     |TRUE                  |
#'  |iconFlipRtl        |icon-flip-rtl       |When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`.                                                                                                                                                                                                                                                      |boolean                       |TRUE                  |
#'  |loading            |loading             |When `true`, a busy indicator is displayed.                                                                                                                                                                                                                                                                                                          |boolean                       |TRUE                  |
#'  |menuOpen           |menu-open           |When `true`, the action menu items in the `header-menu-actions` slot are open.                                                                                                                                                                                                                                                                       |boolean                       |TRUE                  |
#'  |messageOverrides   |NA                  |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                           |Check API reference           |FALSE                 |
#'  |overlayPositioning |overlay-positioning |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`. |OverlayPositioning            |TRUE                  |
#'  |scale              |scale               |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                 |Scale                         |TRUE                  |
#'  |selected           |selected            |When `true`, the component is displayed within a parent `calcite-flow`.                                                                                                                                                                                                                                                                              |boolean                       |TRUE                  |
#'  |showBackButton     |show-back-button    |When `true`, displays a back button in the component's header.                                                                                                                                                                                                                                                                                       |boolean                       |FALSE                 |
#'  |topLayerDisabled   |top-layer-disabled  |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                     |boolean                       |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                   |Description                                            |
#'  |:-----------------------|:------------------------------------------------------|
#'  |calciteFlowItemBack     |Fires when the component's back button is clicked.     |
#'  |calciteFlowItemClose    |Fires when the component's close button is clicked.    |
#'  |calciteFlowItemCollapse |Fires when the component's content area is collapsed.  |
#'  |calciteFlowItemExpand   |Fires when the component's content area is expanded.   |
#'  |calciteFlowItemScroll   |Fires when the component's content is scrolled.        |
#'  |calciteFlowItemToggle   |Fires when the component's collapse button is clicked. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot                 |Description                                                                                                                   |
#'  |:--------------------|:-----------------------------------------------------------------------------------------------------------------------------|
#'  |Default (unnamed)    |A slot for adding custom content.                                                                                             |
#'  |action-bar           |A slot for adding a `calcite-action-bar` to the component.                                                                    |
#'  |alerts               |A slot for adding `calcite-alert`s to the component.                                                                          |
#'  |content-top          |A slot for adding content above the unnamed (default) slot and below the action-bar slot (if populated).                      |
#'  |content-bottom       |A slot for adding content below the unnamed (default) slot and above the footer slot (if populated)                           |
#'  |header-top           |A slot for adding custom content above the header actions and content.                                                        |
#'  |header-actions-start |A slot for adding `calcite-action`s or content to the start side of the component's header.                                   |
#'  |header-actions-end   |A slot for adding `calcite-action`s or content to the end side of the component's header.                                     |
#'  |header-content       |A slot for adding custom content to the component's header.                                                                   |
#'  |header-menu-actions  |A slot for adding an overflow menu with `calcite-action`s inside a `calcite-dropdown`.                                        |
#'  |heading              |A slot for adding content to the heading area of the default header. Takes precedence over the `heading` property.            |
#'  |description          |A slot for adding content to the description area of the default header. Takes precedence over the `description` property.    |
#'  |fab                  |A slot for adding a `calcite-fab` (floating action button) to perform an action.                                              |
#'  |footer               |A slot for adding custom content to the component's footer. Should not be used with the `footer-start` or `footer-end` slots. |
#'  |footer-end           |A slot for adding a trailing footer custom content. Should not be used with the `footer` slot.                                |
#'  |footer-start         |A slot for adding a leading footer custom content. Should not be used with the `footer` slot.                                 |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/flow-item/)
#'
#' @examples
#' calcite_flow_item(
#'   description = 'example',
#'   disabled = TRUE,
#'   heading = 'example',
#'   icon = 'example',
#'   scale = 'm',
#'   action_bar = 'action-bar content',
#'   alerts = 'alerts content',
#'   content_top = 'content-top content',
#'   content_bottom = 'content-bottom content',
#'   header_top = 'header-top content',
#'   header_actions_start = 'header-actions-start content',
#'   header_actions_end = 'header-actions-end content',
#'   header_content = 'header-content content',
#'   header_menu_actions = 'header-menu-actions content',
#'   fab = 'fab content',
#'   footer = 'footer content',
#'   footer_end = 'footer-end content',
#'   footer_start = 'footer-start content'
#' )
calcite_flow_item <- function(
  ...,
  id = NULL,
  before_back = NULL,
  before_close = NULL,
  closable = NULL,
  closed = NULL,
  collapsed = NULL,
  collapse_direction = NULL,
  collapsible = NULL,
  description = NULL,
  disabled = NULL,
  heading = NULL,
  heading_level = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  loading = NULL,
  menu_open = NULL,
  message_overrides = NULL,
  overlay_positioning = NULL,
  scale = NULL,
  selected = NULL,
  show_back_button = NULL,
  top_layer_disabled = NULL,
  action_bar = NULL,
  alerts = NULL,
  content_top = NULL,
  content_bottom = NULL,
  header_top = NULL,
  header_actions_start = NULL,
  header_actions_end = NULL,
  header_content = NULL,
  header_menu_actions = NULL,
  fab = NULL,
  footer = NULL,
  footer_end = NULL,
  footer_start = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(closable, null.ok = TRUE)
checkmate::assertFlag(closed, null.ok = TRUE)
checkmate::assertFlag(collapsed, null.ok = TRUE)
checkmate::assertFlag(collapsible, null.ok = TRUE)
checkmate::assertString(description, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(heading, null.ok = TRUE)
checkmate::assertChoice(heading_level, choices = c("1", "2", "3", "4", "5", "6"), null.ok = TRUE)
checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
checkmate::assertFlag(loading, null.ok = TRUE)
checkmate::assertFlag(menu_open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(selected, null.ok = TRUE)
checkmate::assertFlag(show_back_button, null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    before_back = before_back,
    before_close = before_close,
    closable = closable,
    closed = closed,
    collapsed = collapsed,
    `collapse-direction` = collapse_direction,
    collapsible = collapsible,
    description = description,
    disabled = disabled,
    heading = heading,
    `heading-level` = heading_level,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    loading = loading,
    `menu-open` = menu_open,
    message_overrides = message_overrides,
    `overlay-positioning` = overlay_positioning,
    scale = scale,
    selected = selected,
    `show-back-button` = show_back_button,
    `top-layer-disabled` = top_layer_disabled
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(action_bar, "action-bar"),
    add_slot(alerts, "alerts"),
    add_slot(content_top, "content-top"),
    add_slot(content_bottom, "content-bottom"),
    add_slot(header_top, "header-top"),
    add_slot(header_actions_start, "header-actions-start"),
    add_slot(header_actions_end, "header-actions-end"),
    add_slot(header_content, "header-content"),
    add_slot(header_menu_actions, "header-menu-actions"),
    add_slot(fab, "fab"),
    add_slot(footer, "footer"),
    add_slot(footer_end, "footer-end"),
    add_slot(footer_start, "footer-start")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-flow-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-flow-item.js"
  )

  res <- htmltools::tag(
      "calcite-flow-item",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
