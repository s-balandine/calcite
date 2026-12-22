#' Create a InputTimePicker component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param clearable When `true`, displays a clear button when the component has a value.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param focus_trap_disabled When `true`, prevents focus trapping.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param hour_format Specifies the component's hour format. - `"user"` displays the user's locale format. - `"12"` displays a 12-hour format. - `"24"` displays a 24-hour format.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param max When the component resides in a form, specifies the maximum `value`.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param min When the component resides in a form, specifies the minimum `value`.
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param open When `true`, displays the `calcite-time-picker` component.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placeholder Specifies the component's placeholder text.
#' @param placement Determines the `calcite-time-picker`'s position relative to the input.
#' @param read_only When `true`, the component's `value` can be read, but controls are not accessible and the `value` cannot be modified.
#' @param required When `true` and the component resides in a form, the component must have a `value` in order for the form to submit.
#' @param scale Specifies the size of the component.
#' @param status Specifies the input field's status, which determines message and icons.
#' @param step Specifies the granularity the component's `value` must adhere to (in seconds).
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value The time value in ISO (24-hour) format.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute           |Description                                                                                                                                                                                                                                                                                                                                          |Values                                   |Reflects to Attribute |
#'  |:------------------|:-------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |clearable          |clearable           |When `true`, displays a clear button when the component has a value.                                                                                                                                                                                                                                                                                 |boolean                                  |TRUE                  |
#'  |disabled           |disabled            |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                                                                                                                                                                             |boolean                                  |TRUE                  |
#'  |focusTrapDisabled  |focus-trap-disabled |When `true`, prevents focus trapping.                                                                                                                                                                                                                                                                                                                |boolean                                  |TRUE                  |
#'  |form               |form                |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                                                                                                                                                                                                      |string &#124; undefined                  |TRUE                  |
#'  |hourFormat         |hour-format         |Specifies the component's hour format.  - `"user"` displays the user's locale format. - `"12"` displays a 12-hour format. - `"24"` displays a 24-hour format.                                                                                                                                                                                        |HourFormat                               |TRUE                  |
#'  |label              |label               |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |labelText          |label-text          |Specifies the component's label text.                                                                                                                                                                                                                                                                                                                |string &#124; undefined                  |FALSE                 |
#'  |max                |max                 |When the component resides in a form, specifies the maximum `value`.                                                                                                                                                                                                                                                                                 |string &#124; undefined                  |TRUE                  |
#'  |messageOverrides   |NA                  |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                           |Check API reference                      |FALSE                 |
#'  |min                |min                 |When the component resides in a form, specifies the minimum `value`.                                                                                                                                                                                                                                                                                 |string &#124; undefined                  |TRUE                  |
#'  |name               |name                |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                                                                                                                                                                                                                   |string &#124; undefined                  |FALSE                 |
#'  |numberingSystem    |numbering-system    |Specifies the Unicode numeral system used by the component for localization.                                                                                                                                                                                                                                                                         |NumberingSystem                          |TRUE                  |
#'  |open               |open                |When `true`, displays the `calcite-time-picker` component.                                                                                                                                                                                                                                                                                           |boolean                                  |TRUE                  |
#'  |overlayPositioning |overlay-positioning |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`. |OverlayPositioning                       |FALSE                 |
#'  |placeholder        |placeholder         |Specifies the component's placeholder text.                                                                                                                                                                                                                                                                                                          |string &#124; undefined                  |FALSE                 |
#'  |placement          |placement           |Determines the `calcite-time-picker`'s position relative to the input.                                                                                                                                                                                                                                                                               |LogicalPlacement                         |TRUE                  |
#'  |readOnly           |read-only           |When `true`, the component's `value` can be read, but controls are not accessible and the `value` cannot be modified.                                                                                                                                                                                                                                |boolean                                  |TRUE                  |
#'  |required           |required            |When `true` and the component resides in a form, the component must have a `value` in order for the form to submit.                                                                                                                                                                                                                                  |boolean                                  |TRUE                  |
#'  |scale              |scale               |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                 |Scale                                    |TRUE                  |
#'  |status             |status              |Specifies the input field's status, which determines message and icons.                                                                                                                                                                                                                                                                              |Status                                   |TRUE                  |
#'  |step               |step                |Specifies the granularity the component's `value` must adhere to (in seconds).                                                                                                                                                                                                                                                                       |number                                   |TRUE                  |
#'  |validationIcon     |validation-icon     |Specifies the validation icon to display under the component.                                                                                                                                                                                                                                                                                        |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |validationMessage  |validation-message  |Specifies the validation message to display under the component.                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |validity           |NA                  |The component's current validation state.                                                                                                                                                                                                                                                                                                            |ValidityState                            |FALSE                 |
#'  |value              |value               |The time value in ISO (24-hour) format.                                                                                                                                                                                                                                                                                                              |string                                   |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                             |Description                                                                                              |
#'  |:---------------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteInputTimePickerBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteInputTimePickerBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteInputTimePickerChange      |Fires when the component's `value` is modified by the user.                                              |
#'  |calciteInputTimePickerClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteInputTimePickerOpen        |Fires when the component is opened and animation is complete.                                            |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot          |Description                                                       |
#'  |:-------------|:-----------------------------------------------------------------|
#'  |label-content |A slot for rendering content next to the component's `labelText`. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/input-time-picker/)
#'
#' @examples
#' calcite_input_time_picker(
#'   disabled = TRUE,
#'   label = 'example',
#'   open = TRUE,
#'   scale = 'm',
#'   label_content = 'label-content content'
#' )
calcite_input_time_picker <- function(
  ...,
  id = NULL,
  clearable = NULL,
  disabled = NULL,
  focus_trap_disabled = NULL,
  form = NULL,
  hour_format = NULL,
  label = NULL,
  label_text = NULL,
  max = NULL,
  message_overrides = NULL,
  min = NULL,
  name = NULL,
  numbering_system = NULL,
  open = NULL,
  overlay_positioning = NULL,
  placeholder = NULL,
  placement = NULL,
  read_only = NULL,
  required = NULL,
  scale = NULL,
  status = NULL,
  step = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL,
  label_content = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(clearable, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertFlag(focus_trap_disabled, null.ok = TRUE)
checkmate::assertString(form, null.ok = TRUE)
checkmate::assertChoice(hour_format, choices = c("user", "12", "24"), null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertString(label_text, null.ok = TRUE)
checkmate::assertString(max, null.ok = TRUE)
checkmate::assertString(min, null.ok = TRUE)
checkmate::assertString(name, null.ok = TRUE)
checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertString(placeholder, null.ok = TRUE)
checkmate::assertChoice(placement, choices = c("top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end", "left", "right"), null.ok = TRUE)
checkmate::assertFlag(read_only, null.ok = TRUE)
checkmate::assertFlag(required, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
checkmate::assertNumber(step, null.ok = TRUE)
checkmate::assertString(validation_message, null.ok = TRUE)
checkmate::assertString(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    clearable = clearable,
    disabled = disabled,
    `focus-trap-disabled` = focus_trap_disabled,
    form = form,
    `hour-format` = hour_format,
    label = label,
    `label-text` = label_text,
    max = max,
    message_overrides = message_overrides,
    min = min,
    name = name,
    `numbering-system` = numbering_system,
    open = open,
    `overlay-positioning` = overlay_positioning,
    placeholder = placeholder,
    placement = placement,
    `read-only` = read_only,
    required = required,
    scale = scale,
    status = status,
    step = step,
    `validation-icon` = validation_icon,
    `validation-message` = validation_message,
    validity = validity,
    value = value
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
    name = "calcite-input-time-picker-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-input-time-picker.js"
  )

  res <- htmltools::tag(
      "calcite-input-time-picker",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
