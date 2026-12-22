#' Create a Autocomplete component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param alignment Specifies the text alignment of the component's value.
#' @param autocomplete Specifies the type of content to autocomplete, for use in forms. Read the native attribute's documentation on MDN for more info.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param flip_placements Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param icon When `true` or not set, shows a default recommended icon. Alternatively, pass a Calcite UI Icon name to display a specific icon. To hide the default icon, set the property to `false` using JavaScript.
#' @param icon_flip_rtl When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).
#' @param input_value Specifies the text typed into the component and is used to filter slotted `autocomplete-item`s.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param loading When `true`, a busy indicator is displayed.
#' @param max_length When the component resides in a form, specifies the maximum length of text for the component's value.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param min_length When the component resides in a form, specifies the minimum length of text for the component's value.
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param open When `true`, displays and positions the component.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param pattern When the component resides in a form, specifies a regular expression (regex) pattern the component's `value` must match for validation. Read the native attribute's documentation on MDN for more info.
#' @param placeholder Specifies placeholder text for the component.
#' @param placement Determines where the component will be positioned relative to the container element.
#' @param prefix_text Specifies the component's prefix text.
#' @param read_only When `true`, the component's value can be read, but cannot be modified.
#' @param required When `true` and the component resides in a form, the component must have a value in order for the form to submit.
#' @param scale Specifies the size of the component.
#' @param status Specifies the status of the input field, which determines message and icons.
#' @param suffix_text Specifies the component's suffix text.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value Specifies the value of the selected `autocomplete-item`. When the component resides in a form, the `value` is submitted with the form.
#' @param content_bottom A slot for adding content below `calcite-autocomplete-item` elements.
#' @param content_top A slot for adding content above `calcite-autocomplete-item` elements.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute           |Description                                                                                                                                                                                                                                                                                                                                          |Values                                   |Reflects to Attribute |
#'  |:------------------|:-------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |alignment          |alignment           |Specifies the text alignment of the component's value.                                                                                                                                                                                                                                                                                               |Check API reference                      |TRUE                  |
#'  |autocomplete       |autocomplete        |Specifies the type of content to autocomplete, for use in forms. Read the native attribute's documentation on MDN for more info.                                                                                                                                                                                                                     |AutoFill &#124; undefined                |FALSE                 |
#'  |disabled           |disabled            |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                                                                                                                                                                                             |boolean                                  |TRUE                  |
#'  |flipPlacements     |NA                  |Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.                                                                                                                                                                                                       |Check API reference                      |FALSE                 |
#'  |form               |form                |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                                                                                                                                                                                                      |string &#124; undefined                  |TRUE                  |
#'  |icon               |icon                |When `true` or not set, shows a default recommended icon. Alternatively, pass a Calcite UI Icon name to display a specific icon.  To hide the default icon, set the property to `false` using JavaScript.                                                                                                                                            |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |iconFlipRtl        |icon-flip-rtl       |When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).                                                                                                                                                                                                                                                         |boolean                                  |TRUE                  |
#'  |inputValue         |input-value         |Specifies the text typed into the component and is used to filter slotted `autocomplete-item`s.                                                                                                                                                                                                                                                      |string &#124; undefined                  |FALSE                 |
#'  |label              |label               |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |labelText          |label-text          |Specifies the component's label text.                                                                                                                                                                                                                                                                                                                |string &#124; undefined                  |FALSE                 |
#'  |loading            |loading             |When `true`, a busy indicator is displayed.                                                                                                                                                                                                                                                                                                          |boolean                                  |TRUE                  |
#'  |maxLength          |max-length          |When the component resides in a form, specifies the maximum length of text for the component's value.                                                                                                                                                                                                                                                |number &#124; undefined                  |TRUE                  |
#'  |messageOverrides   |NA                  |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                           |Check API reference                      |FALSE                 |
#'  |minLength          |min-length          |When the component resides in a form, specifies the minimum length of text for the component's value.                                                                                                                                                                                                                                                |number &#124; undefined                  |TRUE                  |
#'  |name               |name                |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                                                                                                                                                                                                                   |string &#124; undefined                  |TRUE                  |
#'  |open               |open                |When `true`, displays and positions the component.                                                                                                                                                                                                                                                                                                   |boolean                                  |TRUE                  |
#'  |overlayPositioning |overlay-positioning |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`. |OverlayPositioning                       |TRUE                  |
#'  |pattern            |pattern             |When the component resides in a form, specifies a regular expression (regex) pattern the component's `value` must match for validation. Read the native attribute's documentation on MDN for more info.                                                                                                                                              |string &#124; undefined                  |FALSE                 |
#'  |placeholder        |placeholder         |Specifies placeholder text for the component.                                                                                                                                                                                                                                                                                                        |string &#124; undefined                  |FALSE                 |
#'  |placement          |placement           |Determines where the component will be positioned relative to the container element.                                                                                                                                                                                                                                                                 |MenuPlacement                            |TRUE                  |
#'  |prefixText         |prefix-text         |Specifies the component's prefix text.                                                                                                                                                                                                                                                                                                               |string &#124; undefined                  |FALSE                 |
#'  |readOnly           |read-only           |When `true`, the component's value can be read, but cannot be modified.                                                                                                                                                                                                                                                                              |boolean                                  |TRUE                  |
#'  |required           |required            |When `true` and the component resides in a form, the component must have a value in order for the form to submit.                                                                                                                                                                                                                                    |boolean                                  |TRUE                  |
#'  |scale              |scale               |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                 |Scale                                    |TRUE                  |
#'  |status             |status              |Specifies the status of the input field, which determines message and icons.                                                                                                                                                                                                                                                                         |Status                                   |TRUE                  |
#'  |suffixText         |suffix-text         |Specifies the component's suffix text.                                                                                                                                                                                                                                                                                                               |string &#124; undefined                  |FALSE                 |
#'  |topLayerDisabled   |top-layer-disabled  |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                     |boolean                                  |TRUE                  |
#'  |validationIcon     |validation-icon     |Specifies the validation icon to display under the component.                                                                                                                                                                                                                                                                                        |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |validationMessage  |validation-message  |Specifies the validation message to display under the component.                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |validity           |NA                  |The component's current validation state.                                                                                                                                                                                                                                                                                                            |ValidityState                            |FALSE                 |
#'  |value              |value               |Specifies the value of the selected `autocomplete-item`. When the component resides in a form, the `value` is submitted with the form.                                                                                                                                                                                                               |string                                   |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                          |Description                                                                                              |
#'  |:------------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteAutocompleteBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteAutocompleteBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteAutocompleteChange      |Fires each time a new `value` is typed and committed.                                                    |
#'  |calciteAutocompleteClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteAutocompleteOpen        |Fires when the component is open and animation is complete.                                              |
#'  |calciteAutocompleteTextChange  |Fires each time a new `inputValue` is typed and committed.                                               |
#'  |calciteAutocompleteTextInput   |Fires each time a new `inputValue` is typed.                                                             |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                           |
#'  |:-----------------|:---------------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-autocomplete-item` elements.               |
#'  |content-bottom    |A slot for adding content below `calcite-autocomplete-item` elements. |
#'  |content-top       |A slot for adding content above `calcite-autocomplete-item` elements. |
#'  |label-content     |A slot for rendering content next to the component's `labelText`.     |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/autocomplete/)
#'
#' @examples
#' calcite_autocomplete(
#'   disabled = TRUE,
#'   icon = TRUE,
#'   label = 'example',
#'   open = TRUE,
#'   scale = 'm',
#'   content_bottom = 'content-bottom content',
#'   content_top = 'content-top content',
#'   label_content = 'label-content content'
#' )
calcite_autocomplete <- function(
  ...,
  id = NULL,
  alignment = NULL,
  autocomplete = NULL,
  disabled = NULL,
  flip_placements = NULL,
  form = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  input_value = NULL,
  label = NULL,
  label_text = NULL,
  loading = NULL,
  max_length = NULL,
  message_overrides = NULL,
  min_length = NULL,
  name = NULL,
  open = NULL,
  overlay_positioning = NULL,
  pattern = NULL,
  placeholder = NULL,
  placement = NULL,
  prefix_text = NULL,
  read_only = NULL,
  required = NULL,
  scale = NULL,
  status = NULL,
  suffix_text = NULL,
  top_layer_disabled = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL,
  content_bottom = NULL,
  content_top = NULL,
  label_content = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(form, null.ok = TRUE)
checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
checkmate::assertString(input_value, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertString(label_text, null.ok = TRUE)
checkmate::assertFlag(loading, null.ok = TRUE)
checkmate::assertNumber(max_length, null.ok = TRUE)
checkmate::assertNumber(min_length, null.ok = TRUE)
checkmate::assertString(name, null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertString(pattern, null.ok = TRUE)
checkmate::assertString(placeholder, null.ok = TRUE)
checkmate::assertChoice(placement, choices = c("top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end", "left", "left-start", "left-end", "right", "right-start", "right-end"), null.ok = TRUE)
checkmate::assertString(prefix_text, null.ok = TRUE)
checkmate::assertFlag(read_only, null.ok = TRUE)
checkmate::assertFlag(required, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
checkmate::assertString(suffix_text, null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)
checkmate::assertString(validation_message, null.ok = TRUE)
checkmate::assertString(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    alignment = alignment,
    autocomplete = autocomplete,
    disabled = disabled,
    flip_placements = flip_placements,
    form = form,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    `input-value` = input_value,
    label = label,
    `label-text` = label_text,
    loading = loading,
    `max-length` = max_length,
    message_overrides = message_overrides,
    `min-length` = min_length,
    name = name,
    open = open,
    `overlay-positioning` = overlay_positioning,
    pattern = pattern,
    placeholder = placeholder,
    placement = placement,
    `prefix-text` = prefix_text,
    `read-only` = read_only,
    required = required,
    scale = scale,
    status = status,
    `suffix-text` = suffix_text,
    `top-layer-disabled` = top_layer_disabled,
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
    add_slot(content_bottom, "content-bottom"),
    add_slot(content_top, "content-top"),
    add_slot(label_content, "label-content")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-autocomplete-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-autocomplete.js"
  )

  res <- htmltools::tag(
      "calcite-autocomplete",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
