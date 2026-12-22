#' Create a MenuItem component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute     |Description                                                                                                                |Values                       |Reflects to Attribute |
#'  |:----------------|:-------------|:--------------------------------------------------------------------------------------------------------------------------|:----------------------------|:---------------------|
#'  |active           |active        |When `true`, the component is highlighted.                                                                                 |boolean                      |TRUE                  |
#'  |breadcrumb       |breadcrumb    |When `true`, the component displays a breadcrumb trail for use as a navigational aid.                                      |boolean                      |TRUE                  |
#'  |href             |href          |Specifies the URL destination of the component, which can be set as an absolute or relative path.                          |string &#124; undefined      |FALSE                 |
#'  |iconEnd          |icon-end      |Specifies an icon to display at the end of the component.                                                                  |IconName &#124; undefined    |TRUE                  |
#'  |iconFlipRtl      |icon-flip-rtl |Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).                |FlipContext &#124; undefined |TRUE                  |
#'  |iconStart        |icon-start    |Specifies an icon to display at the start of the component.                                                                |IconName &#124; undefined    |TRUE                  |
#'  |label            |label         |Specifies an accessible label for the component.                                                                           |string                       |FALSE                 |
#'  |messageOverrides |NA            |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference          |FALSE                 |
#'  |open             |open          |When `true`, the component will display any slotted `calcite-menu-item` in an open overflow menu.                          |boolean                      |TRUE                  |
#'  |rel              |rel           |Defines the relationship between the `href` value and the current document.                                                |string &#124; undefined      |TRUE                  |
#'  |scale            |scale         |Specifies the size of the component.                                                                                       |Scale                        |TRUE                  |
#'  |target           |target        |Specifies where to open the linked document defined in the `href` property.                                                |string &#124; undefined      |TRUE                  |
#'  |text             |text          |Specifies the text to display.                                                                                             |string &#124; undefined      |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                 |Description                           |
#'  |:---------------------|:-------------------------------------|
#'  |calciteMenuItemSelect |Emits when the component is selected. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot         |Description                                          |
#'  |:------------|:----------------------------------------------------|
#'  |submenu-item |A slot for adding `calcite-menu-item`s in a submenu. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param active When `true`, the component is highlighted.
#' @param breadcrumb When `true`, the component displays a breadcrumb trail for use as a navigational aid.
#' @param href Specifies the URL destination of the component, which can be set as an absolute or relative path.
#' @param icon_end Specifies an icon to display at the end of the component.
#' @param icon_flip_rtl Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).
#' @param icon_start Specifies an icon to display at the start of the component.
#' @param label Specifies an accessible label for the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param open When `true`, the component will display any slotted `calcite-menu-item` in an open overflow menu.
#' @param rel Defines the relationship between the `href` value and the current document.
#' @param scale Specifies the size of the component.
#' @param target Specifies where to open the linked document defined in the `href` property.
#' @param text Specifies the text to display.
#' @param submenu_item A slot for adding `calcite-menu-item`s in a submenu.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/menu-item/)
#' @examples
#' calcite_menu_item(
#'   label = 'example',
#'   open = TRUE,
#'   scale = 'm',
#'   submenu_item = 'submenu-item content'
#' )
calcite_menu_item <- function(
  ...,
  id = NULL,
  active = NULL,
  breadcrumb = NULL,
  href = NULL,
  icon_end = NULL,
  icon_flip_rtl = NULL,
  icon_start = NULL,
  label = NULL,
  message_overrides = NULL,
  open = NULL,
  rel = NULL,
  scale = NULL,
  target = NULL,
  text = NULL,
  submenu_item = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(active, null.ok = TRUE)
  checkmate::assertFlag(breadcrumb, null.ok = TRUE)
  checkmate::assertString(href, null.ok = TRUE)
  checkmate::assertString(icon_end, null.ok = TRUE)
  checkmate::assertChoice(icon_flip_rtl, choices = c("both", "start", "end"), null.ok = TRUE)
  checkmate::assertString(icon_start, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(open, null.ok = TRUE)
  checkmate::assertString(rel, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertString(target, null.ok = TRUE)
  checkmate::assertString(text, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    active = active,
    breadcrumb = breadcrumb,
    href = href,
    `icon-end` = icon_end,
    `icon-flip-rtl` = icon_flip_rtl,
    `icon-start` = icon_start,
    label = label,
    message_overrides = message_overrides,
    open = open,
    rel = rel,
    scale = scale,
    target = target,
    text = text
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(submenu_item, "submenu-item")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-menu-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-menu-item.js"
  )

  res <- htmltools::tag(
      "calcite-menu-item",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
