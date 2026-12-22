#' Create a TextArea component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name              |Attribute          |Description                                                                                                                                     |Values                                                     |Reflects to Attribute |
#'  |:-----------------|:------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------------------------|:---------------------|
#'  |columns           |columns            |Specifies the component's number of columns.                                                                                                    |number &#124; undefined                                    |TRUE                  |
#'  |disabled          |disabled           |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                        |boolean                                                    |TRUE                  |
#'  |form              |form               |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists. |string &#124; undefined                                    |TRUE                  |
#'  |groupSeparator    |group-separator    |When `true`, number values are displayed with a group separator corresponding to the language and country format.                               |boolean                                                    |TRUE                  |
#'  |label             |label              |Specifies an accessible label for the component.                                                                                                |string &#124; undefined                                    |FALSE                 |
#'  |labelText         |label-text         |Specifies the component's label text.                                                                                                           |string &#124; undefined                                    |FALSE                 |
#'  |limitText         |limit-text         |When `true`, prevents input beyond the `maxLength` value, mimicking native text area behavior.                                                  |boolean                                                    |TRUE                  |
#'  |loading           |loading            |When `true`, a busy indicator is displayed.                                                                                                     |boolean                                                    |TRUE                  |
#'  |maxLength         |max-length         |When the component resides in a form, specifies the maximum number of characters allowed.                                                       |number &#124; undefined                                    |TRUE                  |
#'  |messageOverrides  |NA                 |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                      |Check API reference                                        |FALSE                 |
#'  |minLength         |min-length         |When the component resides in a form, specifies the minimum number of characters allowed.                                                       |number &#124; undefined                                    |TRUE                  |
#'  |name              |name               |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                              |string &#124; undefined                                    |TRUE                  |
#'  |numberingSystem   |numbering-system   |Specifies the Unicode numeral system used by the component for localization.                                                                    |NumberingSystem &#124; undefined                           |FALSE                 |
#'  |placeholder       |placeholder        |Specifies the placeholder text for the component.                                                                                               |string &#124; undefined                                    |FALSE                 |
#'  |readOnly          |read-only          |When `true`, the component's `value` can be read, but cannot be modified.                                                                       |boolean                                                    |TRUE                  |
#'  |required          |required           |When `true` and the component resides in a form, the component must have a value in order for the form to submit.                               |boolean                                                    |TRUE                  |
#'  |resize            |resize             |Specifies if the component is resizable.                                                                                                        |"both" &#124; "horizontal" &#124; "vertical" &#124; "none" |TRUE                  |
#'  |rows              |rows               |Specifies the component's number of rows.                                                                                                       |number &#124; undefined                                    |TRUE                  |
#'  |scale             |scale              |Specifies the size of the component.                                                                                                            |"l" &#124; "m" &#124; "s"                                  |TRUE                  |
#'  |status            |status             |Specifies the status of the input field, which determines message and icons.                                                                    |Status                                                     |TRUE                  |
#'  |validationIcon    |validation-icon    |Specifies the validation icon to display under the component.                                                                                   |IconName &#124; boolean &#124; undefined                   |TRUE                  |
#'  |validationMessage |validation-message |Specifies the validation message to display under the component.                                                                                |string &#124; undefined                                    |FALSE                 |
#'  |validity          |NA                 |The component's current validation state.                                                                                                       |ValidityState                                              |FALSE                 |
#'  |value             |value              |The component's value.                                                                                                                          |string                                                     |FALSE                 |
#'  |wrap              |wrap               |Specifies the wrapping mechanism for the text.                                                                                                  |"soft" &#124; "hard"                                       |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                 |Description                                           |
#'  |:---------------------|:-----------------------------------------------------|
#'  |calciteTextAreaChange |Fires each time a new `value` is typed and committed. |
#'  |calciteTextAreaInput  |Fires each time a new `value` is typed.               |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                       |
#'  |:-----------------|:-----------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding text.                                           |
#'  |label-content     |A slot for rendering content next to the component's `labelText`. |
#'  |footer-start      |A slot for adding content to the start of the component's footer. |
#'  |footer-end        |A slot for adding content to the end of the component's footer.   |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param columns Specifies the component's number of columns.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param group_separator When `true`, number values are displayed with a group separator corresponding to the language and country format.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param limit_text When `true`, prevents input beyond the `maxLength` value, mimicking native text area behavior.
#' @param loading When `true`, a busy indicator is displayed.
#' @param max_length When the component resides in a form, specifies the maximum number of characters allowed.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param min_length When the component resides in a form, specifies the minimum number of characters allowed.
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param placeholder Specifies the placeholder text for the component.
#' @param read_only When `true`, the component's `value` can be read, but cannot be modified.
#' @param required When `true` and the component resides in a form, the component must have a value in order for the form to submit.
#' @param resize Specifies if the component is resizable.
#' @param rows Specifies the component's number of rows.
#' @param scale Specifies the size of the component.
#' @param status Specifies the status of the input field, which determines message and icons.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value The component's value.
#' @param wrap Specifies the wrapping mechanism for the text.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#' @param footer_start A slot for adding content to the start of the component's footer.
#' @param footer_end A slot for adding content to the end of the component's footer.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/text-area/)
#' @examples
#' calcite_text_area(
#'   disabled = TRUE,
#'   label = 'example',
#'   scale = 'l',
#'   label_content = 'label-content content',
#'   footer_start = 'footer-start content',
#'   footer_end = 'footer-end content'
#' )
calcite_text_area <- function(
  ...,
  id = NULL,
  columns = NULL,
  disabled = NULL,
  form = NULL,
  group_separator = NULL,
  label = NULL,
  label_text = NULL,
  limit_text = NULL,
  loading = NULL,
  max_length = NULL,
  message_overrides = NULL,
  min_length = NULL,
  name = NULL,
  numbering_system = NULL,
  placeholder = NULL,
  read_only = NULL,
  required = NULL,
  resize = NULL,
  rows = NULL,
  scale = NULL,
  status = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL,
  wrap = NULL,
  label_content = NULL,
  footer_start = NULL,
  footer_end = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertNumber(columns, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(form, null.ok = TRUE)
  checkmate::assertFlag(group_separator, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertString(label_text, null.ok = TRUE)
  checkmate::assertFlag(limit_text, null.ok = TRUE)
  checkmate::assertFlag(loading, null.ok = TRUE)
  checkmate::assertNumber(max_length, null.ok = TRUE)
  checkmate::assertNumber(min_length, null.ok = TRUE)
  checkmate::assertString(name, null.ok = TRUE)
  checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
  checkmate::assertString(placeholder, null.ok = TRUE)
  checkmate::assertFlag(read_only, null.ok = TRUE)
  checkmate::assertFlag(required, null.ok = TRUE)
  checkmate::assertChoice(resize, choices = c("both", "horizontal", "vertical", "none"), null.ok = TRUE)
  checkmate::assertNumber(rows, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("l", "m", "s"), null.ok = TRUE)
  checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
  checkmate::assertString(validation_message, null.ok = TRUE)
  checkmate::assertString(value, null.ok = TRUE)
  checkmate::assertChoice(wrap, choices = c("soft", "hard"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    columns = columns,
    disabled = disabled,
    form = form,
    `group-separator` = group_separator,
    label = label,
    `label-text` = label_text,
    `limit-text` = limit_text,
    loading = loading,
    `max-length` = max_length,
    message_overrides = message_overrides,
    `min-length` = min_length,
    name = name,
    `numbering-system` = numbering_system,
    placeholder = placeholder,
    `read-only` = read_only,
    required = required,
    resize = resize,
    rows = rows,
    scale = scale,
    status = status,
    `validation-icon` = validation_icon,
    `validation-message` = validation_message,
    validity = validity,
    value = value,
    wrap = wrap
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(label_content, "label-content"),
    add_slot(footer_start, "footer-start"),
    add_slot(footer_end, "footer-end")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-text-area-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-text-area.js"
  )

  res <- htmltools::tag(
      "calcite-text-area",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
