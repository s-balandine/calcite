#' Create a ColorPicker component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute         |Description                                                                                                                                                                          |Values                                  |Reflects to Attribute |
#'  |:----------------|:-----------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:---------------------------------------|:---------------------|
#'  |alphaChannel     |alpha-channel     |When `true`, the component will allow updates to the color's alpha value.                                                                                                            |boolean                                 |FALSE                 |
#'  |channelsDisabled |channels-disabled |When `true`, hides the RGB/HSV channel inputs.                                                                                                                                       |boolean                                 |FALSE                 |
#'  |clearable        |clearable         |When `true`, an empty color (`null`) will be allowed as a `value`.  When `false`, a color value is enforced, and clearing the input or blurring will restore the last valid `value`. |boolean                                 |TRUE                  |
#'  |disabled         |disabled          |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                             |boolean                                 |TRUE                  |
#'  |fieldDisabled    |field-disabled    |When `true`, hides the color field.                                                                                                                                                  |boolean                                 |TRUE                  |
#'  |format           |format            |The format of `value`.  When `"auto"`, the format will be inferred from `value` when set.                                                                                            |Format                                  |TRUE                  |
#'  |hexDisabled      |hex-disabled      |When `true`, hides the hex input.                                                                                                                                                    |boolean                                 |FALSE                 |
#'  |messageOverrides |NA                |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                           |Check API reference                     |FALSE                 |
#'  |numberingSystem  |numbering-system  |Specifies the Unicode numeral system used by the component for localization.                                                                                                         |NumberingSystem &#124; undefined        |TRUE                  |
#'  |savedDisabled    |saved-disabled    |When `true`, hides the saved colors section.                                                                                                                                         |boolean                                 |TRUE                  |
#'  |scale            |scale             |Specifies the size of the component.                                                                                                                                                 |Scale                                   |TRUE                  |
#'  |storageId        |storage-id        |Specifies the storage ID for colors.                                                                                                                                                 |string &#124; undefined                 |TRUE                  |
#'  |value            |value             |The component's value, where the value can be a CSS color string, or a RGB, HSL or HSV object.  The type will be preserved as the color is updated.                                  |ColorValue &#124; null &#124; undefined |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                                                                                                                                                                                  |
#'  |:------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
#'  |calciteColorPickerChange |Fires when the color value has changed.                                                                                                                                                                      |
#'  |calciteColorPickerInput  |Fires as the color value changes. Similar to the `calciteColorPickerChange` event with the exception of dragging. When dragging the color field or hue slider thumb, this event fires as the thumb is moved. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param alpha_channel When `true`, the component will allow updates to the color's alpha value.
#' @param channels_disabled When `true`, hides the RGB/HSV channel inputs.
#' @param clearable When `true`, an empty color (`null`) will be allowed as a `value`. When `false`, a color value is enforced, and clearing the input or blurring will restore the last valid `value`.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param field_disabled When `true`, hides the color field.
#' @param format The format of `value`. When `"auto"`, the format will be inferred from `value` when set.
#' @param hex_disabled When `true`, hides the hex input.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param saved_disabled When `true`, hides the saved colors section.
#' @param scale Specifies the size of the component.
#' @param storage_id Specifies the storage ID for colors.
#' @param value The component's value, where the value can be a CSS color string, or a RGB, HSL or HSV object. The type will be preserved as the color is updated.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/color-picker/)
#' @examples
#' calcite_color_picker(
#'   disabled = TRUE,
#'   scale = 'm'
#' )
calcite_color_picker <- function(
  ...,
  id = NULL,
  alpha_channel = NULL,
  channels_disabled = NULL,
  clearable = NULL,
  disabled = NULL,
  field_disabled = NULL,
  format = NULL,
  hex_disabled = NULL,
  message_overrides = NULL,
  numbering_system = NULL,
  saved_disabled = NULL,
  scale = NULL,
  storage_id = NULL,
  value = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(alpha_channel, null.ok = TRUE)
  checkmate::assertFlag(channels_disabled, null.ok = TRUE)
  checkmate::assertFlag(clearable, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertFlag(field_disabled, null.ok = TRUE)
  checkmate::assertFlag(hex_disabled, null.ok = TRUE)
  checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
  checkmate::assertFlag(saved_disabled, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertString(storage_id, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `alpha-channel` = alpha_channel,
    `channels-disabled` = channels_disabled,
    clearable = clearable,
    disabled = disabled,
    `field-disabled` = field_disabled,
    format = format,
    `hex-disabled` = hex_disabled,
    message_overrides = message_overrides,
    `numbering-system` = numbering_system,
    `saved-disabled` = saved_disabled,
    scale = scale,
    `storage-id` = storage_id,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-color-picker-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-color-picker.js"
  )

  res <- htmltools::tag(
      "calcite-color-picker",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
