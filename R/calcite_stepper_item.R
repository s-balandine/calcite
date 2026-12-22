#' Create a StepperItem component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute     |Description                                                                                                                |Values                  |Reflects to Attribute |
#'  |:----------------|:-------------|:--------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |complete         |complete      |When `true`, completes the step.                                                                                           |boolean                 |TRUE                  |
#'  |description      |description   |Specifies a description for the component. Displays below the `heading`.                                                   |string &#124; undefined |FALSE                 |
#'  |disabled         |disabled      |When `true`, prevents interaction and decreases the component's opacity.                                                   |boolean                 |TRUE                  |
#'  |error            |error         |When `true`, the component contains an error that requires resolution from the user.                                       |boolean                 |TRUE                  |
#'  |heading          |heading       |Specifies the component's heading text.                                                                                    |string &#124; undefined |FALSE                 |
#'  |iconFlipRtl      |icon-flip-rtl |When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).                               |boolean                 |TRUE                  |
#'  |messageOverrides |NA            |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference     |FALSE                 |
#'  |selected         |selected      |When `true`, the component is selected.                                                                                    |boolean                 |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                           |
#'  |:------------------------|:-----------------------------------------------------|
#'  |calciteStepperItemSelect |Fires when the active `calcite-stepper-item` changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                       |
#'  |:-----------------|:---------------------------------|
#'  |Default (unnamed) |A slot for adding custom content. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param complete When `true`, completes the step.
#' @param description Specifies a description for the component. Displays below the `heading`.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param error When `true`, the component contains an error that requires resolution from the user.
#' @param heading Specifies the component's heading text.
#' @param icon_flip_rtl When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param selected When `true`, the component is selected.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/stepper-item/)
#' @examples
#' calcite_stepper_item(
#'   description = 'example',
#'   disabled = TRUE,
#'   heading = 'example'
#' )
calcite_stepper_item <- function(
  ...,
  id = NULL,
  complete = NULL,
  description = NULL,
  disabled = NULL,
  error = NULL,
  heading = NULL,
  icon_flip_rtl = NULL,
  message_overrides = NULL,
  selected = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(complete, null.ok = TRUE)
  checkmate::assertString(description, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertFlag(error, null.ok = TRUE)
  checkmate::assertString(heading, null.ok = TRUE)
  checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    complete = complete,
    description = description,
    disabled = disabled,
    error = error,
    heading = heading,
    `icon-flip-rtl` = icon_flip_rtl,
    message_overrides = message_overrides,
    selected = selected
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-stepper-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-stepper-item.js"
  )

  res <- htmltools::tag(
      "calcite-stepper-item",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
