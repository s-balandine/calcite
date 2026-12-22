#' Create a BlockSection component
#'
#' in v5.2.0, removal target v7.0.0 - Use the `calcite-block` component instead.
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute      |Description                                                                                                                                        |Values                       |Reflects to Attribute |
#'  |:----------------|:--------------|:--------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------|:---------------------|
#'  |expanded         |expanded       |When `true`, expands the component and its contents.                                                                                               |boolean                      |TRUE                  |
#'  |iconEnd          |icon-end       |Specifies an icon to display at the end of the component.                                                                                          |IconName &#124; undefined    |TRUE                  |
#'  |iconFlipRtl      |icon-flip-rtl  |Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).                                        |FlipContext &#124; undefined |TRUE                  |
#'  |iconStart        |icon-start     |Specifies an icon to display at the start of the component.                                                                                        |IconName &#124; undefined    |TRUE                  |
#'  |messageOverrides |NA             |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                         |Check API reference          |FALSE                 |
#'  |open             |open           |When `true`, expands the component and its contents.                                                                                               |boolean                      |TRUE                  |
#'  |scale            |scale          |Specifies the size of the component.                                                                                                               |Scale                        |TRUE                  |
#'  |status           |status         |Displays a status-related indicator icon.                                                                                                          |Status &#124; undefined      |TRUE                  |
#'  |text             |text           |The component header text.                                                                                                                         |string &#124; undefined      |FALSE                 |
#'  |toggleDisplay    |toggle-display |Specifies how the component's toggle is displayed.  - `"button"` sets the toggle to a selectable header. - `"switch"` sets the toggle to a switch. |BlockSectionToggleDisplay    |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                       |Description                                           |
#'  |:---------------------------|:-----------------------------------------------------|
#'  |calciteBlockSectionCollapse |Fires when the component's content area is collapsed. |
#'  |calciteBlockSectionExpand   |Fires when the component's content area is expanded.  |
#'  |calciteBlockSectionToggle   |Fires when the header has been clicked.               |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                       |
#'  |:-----------------|:---------------------------------|
#'  |Default (unnamed) |A slot for adding custom content. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param expanded When `true`, expands the component and its contents.
#' @param icon_end Specifies an icon to display at the end of the component.
#' @param icon_flip_rtl Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).
#' @param icon_start Specifies an icon to display at the start of the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param open When `true`, expands the component and its contents.
#' @param scale Specifies the size of the component.
#' @param status Displays a status-related indicator icon.
#' @param text The component header text.
#' @param toggle_display Specifies how the component's toggle is displayed. - `"button"` sets the toggle to a selectable header. - `"switch"` sets the toggle to a switch.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/block-section/)
#' @examples
#' calcite_block_section(
#'   open = TRUE,
#'   scale = 'm'
#' )
calcite_block_section <- function(
  ...,
  id = NULL,
  expanded = NULL,
  icon_end = NULL,
  icon_flip_rtl = NULL,
  icon_start = NULL,
  message_overrides = NULL,
  open = NULL,
  scale = NULL,
  status = NULL,
  text = NULL,
  toggle_display = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(expanded, null.ok = TRUE)
  checkmate::assertString(icon_end, null.ok = TRUE)
  checkmate::assertChoice(icon_flip_rtl, choices = c("both", "start", "end"), null.ok = TRUE)
  checkmate::assertString(icon_start, null.ok = TRUE)
  checkmate::assertFlag(open, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
  checkmate::assertString(text, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    expanded = expanded,
    `icon-end` = icon_end,
    `icon-flip-rtl` = icon_flip_rtl,
    `icon-start` = icon_start,
    message_overrides = message_overrides,
    open = open,
    scale = scale,
    status = status,
    text = text,
    `toggle-display` = toggle_display
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-block-section-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-block-section.js"
  )

  res <- htmltools::tag(
      "calcite-block-section",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
