#' Create a Chip component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute       |Description                                                                                                                 |Values                    |Reflects to Attribute |
#'  |:----------------|:---------------|:---------------------------------------------------------------------------------------------------------------------------|:-------------------------|:---------------------|
#'  |appearance       |appearance      |Specifies the appearance style of the component.                                                                            |Check API reference       |TRUE                  |
#'  |closable         |closable        |When `true`, displays a close button in the component.                                                                      |boolean                   |TRUE                  |
#'  |closed           |closed          |When `true`, hides the component.                                                                                           |boolean                   |TRUE                  |
#'  |closeOnDelete    |close-on-delete |When `true`, the component closes when the Delete or Backspace key is pressed while focused.                                |boolean                   |TRUE                  |
#'  |disabled         |disabled        |When `true`, interaction is prevented and the component is displayed with lower opacity.                                    |boolean                   |TRUE                  |
#'  |icon             |icon            |Specifies an icon to display.                                                                                               |IconName &#124; undefined |TRUE                  |
#'  |iconFlipRtl      |icon-flip-rtl   |When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).                                |boolean                   |TRUE                  |
#'  |kind             |kind            |Specifies the kind of the component, which will apply to border and background if applicable.                               |Check API reference       |TRUE                  |
#'  |label            |label           |Specifies an accessible label for the component.                                                                            |string                    |FALSE                 |
#'  |messageOverrides |NA              |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._  |Check API reference       |FALSE                 |
#'  |scale            |scale           |Specifies the size of the component.  When contained in a parent `calcite-chip-group`, inherits the parent's `scale` value. |Scale                     |TRUE                  |
#'  |selected         |selected        |When `true`, the component is selected.                                                                                     |boolean                   |TRUE                  |
#'  |value            |value           |The component's value.                                                                                                      |any                       |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event             |Description                                             |
#'  |:-----------------|:-------------------------------------------------------|
#'  |calciteChipClose  |Fires when the component's close button is selected.    |
#'  |calciteChipSelect |Fires when the selected state of the component changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                 |
#'  |:-----------------|:---------------------------|
#'  |Default (unnamed) |A slot for adding text.     |
#'  |image             |A slot for adding an image. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param appearance Specifies the appearance style of the component.
#' @param closable When `true`, displays a close button in the component.
#' @param closed When `true`, hides the component.
#' @param close_on_delete When `true`, the component closes when the Delete or Backspace key is pressed while focused.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param icon Specifies an icon to display.
#' @param icon_flip_rtl When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).
#' @param kind Specifies the kind of the component, which will apply to border and background if applicable.
#' @param label Specifies an accessible label for the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param scale Specifies the size of the component. When contained in a parent `calcite-chip-group`, inherits the parent's `scale` value.
#' @param selected When `true`, the component is selected.
#' @param value The component's value.
#' @param image A slot for adding an image.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/chip/)
#' @examples
#' calcite_chip(
#'   disabled = TRUE,
#'   icon = 'example',
#'   label = 'example',
#'   scale = 'm',
#'   image = 'image content'
#' )
calcite_chip <- function(
  ...,
  id = NULL,
  appearance = NULL,
  closable = NULL,
  closed = NULL,
  close_on_delete = NULL,
  disabled = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  kind = NULL,
  label = NULL,
  message_overrides = NULL,
  scale = NULL,
  selected = NULL,
  value = NULL,
  image = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(closable, null.ok = TRUE)
  checkmate::assertFlag(closed, null.ok = TRUE)
  checkmate::assertFlag(close_on_delete, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(icon, null.ok = TRUE)
  checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    appearance = appearance,
    closable = closable,
    closed = closed,
    `close-on-delete` = close_on_delete,
    disabled = disabled,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    kind = kind,
    label = label,
    message_overrides = message_overrides,
    scale = scale,
    selected = selected,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(image, "image")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-chip-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-chip.js"
  )

  res <- htmltools::tag(
      "calcite-chip",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
