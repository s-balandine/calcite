#' Create a Rating component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name              |Attribute          |Description                                                                                                                                     |Values                                   |Reflects to Attribute |
#'  |:-----------------|:------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |average           |average            |Specifies a cumulative average from previous ratings to display.                                                                                |number &#124; undefined                  |TRUE                  |
#'  |count             |count              |Specifies the number of previous ratings to display.                                                                                            |number &#124; undefined                  |TRUE                  |
#'  |disabled          |disabled           |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                        |boolean                                  |TRUE                  |
#'  |form              |form               |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists. |string &#124; undefined                  |TRUE                  |
#'  |labelText         |label-text         |Specifies the component's label text.                                                                                                           |string &#124; undefined                  |FALSE                 |
#'  |messageOverrides  |NA                 |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                      |Check API reference                      |FALSE                 |
#'  |name              |name               |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                              |string &#124; undefined                  |TRUE                  |
#'  |readOnly          |read-only          |When `true`, the component's value can be read, but cannot be modified.                                                                         |boolean                                  |TRUE                  |
#'  |scale             |scale              |Specifies the size of the component.                                                                                                            |Scale                                    |TRUE                  |
#'  |showChip          |show-chip          |When `true`, and if available, displays the `average` and/or `count` data summary in a `calcite-chip`.                                          |boolean                                  |TRUE                  |
#'  |status            |status             |Specifies the status of the input field, which determines message and icons.                                                                    |Status                                   |TRUE                  |
#'  |validationIcon    |validation-icon    |Specifies the validation icon to display under the component.                                                                                   |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |validationMessage |validation-message |Specifies the validation message to display under the component.                                                                                |string &#124; undefined                  |FALSE                 |
#'  |validity          |NA                 |The component's current validation state.                                                                                                       |ValidityState                            |FALSE                 |
#'  |value             |value              |The component's value.                                                                                                                          |number                                   |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event               |Description                               |
#'  |:-------------------|:-----------------------------------------|
#'  |calciteRatingChange |Fires when the component's value changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot          |Description                                                       |
#'  |:-------------|:-----------------------------------------------------------------|
#'  |label-content |A slot for rendering content next to the component's `labelText`. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param average Specifies a cumulative average from previous ratings to display.
#' @param count Specifies the number of previous ratings to display.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param label_text Specifies the component's label text.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param read_only When `true`, the component's value can be read, but cannot be modified.
#' @param scale Specifies the size of the component.
#' @param show_chip When `true`, and if available, displays the `average` and/or `count` data summary in a `calcite-chip`.
#' @param status Specifies the status of the input field, which determines message and icons.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value The component's value.
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/rating/)
#' @examples
#' calcite_rating(
#'   disabled = TRUE,
#'   scale = 'm',
#'   label_content = 'label-content content'
#' )
calcite_rating <- function(
  ...,
  id = NULL,
  average = NULL,
  count = NULL,
  disabled = NULL,
  form = NULL,
  label_text = NULL,
  message_overrides = NULL,
  name = NULL,
  read_only = NULL,
  scale = NULL,
  show_chip = NULL,
  status = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL,
  label_content = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertNumber(average, null.ok = TRUE)
  checkmate::assertNumber(count, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(form, null.ok = TRUE)
  checkmate::assertString(label_text, null.ok = TRUE)
  checkmate::assertString(name, null.ok = TRUE)
  checkmate::assertFlag(read_only, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertFlag(show_chip, null.ok = TRUE)
  checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
  checkmate::assertString(validation_message, null.ok = TRUE)
  checkmate::assertNumber(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    average = average,
    count = count,
    disabled = disabled,
    form = form,
    `label-text` = label_text,
    message_overrides = message_overrides,
    name = name,
    `read-only` = read_only,
    scale = scale,
    `show-chip` = show_chip,
    status = status,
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
    name = "calcite-rating-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-rating.js"
  )

  res <- htmltools::tag(
      "calcite-rating",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
