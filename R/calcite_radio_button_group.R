#' Create a RadioButtonGroup component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name              |Attribute          |Description                                                                                                                |Values                                   |Reflects to Attribute |
#'  |:-----------------|:------------------|:--------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |disabled          |disabled           |When `true`, interaction is prevented and the component is displayed with lower opacity.                                   |boolean                                  |TRUE                  |
#'  |labelText         |label-text         |Specifies the component's label text.                                                                                      |string &#124; undefined                  |FALSE                 |
#'  |layout            |layout             |Specifies the layout of the component.                                                                                     |Check API reference                      |TRUE                  |
#'  |messageOverrides  |NA                 |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference                      |FALSE                 |
#'  |name              |name               |Specifies the name of the component.  Required to pass the component's `value` on form submission.                         |string                                   |TRUE                  |
#'  |required          |required           |When `true` and the component resides in a form, the component must have a value in order for the form to submit.          |boolean                                  |TRUE                  |
#'  |scale             |scale              |Specifies the size of the component.                                                                                       |Scale                                    |TRUE                  |
#'  |selectedItem      |NA                 |Specifies the component's selected item.                                                                                   |RadioButton &#124; null                  |FALSE                 |
#'  |status            |status             |Specifies the status of the validation message.                                                                            |Status                                   |TRUE                  |
#'  |validationIcon    |validation-icon    |Specifies the validation icon to display under the component.                                                              |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |validationMessage |validation-message |Specifies the validation message to display under the component.                                                           |string &#124; undefined                  |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                         |Description                           |
#'  |:-----------------------------|:-------------------------------------|
#'  |calciteRadioButtonGroupChange |Fires when the component has changed. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                       |
#'  |:-----------------|:-----------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-radio-button`s.                        |
#'  |label-content     |A slot for rendering content next to the component's `labelText`. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param label_text Specifies the component's label text.
#' @param layout Specifies the layout of the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param required When `true` and the component resides in a form, the component must have a value in order for the form to submit.
#' @param scale Specifies the size of the component.
#' @param selected_item Specifies the component's selected item.
#' @param status Specifies the status of the validation message.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/radio-button-group/)
#' @examples
#' calcite_radio_button_group(
#'   disabled = TRUE,
#'   scale = 'm',
#'   label_content = 'label-content content'
#' )
calcite_radio_button_group <- function(
  ...,
  id = NULL,
  disabled = NULL,
  label_text = NULL,
  layout = NULL,
  message_overrides = NULL,
  name = NULL,
  required = NULL,
  scale = NULL,
  selected_item = NULL,
  status = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  label_content = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(label_text, null.ok = TRUE)
  checkmate::assertString(name, null.ok = TRUE)
  checkmate::assertFlag(required, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
  checkmate::assertString(validation_message, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    disabled = disabled,
    `label-text` = label_text,
    layout = layout,
    message_overrides = message_overrides,
    name = name,
    required = required,
    scale = scale,
    selected_item = selected_item,
    status = status,
    `validation-icon` = validation_icon,
    `validation-message` = validation_message
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(label_content, "label-content")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-radio-button-group-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-radio-button-group.js"
  )

  res <- htmltools::tag(
      "calcite-radio-button-group",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
