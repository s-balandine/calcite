#' Create a Notice component
#'
#' 
#'
#' Notices are intended to be used to present users with important-but-not-crucial contextual tips or copy. Because notices are displayed inline, a common use case is displaying them on page-load to present users with short hints or contextual copy. They are optionally closable - useful for keeping track of whether or not a user has closed the notice. You can also choose not to display a notice on page load and set the "active" attribute as needed to contextually provide inline messaging to users.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param appearance Specifies the appearance of the component.
#' @param closable When `true`, displays a close button in the component.
#' @param icon When `true`, shows a default recommended icon. Alternatively, pass a Calcite UI Icon name to display a specific icon.
#' @param icon_flip_rtl When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).
#' @param kind Specifies the kind of the component, which will apply to the top border and icon.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param open When `true`, the component is visible.
#' @param scale Specifies the size of the component.
#' @param width Specifies the width of the component. [Deprecated] The `"half"` value is deprecated in v3.0.0, removal target v6.0.0 - use `"full"` instead.
#' @param title A slot for adding a title.
#' @param message A slot for adding a message.
#' @param link A slot for adding a `calcite-action` to take, such as: "undo", "try again", "link to page", etc.
#' @param actions_end A slot for adding `calcite-action`s to the end of the component. It is recommended to use two or less `calcite-action`s.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute     |Description                                                                                                                |Values                                   |Reflects to Attribute |
#'  |:----------------|:-------------|:--------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |appearance       |appearance    |Specifies the appearance of the component.                                                                                 |Check API reference                      |TRUE                  |
#'  |closable         |closable      |When `true`, displays a close button in the component.                                                                     |boolean                                  |TRUE                  |
#'  |icon             |icon          |When `true`, shows a default recommended icon. Alternatively, pass a Calcite UI Icon name to display a specific icon.      |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |iconFlipRtl      |icon-flip-rtl |When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).                               |boolean                                  |TRUE                  |
#'  |kind             |kind          |Specifies the kind of the component, which will apply to the top border and icon.                                          |Check API reference                      |TRUE                  |
#'  |messageOverrides |NA            |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference                      |FALSE                 |
#'  |open             |open          |When `true`, the component is visible.                                                                                     |boolean                                  |TRUE                  |
#'  |scale            |scale         |Specifies the size of the component.                                                                                       |Scale                                    |TRUE                  |
#'  |width            |width         |Check API reference                                                                                                        |Check API reference                      |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                                                                              |
#'  |:------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteNoticeBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteNoticeBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteNoticeClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteNoticeOpen        |Fires when the component is open and animation is complete.                                              |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot        |Description                                                                                                              |
#'  |:-----------|:------------------------------------------------------------------------------------------------------------------------|
#'  |title       |A slot for adding a title.                                                                                               |
#'  |message     |A slot for adding a message.                                                                                             |
#'  |link        |A slot for adding a `calcite-action` to take, such as: "undo", "try again", "link to page", etc.                         |
#'  |actions-end |A slot for adding `calcite-action`s to the end of the component. It is recommended to use two or less `calcite-action`s. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/notice/)
#'
#' @examples
#' calcite_notice(
#'   icon = TRUE,
#'   open = TRUE,
#'   scale = 'm',
#'   title = 'title content',
#'   message = 'message content',
#'   link = 'link content',
#'   actions_end = 'actions-end content'
#' )
calcite_notice <- function(
  ...,
  id = NULL,
  appearance = NULL,
  closable = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  kind = NULL,
  message_overrides = NULL,
  open = NULL,
  scale = NULL,
  width = NULL,
  title = NULL,
  message = NULL,
  link = NULL,
  actions_end = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(closable, null.ok = TRUE)
checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    appearance = appearance,
    closable = closable,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    kind = kind,
    message_overrides = message_overrides,
    open = open,
    scale = scale,
    width = width
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(title, "title"),
    add_slot(message, "message"),
    add_slot(link, "link"),
    add_slot(actions_end, "actions-end")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-notice-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-notice.js"
  )

  res <- htmltools::tag(
      "calcite-notice",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
