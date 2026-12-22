#' Create a Input component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                       |Attribute          |Description                                                                                                                                                                                                      |Values                                                                                                                                                                                                                         |Reflects to Attribute |
#'  |:--------------------------|:------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:---------------------|
#'  |accept                     |accept             |When `type` is `"file"`, specifies a comma separated list of unique file type specifiers for limiting accepted file types. Read the native attribute's documentation on MDN for more info.                       |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |alignment                  |alignment          |Specifies the text alignment of the component's `value`.                                                                                                                                                         |Check API reference                                                                                                                                                                                                            |TRUE                  |
#'  |autocomplete               |autocomplete       |Specifies the type of content to autocomplete, for use in forms. Read the native attribute's documentation on MDN for more info.                                                                                 |AutoFill &#124; undefined                                                                                                                                                                                                      |FALSE                 |
#'  |clearable                  |clearable          |When `true` and the component has a `value`, a clear button is displayed. The clear button shows by default for `"search"`, `"time"`, and `"date"` types.                                                        |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |disabled                   |disabled           |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                                         |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |files                      |NA                 |When `type` is `"file"`, specifies the component's selected files.                                                                                                                                               |FileList &#124; undefined                                                                                                                                                                                                      |FALSE                 |
#'  |form                       |form               |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                                                                  |string &#124; undefined                                                                                                                                                                                                        |TRUE                  |
#'  |groupSeparator             |group-separator    |When `true`, number values are displayed with a group separator corresponding to the language and country format.                                                                                                |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |icon                       |icon               |When `true`, displays a default recommended icon. Alternatively, pass a Calcite UI Icon name to display a specific icon.                                                                                         |IconName &#124; boolean &#124; undefined                                                                                                                                                                                       |TRUE                  |
#'  |iconFlipRtl                |icon-flip-rtl      |When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`.                                                                                                                  |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |inlineEdit                 |inline-edit        |Enables inline editing. When not editing, the component displays without a border. When `true`, edits must be saved or cancelled via controls. When `"controls-disabled"` is specified, edits are saved on blur. |boolean &#124; "controls-disabled"                                                                                                                                                                                             |TRUE                  |
#'  |inlineEditing              |inline-editing     |When `true` and `inlineEdit` is defined, the component is editable.                                                                                                                                              |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |inlineEditingBeforeConfirm |NA                 |When `inlineEdit` is `true`, specifies a callback to be run when changes are saved.                                                                                                                              |Check API reference                                                                                                                                                                                                            |FALSE                 |
#'  |label                      |label              |Specifies an accessible label for the component.                                                                                                                                                                 |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |labelText                  |label-text         |Specifies the component's label text.                                                                                                                                                                            |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |loading                    |loading            |When `true`, a busy indicator is displayed.                                                                                                                                                                      |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |max                        |max                |When the component resides in a form, specifies the maximum value for `type="number"`.                                                                                                                           |number &#124; undefined                                                                                                                                                                                                        |TRUE                  |
#'  |maxLength                  |max-length         |When the component resides in a form, specifies the maximum length of text for the component's `value`.                                                                                                          |number &#124; undefined                                                                                                                                                                                                        |TRUE                  |
#'  |messageOverrides           |NA                 |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                       |Check API reference                                                                                                                                                                                                            |FALSE                 |
#'  |min                        |min                |When the component resides in a form, specifies the minimum value for `type="number"`.                                                                                                                           |number &#124; undefined                                                                                                                                                                                                        |TRUE                  |
#'  |minLength                  |min-length         |When the component resides in a form, specifies the minimum length of text for the component's `value`.                                                                                                          |number &#124; undefined                                                                                                                                                                                                        |TRUE                  |
#'  |multiple                   |multiple           |When `true` and `type` is `"email"` or `"file"`, the component can accept more than one value. Read the native attribute's documentation on MDN for more info.                                                   |boolean                                                                                                                                                                                                                        |FALSE                 |
#'  |name                       |name               |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                                                                               |string &#124; undefined                                                                                                                                                                                                        |TRUE                  |
#'  |numberButtonType           |number-button-type |When `type="number"`, specifies the placement of the buttons.                                                                                                                                                    |InputPlacement                                                                                                                                                                                                                 |TRUE                  |
#'  |numberingSystem            |numbering-system   |Specifies the Unicode numeral system used by the component for localization.                                                                                                                                     |NumberingSystem &#124; undefined                                                                                                                                                                                               |TRUE                  |
#'  |pattern                    |pattern            |When the component resides in a form, specifies a regular expression (regex) pattern the component's `value` must match for validation. Read the native attribute's documentation on MDN for more info.          |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |placeholder                |placeholder        |Specifies the component's placeholder text.                                                                                                                                                                      |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |prefixText                 |prefix-text        |Specifies text to display at the start of the component.                                                                                                                                                         |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |readOnly                   |read-only          |When `true`, the component's `value` can be read, but cannot be modified.                                                                                                                                        |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |required                   |required           |When `true` and the component resides in a form, the component must have a `value` in order for the form to submit.                                                                                              |boolean                                                                                                                                                                                                                        |TRUE                  |
#'  |scale                      |scale              |Specifies the size of the component.                                                                                                                                                                             |Scale                                                                                                                                                                                                                          |TRUE                  |
#'  |status                     |status             |Specifies the input field's status, which determines message and icons.                                                                                                                                          |Status                                                                                                                                                                                                                         |TRUE                  |
#'  |step                       |step               |Specifies the granularity the component's `value` must adhere to.                                                                                                                                                |number &#124; "any" &#124; undefined                                                                                                                                                                                           |TRUE                  |
#'  |suffixText                 |suffix-text        |Specifies text to display at the end of the component.                                                                                                                                                           |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |type                       |type               |Specifies the component type.  Note that the following `type`s add type-specific icons by default: `"date"`, `"email"`, `"password"`, `"search"`, `"tel"`, `"time"`.                                             |"color" &#124; "date" &#124; "datetime-local" &#124; "email" &#124; "file" &#124; "image" &#124; "month" &#124; "number" &#124; "password" &#124; "search" &#124; "tel" &#124; "text" &#124; "time" &#124; "url" &#124; "week" |TRUE                  |
#'  |validationIcon             |validation-icon    |Specifies the validation icon to display under the component.                                                                                                                                                    |IconName &#124; boolean &#124; undefined                                                                                                                                                                                       |TRUE                  |
#'  |validationMessage          |validation-message |Specifies the validation message to display under the component.                                                                                                                                                 |string &#124; undefined                                                                                                                                                                                                        |FALSE                 |
#'  |validity                   |NA                 |The component's current validation state.                                                                                                                                                                        |ValidityState                                                                                                                                                                                                                  |FALSE                 |
#'  |value                      |value              |The component's value.                                                                                                                                                                                           |string                                                                                                                                                                                                                         |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                            |Description                                                                      |
#'  |:--------------------------------|:--------------------------------------------------------------------------------|
#'  |calciteInputChange               |Fires each time a new `value` is committed.                                      |
#'  |calciteInputInlineEditingCancel  |When `inlineEdit` is defined, fires when editing is cancelled.                   |
#'  |calciteInputInlineEditingChange  |When `inlineEdit` is defined, fires when `inlineEditing` is enabled or disabled. |
#'  |calciteInputInlineEditingConfirm |When `inlineEdit` is `true`, fires after editing is confirmed.                   |
#'  |calciteInputInput                |When `inlineEdit` is `false`, fires each time a new `value` is typed.            |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot          |Description                                                                                       |
#'  |:-------------|:-------------------------------------------------------------------------------------------------|
#'  |action        |A slot for positioning a `calcite-action` or other interactive content adjacent to the component. |
#'  |label-content |A slot for rendering content next to the component's `labelText`.                                 |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param accept When `type` is `"file"`, specifies a comma separated list of unique file type specifiers for limiting accepted file types. Read the native attribute's documentation on MDN for more info.
#' @param alignment Specifies the text alignment of the component's `value`.
#' @param autocomplete Specifies the type of content to autocomplete, for use in forms. Read the native attribute's documentation on MDN for more info.
#' @param clearable When `true` and the component has a `value`, a clear button is displayed. The clear button shows by default for `"search"`, `"time"`, and `"date"` types.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param files When `type` is `"file"`, specifies the component's selected files.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param group_separator When `true`, number values are displayed with a group separator corresponding to the language and country format.
#' @param icon When `true`, displays a default recommended icon. Alternatively, pass a Calcite UI Icon name to display a specific icon.
#' @param icon_flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`.
#' @param inline_edit Enables inline editing. When not editing, the component displays without a border. When `true`, edits must be saved or cancelled via controls. When `"controls-disabled"` is specified, edits are sav...
#' @param inline_editing When `true` and `inlineEdit` is defined, the component is editable.
#' @param inline_editing_before_confirm When `inlineEdit` is `true`, specifies a callback to be run when changes are saved.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param loading When `true`, a busy indicator is displayed.
#' @param max When the component resides in a form, specifies the maximum value for `type="number"`.
#' @param max_length When the component resides in a form, specifies the maximum length of text for the component's `value`.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param min When the component resides in a form, specifies the minimum value for `type="number"`.
#' @param min_length When the component resides in a form, specifies the minimum length of text for the component's `value`.
#' @param multiple When `true` and `type` is `"email"` or `"file"`, the component can accept more than one value. Read the native attribute's documentation on MDN for more info.
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param number_button_type When `type="number"`, specifies the placement of the buttons.
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param pattern When the component resides in a form, specifies a regular expression (regex) pattern the component's `value` must match for validation. Read the native attribute's documentation on MDN for more info.
#' @param placeholder Specifies the component's placeholder text.
#' @param prefix_text Specifies text to display at the start of the component.
#' @param read_only When `true`, the component's `value` can be read, but cannot be modified.
#' @param required When `true` and the component resides in a form, the component must have a `value` in order for the form to submit.
#' @param scale Specifies the size of the component.
#' @param status Specifies the input field's status, which determines message and icons.
#' @param step Specifies the granularity the component's `value` must adhere to.
#' @param suffix_text Specifies text to display at the end of the component.
#' @param type Specifies the component type. Note that the following `type`s add type-specific icons by default: `"date"`, `"email"`, `"password"`, `"search"`, `"tel"`, `"time"`.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value The component's value.
#' @param action A slot for positioning a `calcite-action` or other interactive content adjacent to the component.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/input/)
#' @examples
#' calcite_input(
#'   disabled = TRUE,
#'   icon = TRUE,
#'   label = 'example',
#'   scale = 'm',
#'   action = 'action content',
#'   label_content = 'label-content content'
#' )
calcite_input <- function(
  ...,
  id = NULL,
  accept = NULL,
  alignment = NULL,
  autocomplete = NULL,
  clearable = NULL,
  disabled = NULL,
  files = NULL,
  form = NULL,
  group_separator = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  inline_edit = NULL,
  inline_editing = NULL,
  inline_editing_before_confirm = NULL,
  label = NULL,
  label_text = NULL,
  loading = NULL,
  max = NULL,
  max_length = NULL,
  message_overrides = NULL,
  min = NULL,
  min_length = NULL,
  multiple = NULL,
  name = NULL,
  number_button_type = NULL,
  numbering_system = NULL,
  pattern = NULL,
  placeholder = NULL,
  prefix_text = NULL,
  read_only = NULL,
  required = NULL,
  scale = NULL,
  status = NULL,
  step = NULL,
  suffix_text = NULL,
  type = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL,
  action = NULL,
  label_content = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertString(accept, null.ok = TRUE)
  checkmate::assertFlag(clearable, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(form, null.ok = TRUE)
  checkmate::assertFlag(group_separator, null.ok = TRUE)
  checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
  checkmate::assertFlag(inline_editing, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertString(label_text, null.ok = TRUE)
  checkmate::assertFlag(loading, null.ok = TRUE)
  checkmate::assertNumber(max, null.ok = TRUE)
  checkmate::assertNumber(max_length, null.ok = TRUE)
  checkmate::assertNumber(min, null.ok = TRUE)
  checkmate::assertNumber(min_length, null.ok = TRUE)
  checkmate::assertFlag(multiple, null.ok = TRUE)
  checkmate::assertString(name, null.ok = TRUE)
  checkmate::assertChoice(number_button_type, choices = c("start", "end"), null.ok = TRUE)
  checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
  checkmate::assertString(pattern, null.ok = TRUE)
  checkmate::assertString(placeholder, null.ok = TRUE)
  checkmate::assertString(prefix_text, null.ok = TRUE)
  checkmate::assertFlag(read_only, null.ok = TRUE)
  checkmate::assertFlag(required, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
  checkmate::assertString(suffix_text, null.ok = TRUE)
  checkmate::assertChoice(type, choices = c("color", "date", "datetime-local", "email", "file", "image", "month", "number", "password", "search", "tel", "text", "time", "url", "week"), null.ok = TRUE)
  checkmate::assertString(validation_message, null.ok = TRUE)
  checkmate::assertString(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    accept = accept,
    alignment = alignment,
    autocomplete = autocomplete,
    clearable = clearable,
    disabled = disabled,
    files = files,
    form = form,
    `group-separator` = group_separator,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    `inline-edit` = inline_edit,
    `inline-editing` = inline_editing,
    inline_editing_before_confirm = inline_editing_before_confirm,
    label = label,
    `label-text` = label_text,
    loading = loading,
    max = max,
    `max-length` = max_length,
    message_overrides = message_overrides,
    min = min,
    `min-length` = min_length,
    multiple = multiple,
    name = name,
    `number-button-type` = number_button_type,
    `numbering-system` = numbering_system,
    pattern = pattern,
    placeholder = placeholder,
    `prefix-text` = prefix_text,
    `read-only` = read_only,
    required = required,
    scale = scale,
    status = status,
    step = step,
    `suffix-text` = suffix_text,
    type = type,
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
    add_slot(action, "action"),
    add_slot(label_content, "label-content")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-input-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-input.js"
  )

  res <- htmltools::tag(
      "calcite-input",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
