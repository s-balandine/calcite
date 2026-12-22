#' Create a InputDatePicker component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param calendars When `range` is `true`, specifies the number of calendars displayed.
#' @param clearable When `true`, displays a clear button when the component has a value.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param flip_placements Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.
#' @param focus_trap_disabled When `true`, prevents focus trapping.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param heading_level Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param layout Defines the component's layout.
#' @param max When the component resides in a form, specifies the latest allowed date ("yyyy-mm-dd").
#' @param max_as_date Specifies the latest allowed date as a full date object.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param min When the component resides in a form, specifies the earliest allowed date ("yyyy-mm-dd").
#' @param min_as_date Specifies the earliest allowed date as a full date object.
#' @param month_style Specifies the component's month style.
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization. This property cannot be dynamically changed.
#' @param open When `true`, displays the `calcite-date-picker` component.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placeholder Specifies placeholder text for the component.
#' @param placement Determines the `calcite-date-picker`'s placement relative to the input.
#' @param proximity_selection_disabled When `true`, disables the default behavior on the third click of narrowing or extending the range. Instead starts a new range.
#' @param range When `true`, activates a range for the component.
#' @param read_only When `true`, the component's `value` can be read, but controls are not accessible and the `value` cannot be modified.
#' @param required When `true` and the component resides in a form, the component must have a `value` in order for the form to submit.
#' @param scale Specifies the size of the component.
#' @param status Specifies the input field's status, which determines message and icons.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value Selected date as a string in ISO format (`"yyyy-mm-dd"`).
#' @param value_as_date The component's `value` as a full date object.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                       |Attribute                    |Description                                                                                                                                                                                                                                                                                                                                          |Values                                   |Reflects to Attribute |
#'  |:--------------------------|:----------------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |calendars                  |calendars                    |When `range` is `true`, specifies the number of calendars displayed.                                                                                                                                                                                                                                                                                 |1 &#124; 2                               |TRUE                  |
#'  |clearable                  |clearable                    |When `true`, displays a clear button when the component has a value.                                                                                                                                                                                                                                                                                 |boolean                                  |TRUE                  |
#'  |disabled                   |disabled                     |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                                                                                                                                                                             |boolean                                  |TRUE                  |
#'  |flipPlacements             |NA                           |Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.                                                                                                                                                                                                       |Check API reference                      |FALSE                 |
#'  |focusTrapDisabled          |focus-trap-disabled          |When `true`, prevents focus trapping.                                                                                                                                                                                                                                                                                                                |boolean                                  |TRUE                  |
#'  |form                       |form                         |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                                                                                                                                                                                                      |string &#124; undefined                  |TRUE                  |
#'  |headingLevel               |heading-level                |Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.                                                                                                                                                                                                                     |HeadingLevel &#124; undefined            |TRUE                  |
#'  |label                      |label                        |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |labelText                  |label-text                   |Specifies the component's label text.                                                                                                                                                                                                                                                                                                                |string &#124; undefined                  |FALSE                 |
#'  |layout                     |layout                       |Defines the component's layout.                                                                                                                                                                                                                                                                                                                      |"horizontal" &#124; "vertical"           |TRUE                  |
#'  |max                        |max                          |When the component resides in a form, specifies the latest allowed date ("yyyy-mm-dd").                                                                                                                                                                                                                                                              |string &#124; undefined                  |TRUE                  |
#'  |maxAsDate                  |NA                           |Specifies the latest allowed date as a full date object.                                                                                                                                                                                                                                                                                             |Date &#124; undefined                    |FALSE                 |
#'  |messageOverrides           |NA                           |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                           |Check API reference                      |FALSE                 |
#'  |min                        |min                          |When the component resides in a form, specifies the earliest allowed date ("yyyy-mm-dd").                                                                                                                                                                                                                                                            |string &#124; undefined                  |TRUE                  |
#'  |minAsDate                  |NA                           |Specifies the earliest allowed date as a full date object.                                                                                                                                                                                                                                                                                           |Date &#124; undefined                    |FALSE                 |
#'  |monthStyle                 |month-style                  |Specifies the component's month style.                                                                                                                                                                                                                                                                                                               |"abbreviated" &#124; "wide"              |FALSE                 |
#'  |name                       |name                         |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                                                                                                                                                                                                                   |string &#124; undefined                  |TRUE                  |
#'  |numberingSystem            |numbering-system             |Specifies the Unicode numeral system used by the component for localization. This property cannot be dynamically changed.                                                                                                                                                                                                                            |NumberingSystem &#124; undefined         |TRUE                  |
#'  |open                       |open                         |When `true`, displays the `calcite-date-picker` component.                                                                                                                                                                                                                                                                                           |boolean                                  |TRUE                  |
#'  |overlayPositioning         |overlay-positioning          |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`. |OverlayPositioning                       |TRUE                  |
#'  |placeholder                |placeholder                  |Specifies placeholder text for the component.                                                                                                                                                                                                                                                                                                        |string &#124; undefined                  |FALSE                 |
#'  |placement                  |placement                    |Determines the `calcite-date-picker`'s placement relative to the input.                                                                                                                                                                                                                                                                              |MenuPlacement                            |TRUE                  |
#'  |proximitySelectionDisabled |proximity-selection-disabled |When `true`, disables the default behavior on the third click of narrowing or extending the range. Instead starts a new range.                                                                                                                                                                                                                       |boolean                                  |FALSE                 |
#'  |range                      |range                        |When `true`, activates a range for the component.                                                                                                                                                                                                                                                                                                    |boolean                                  |TRUE                  |
#'  |readOnly                   |read-only                    |When `true`, the component's `value` can be read, but controls are not accessible and the `value` cannot be modified.                                                                                                                                                                                                                                |boolean                                  |TRUE                  |
#'  |required                   |required                     |When `true` and the component resides in a form, the component must have a `value` in order for the form to submit.                                                                                                                                                                                                                                  |boolean                                  |TRUE                  |
#'  |scale                      |scale                        |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                 |"s" &#124; "m" &#124; "l"                |TRUE                  |
#'  |status                     |status                       |Specifies the input field's status, which determines message and icons.                                                                                                                                                                                                                                                                              |Status                                   |TRUE                  |
#'  |topLayerDisabled           |top-layer-disabled           |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                     |boolean                                  |TRUE                  |
#'  |validationIcon             |validation-icon              |Specifies the validation icon to display under the component.                                                                                                                                                                                                                                                                                        |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |validationMessage          |validation-message           |Specifies the validation message to display under the component.                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |validity                   |NA                           |The component's current validation state.                                                                                                                                                                                                                                                                                                            |ValidityState                            |FALSE                 |
#'  |value                      |value                        |Selected date as a string in ISO format (`"yyyy-mm-dd"`).                                                                                                                                                                                                                                                                                            |Check API reference                      |FALSE                 |
#'  |valueAsDate                |NA                           |The component's `value` as a full date object.                                                                                                                                                                                                                                                                                                       |Check API reference                      |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                             |Description                                                                                              |
#'  |:---------------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteInputDatePickerBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteInputDatePickerBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteInputDatePickerChange      |Fires when the component's `value` changes.                                                              |
#'  |calciteInputDatePickerClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteInputDatePickerOpen        |Fires when the component is opened and animation is complete.                                            |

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
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/input-date-picker/)
#'
#' @examples
#' calcite_input_date_picker(
#'   disabled = TRUE,
#'   label = 'example',
#'   open = TRUE,
#'   scale = 's',
#'   label_content = 'label-content content'
#' )
calcite_input_date_picker <- function(
  ...,
  id = NULL,
  calendars = NULL,
  clearable = NULL,
  disabled = NULL,
  flip_placements = NULL,
  focus_trap_disabled = NULL,
  form = NULL,
  heading_level = NULL,
  label = NULL,
  label_text = NULL,
  layout = NULL,
  max = NULL,
  max_as_date = NULL,
  message_overrides = NULL,
  min = NULL,
  min_as_date = NULL,
  month_style = NULL,
  name = NULL,
  numbering_system = NULL,
  open = NULL,
  overlay_positioning = NULL,
  placeholder = NULL,
  placement = NULL,
  proximity_selection_disabled = NULL,
  range = NULL,
  read_only = NULL,
  required = NULL,
  scale = NULL,
  status = NULL,
  top_layer_disabled = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL,
  value_as_date = NULL,
  label_content = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(clearable, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertFlag(focus_trap_disabled, null.ok = TRUE)
checkmate::assertString(form, null.ok = TRUE)
checkmate::assertChoice(heading_level, choices = c("1", "2", "3", "4", "5", "6"), null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertString(label_text, null.ok = TRUE)
checkmate::assertChoice(layout, choices = c("horizontal", "vertical"), null.ok = TRUE)
checkmate::assertString(max, null.ok = TRUE)
checkmate::assertString(min, null.ok = TRUE)
checkmate::assertChoice(month_style, choices = c("abbreviated", "wide"), null.ok = TRUE)
checkmate::assertString(name, null.ok = TRUE)
checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertString(placeholder, null.ok = TRUE)
checkmate::assertChoice(placement, choices = c("top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end", "left", "left-start", "left-end", "right", "right-start", "right-end"), null.ok = TRUE)
checkmate::assertFlag(proximity_selection_disabled, null.ok = TRUE)
checkmate::assertFlag(range, null.ok = TRUE)
checkmate::assertFlag(read_only, null.ok = TRUE)
checkmate::assertFlag(required, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)
checkmate::assertString(validation_message, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    calendars = calendars,
    clearable = clearable,
    disabled = disabled,
    flip_placements = flip_placements,
    `focus-trap-disabled` = focus_trap_disabled,
    form = form,
    `heading-level` = heading_level,
    label = label,
    `label-text` = label_text,
    layout = layout,
    max = max,
    max_as_date = max_as_date,
    message_overrides = message_overrides,
    min = min,
    min_as_date = min_as_date,
    `month-style` = month_style,
    name = name,
    `numbering-system` = numbering_system,
    open = open,
    `overlay-positioning` = overlay_positioning,
    placeholder = placeholder,
    placement = placement,
    `proximity-selection-disabled` = proximity_selection_disabled,
    range = range,
    `read-only` = read_only,
    required = required,
    scale = scale,
    status = status,
    `top-layer-disabled` = top_layer_disabled,
    `validation-icon` = validation_icon,
    `validation-message` = validation_message,
    validity = validity,
    value = value,
    value_as_date = value_as_date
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
    name = "calcite-input-date-picker-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-input-date-picker.js"
  )

  res <- htmltools::tag(
      "calcite-input-date-picker",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
