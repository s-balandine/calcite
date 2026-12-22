#' Create a RadioButton component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name              |Attribute          |Description                                                                                                                                                      |Values                  |Reflects to Attribute |
#'  |:-----------------|:------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |checked           |checked            |When `true`, the component is checked.                                                                                                                           |boolean                 |TRUE                  |
#'  |disabled          |disabled           |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                         |boolean                 |TRUE                  |
#'  |form              |form               |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                  |string &#124; undefined |TRUE                  |
#'  |labelText         |label-text         |Specifies the component's label text.                                                                                                                            |string &#124; undefined |FALSE                 |
#'  |name              |name               |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                               |string &#124; undefined |TRUE                  |
#'  |required          |required           |When `true` and the component resides in a form, the component must have a value selected from the `calcite-radio-button-group` in order for the form to submit. |boolean                 |TRUE                  |
#'  |scale             |scale              |Specifies the size of the component inherited from the `calcite-radio-button-group`.                                                                             |Scale                   |TRUE                  |
#'  |status            |status             |Specifies the status of the input field, which determines message and icons.                                                                                     |Status                  |TRUE                  |
#'  |validationMessage |validation-message |The component's validation message.                                                                                                                              |string &#124; undefined |FALSE                 |
#'  |validity          |NA                 |The component's current validation state.                                                                                                                        |ValidityState           |FALSE                 |
#'  |value             |value              |The component's value.                                                                                                                                           |any                     |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
#'  |:------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
#'  |calciteRadioButtonChange |Fires only when the radio button is checked.  This behavior is identical to the native HTML input element. Since this event does not fire when the radio button is unchecked, it's not recommended to attach a listener for this event directly on the element, but instead either attach it to a node that contains all of the radio buttons in the group or use the `calciteRadioButtonGroupChange` event if using this with `calcite-radio-button-group`. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param checked When `true`, the component is checked.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param label_text Specifies the component's label text.
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param required When `true` and the component resides in a form, the component must have a value selected from the `calcite-radio-button-group` in order for the form to submit.
#' @param scale Specifies the size of the component inherited from the `calcite-radio-button-group`.
#' @param status Specifies the status of the input field, which determines message and icons.
#' @param validation_message The component's validation message.
#' @param validity The component's current validation state.
#' @param value The component's value.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/radio-button/)
#' @examples
#' calcite_radio_button(
#'   disabled = TRUE,
#'   scale = 'm'
#' )
calcite_radio_button <- function(
  ...,
  id = NULL,
  checked = NULL,
  disabled = NULL,
  form = NULL,
  label_text = NULL,
  name = NULL,
  required = NULL,
  scale = NULL,
  status = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(checked, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(form, null.ok = TRUE)
  checkmate::assertString(label_text, null.ok = TRUE)
  checkmate::assertString(name, null.ok = TRUE)
  checkmate::assertFlag(required, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
  checkmate::assertString(validation_message, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    checked = checked,
    disabled = disabled,
    form = form,
    `label-text` = label_text,
    name = name,
    required = required,
    scale = scale,
    status = status,
    `validation-message` = validation_message,
    validity = validity,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-radio-button-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-radio-button.js"
  )

  res <- htmltools::tag(
      "calcite-radio-button",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
