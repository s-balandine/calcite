#' Create a TimePicker component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute        |Description                                                                                                                                                   |Values              |Reflects to Attribute |
#'  |:----------------|:----------------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |hourFormat       |hour-format      |Specifies the component's hour format.  - `"user"` displays the user's locale format. - `"12"` displays a 12-hour format. - `"24"` displays a 24-hour format. |HourFormat          |TRUE                  |
#'  |messageOverrides |NA               |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                    |Check API reference |FALSE                 |
#'  |numberingSystem  |numbering-system |Specifies the Unicode numeral system used by the component for localization.                                                                                  |NumberingSystem     |FALSE                 |
#'  |scale            |scale            |Specifies the component's size.                                                                                                                               |Scale               |TRUE                  |
#'  |step             |step             |Specifies the granularity the `value` must adhere to (in seconds).                                                                                            |number              |TRUE                  |
#'  |time             |NA               |                                                                                                                                                              |Check API reference |FALSE                 |
#'  |value            |value            |The component's value in UTC (always 24-hour format).                                                                                                         |string &#124; null  |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                   |Description                                    |
#'  |:-----------------------|:----------------------------------------------|
#'  |calciteTimePickerChange |Fires when a user changes the component's time |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param hour_format Specifies the component's hour format. - `"user"` displays the user's locale format. - `"12"` displays a 12-hour format. - `"24"` displays a 24-hour format.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param scale Specifies the component's size.
#' @param step Specifies the granularity the `value` must adhere to (in seconds).
#' @param time Component property.
#' @param value The component's value in UTC (always 24-hour format).
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/time-picker/)
#' @examples
#' calcite_time_picker(
#'   scale = 'm'
#' )
calcite_time_picker <- function(
  ...,
  id = NULL,
  hour_format = NULL,
  message_overrides = NULL,
  numbering_system = NULL,
  scale = NULL,
  step = NULL,
  time = NULL,
  value = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertChoice(hour_format, choices = c("user", "12", "24"), null.ok = TRUE)
  checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertNumber(step, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `hour-format` = hour_format,
    message_overrides = message_overrides,
    `numbering-system` = numbering_system,
    scale = scale,
    step = step,
    time = time,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-time-picker-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-time-picker.js"
  )

  res <- htmltools::tag(
      "calcite-time-picker",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
