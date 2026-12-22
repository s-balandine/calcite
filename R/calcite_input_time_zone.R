#' Create a InputTimeZone component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param clearable When `true`, an empty value (`null`) will be allowed as a `value`. When `false`, an offset or name value is enforced, and clearing the input or blurring will restore the last valid `value`.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param max_items Specifies the component's maximum number of options to display before displaying a scrollbar.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param mode This specifies the type of `value` and the associated options presented to the user: Using `"offset"` will provide options that show timezone offsets. Using `"name"` will provide options that show the IANA time zone names.
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param offset_style When `mode` is `"offset"`, specifies how the offset will be displayed. - `"user"` uses `UTC` or `GMT` depending on the user's locale. - `"gmt"` always uses `GMT`. - `"utc"` always uses `UTC`.
#' @param open When `true`, displays and positions the component.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placeholder Specifies placeholder text for the component.
#' @param read_only When `true`, the component's `value` can be read, but controls are not accessible and the `value` cannot be modified.
#' @param reference_date This `date` will be used as a reference to Daylight Savings Time when creating time zone item groups. It can be either a Date instance or a string in ISO format (`"YYYY-MM-DD"`, `"YYYY-MM-DDTHH:MM:SS.SSSZ"`).
#' @param scale Specifies the size of the component.
#' @param status Specifies the input field's status, which determines message and icons.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value The component's value, where the value is the time zone offset or the difference, in minutes, between the selected time zone and UTC. If no value is provided, the user's time zone offset will be selected by default.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute           |Description                                                                                                                                                                                                                                                                                                                                          |Values                                   |Reflects to Attribute |
#'  |:------------------|:-------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |clearable          |clearable           |When `true`, an empty value (`null`) will be allowed as a `value`.  When `false`, an offset or name value is enforced, and clearing the input or blurring will restore the last valid `value`.                                                                                                                                                       |boolean                                  |TRUE                  |
#'  |disabled           |disabled            |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                                                                                                                                                                             |boolean                                  |TRUE                  |
#'  |form               |form                |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                                                                                                                                                                                                      |string &#124; undefined                  |TRUE                  |
#'  |label              |label               |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |labelText          |label-text          |Specifies the component's label text.                                                                                                                                                                                                                                                                                                                |string &#124; undefined                  |FALSE                 |
#'  |maxItems           |max-items           |Specifies the component's maximum number of options to display before displaying a scrollbar.                                                                                                                                                                                                                                                        |number                                   |TRUE                  |
#'  |messageOverrides   |NA                  |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                           |Check API reference                      |FALSE                 |
#'  |mode               |mode                |This specifies the type of `value` and the associated options presented to the user:  Using `"offset"` will provide options that show timezone offsets.  Using `"name"` will provide options that show the IANA time zone names.                                                                                                                     |TimeZoneMode                             |TRUE                  |
#'  |name               |name                |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                                                                                                                                                                                                                   |string &#124; undefined                  |TRUE                  |
#'  |offsetStyle        |offset-style        |When `mode` is `"offset"`, specifies how the offset will be displayed.  - `"user"` uses `UTC` or `GMT` depending on the user's locale. - `"gmt"` always uses `GMT`. - `"utc"` always uses `UTC`.                                                                                                                                                     |OffsetStyle                              |TRUE                  |
#'  |open               |open                |When `true`, displays and positions the component.                                                                                                                                                                                                                                                                                                   |boolean                                  |TRUE                  |
#'  |overlayPositioning |overlay-positioning |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`. |OverlayPositioning                       |TRUE                  |
#'  |placeholder        |placeholder         |Specifies placeholder text for the component.                                                                                                                                                                                                                                                                                                        |string &#124; undefined                  |FALSE                 |
#'  |readOnly           |read-only           |When `true`, the component's `value` can be read, but controls are not accessible and the `value` cannot be modified.                                                                                                                                                                                                                                |boolean                                  |TRUE                  |
#'  |referenceDate      |reference-date      |This `date` will be used as a reference to Daylight Savings Time when creating time zone item groups.  It can be either a Date instance or a string in ISO format (`"YYYY-MM-DD"`, `"YYYY-MM-DDTHH:MM:SS.SSSZ"`).                                                                                                                                    |Date &#124; string &#124; undefined      |FALSE                 |
#'  |scale              |scale               |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                 |Scale                                    |TRUE                  |
#'  |status             |status              |Specifies the input field's status, which determines message and icons.                                                                                                                                                                                                                                                                              |Status                                   |TRUE                  |
#'  |topLayerDisabled   |top-layer-disabled  |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                     |boolean                                  |TRUE                  |
#'  |validationIcon     |validation-icon     |Specifies the validation icon to display under the component.                                                                                                                                                                                                                                                                                        |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |validationMessage  |validation-message  |Specifies the validation message to display under the component.                                                                                                                                                                                                                                                                                     |string &#124; undefined                  |FALSE                 |
#'  |validity           |NA                  |The component's current validation state.                                                                                                                                                                                                                                                                                                            |ValidityState                            |FALSE                 |
#'  |value              |value               |The component's value, where the value is the time zone offset or the difference, in minutes, between the selected time zone and UTC.  If no value is provided, the user's time zone offset will be selected by default.                                                                                                                             |string &#124; undefined                  |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                           |Description                                                                                              |
#'  |:-------------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteInputTimeZoneBeforeClose |Fires when the component is requested to be closed and before the closing transition begins.             |
#'  |calciteInputTimeZoneBeforeOpen  |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteInputTimeZoneChange      |Fires when the component's `value` changes.                                                              |
#'  |calciteInputTimeZoneClose       |Fires when the component is closed and animation is complete.                                            |
#'  |calciteInputTimeZoneOpen        |Fires when the component is opened and animation is complete.                                            |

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
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/input-time-zone/)
#'
#' @examples
#' calcite_input_time_zone(
#'   disabled = TRUE,
#'   label = 'example',
#'   open = TRUE,
#'   scale = 'm',
#'   label_content = 'label-content content'
#' )
calcite_input_time_zone <- function(
  ...,
  id = NULL,
  clearable = NULL,
  disabled = NULL,
  form = NULL,
  label = NULL,
  label_text = NULL,
  max_items = NULL,
  message_overrides = NULL,
  mode = NULL,
  name = NULL,
  offset_style = NULL,
  open = NULL,
  overlay_positioning = NULL,
  placeholder = NULL,
  read_only = NULL,
  reference_date = NULL,
  scale = NULL,
  status = NULL,
  top_layer_disabled = NULL,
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
checkmate::assertString(form, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertString(label_text, null.ok = TRUE)
checkmate::assertNumber(max_items, null.ok = TRUE)
checkmate::assertChoice(mode, choices = c("offset", "name"), null.ok = TRUE)
checkmate::assertString(name, null.ok = TRUE)
checkmate::assertChoice(offset_style, choices = c("user", "gmt", "utc"), null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertString(placeholder, null.ok = TRUE)
checkmate::assertFlag(read_only, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)
checkmate::assertString(validation_message, null.ok = TRUE)
checkmate::assertString(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    clearable = clearable,
    disabled = disabled,
    form = form,
    label = label,
    `label-text` = label_text,
    `max-items` = max_items,
    message_overrides = message_overrides,
    mode = mode,
    name = name,
    `offset-style` = offset_style,
    open = open,
    `overlay-positioning` = overlay_positioning,
    placeholder = placeholder,
    `read-only` = read_only,
    `reference-date` = reference_date,
    scale = scale,
    status = status,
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
    add_slot(label_content, "label-content")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-input-time-zone-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-input-time-zone.js"
  )

  res <- htmltools::tag(
      "calcite-input-time-zone",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
