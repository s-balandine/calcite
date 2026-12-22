#' Create a TabTitle component
#'
#' 
#'
#' Tab-titles are optionally individually closable.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute     |Description                                                                                                                                        |Values                       |Reflects to Attribute |
#'  |:----------------|:-------------|:--------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------|:---------------------|
#'  |beforeClose      |NA            |Specifies a function to run before the component closes.                                                                                           |Check API reference          |FALSE                 |
#'  |closable         |closable      |When `true`, displays a close button in the component.                                                                                             |boolean                      |TRUE                  |
#'  |closed           |closed        |When `true`, hides the component.                                                                                                                  |boolean                      |TRUE                  |
#'  |disabled         |disabled      |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                           |boolean                      |TRUE                  |
#'  |iconEnd          |icon-end      |Specifies an icon to display at the end of the component.                                                                                          |IconName &#124; undefined    |TRUE                  |
#'  |iconFlipRtl      |icon-flip-rtl |Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).                                        |FlipContext &#124; undefined |TRUE                  |
#'  |iconStart        |icon-start    |Specifies an icon to display at the start of the component.                                                                                        |IconName &#124; undefined    |TRUE                  |
#'  |messageOverrides |NA            |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                         |Check API reference          |FALSE                 |
#'  |position         |position      |Specifies the position of `calcite-tab-nav` and `calcite-tab-title` components in relation to, and is inherited from the parent `calcite-tabs`.    |TabPosition                  |FALSE                 |
#'  |selected         |selected      |When `true`, the component and its respective `calcite-tab` contents are selected.  Only one tab can be selected within the `calcite-tabs` parent. |boolean                      |TRUE                  |
#'  |tab              |tab           |Specifies a unique name for the component.  When specified, use the same value on the `calcite-tab`.                                               |string                       |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event               |Description                             |
#'  |:-------------------|:---------------------------------------|
#'  |calciteTabsActivate |Fires when a `calcite-tab` is selected. |
#'  |calciteTabsClose    |Fires when a `calcite-tab` is closed.   |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description             |
#'  |:-----------------|:-----------------------|
#'  |Default (unnamed) |A slot for adding text. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param before_close Specifies a function to run before the component closes.
#' @param closable When `true`, displays a close button in the component.
#' @param closed When `true`, hides the component.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param icon_end Specifies an icon to display at the end of the component.
#' @param icon_flip_rtl Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).
#' @param icon_start Specifies an icon to display at the start of the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param position Specifies the position of `calcite-tab-nav` and `calcite-tab-title` components in relation to, and is inherited from the parent `calcite-tabs`.
#' @param selected When `true`, the component and its respective `calcite-tab` contents are selected. Only one tab can be selected within the `calcite-tabs` parent.
#' @param tab Specifies a unique name for the component. When specified, use the same value on the `calcite-tab`.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/tab-title/)
#' @examples
#' calcite_tab_title(
#'   disabled = TRUE
#' )
calcite_tab_title <- function(
  ...,
  id = NULL,
  before_close = NULL,
  closable = NULL,
  closed = NULL,
  disabled = NULL,
  icon_end = NULL,
  icon_flip_rtl = NULL,
  icon_start = NULL,
  message_overrides = NULL,
  position = NULL,
  selected = NULL,
  tab = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(closable, null.ok = TRUE)
  checkmate::assertFlag(closed, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(icon_end, null.ok = TRUE)
  checkmate::assertChoice(icon_flip_rtl, choices = c("both", "start", "end"), null.ok = TRUE)
  checkmate::assertString(icon_start, null.ok = TRUE)
  checkmate::assertChoice(position, choices = c("top", "bottom"), null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)
  checkmate::assertString(tab, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    before_close = before_close,
    closable = closable,
    closed = closed,
    disabled = disabled,
    `icon-end` = icon_end,
    `icon-flip-rtl` = icon_flip_rtl,
    `icon-start` = icon_start,
    message_overrides = message_overrides,
    position = position,
    selected = selected,
    tab = tab
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-tab-title-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-tab-title.js"
  )

  res <- htmltools::tag(
      "calcite-tab-title",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
