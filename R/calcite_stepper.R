#' Create a Stepper component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute        |Description                                                                                                                |Values                           |Reflects to Attribute |
#'  |:----------------|:----------------|:--------------------------------------------------------------------------------------------------------------------------|:--------------------------------|:---------------------|
#'  |icon             |icon             |When `true`, displays a status icon in the `calcite-stepper-item` heading.                                                 |boolean                          |TRUE                  |
#'  |layout           |layout           |Defines the component's layout.                                                                                            |StepperLayout                    |TRUE                  |
#'  |messageOverrides |NA               |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference              |FALSE                 |
#'  |numbered         |numbered         |When `true`, displays the step number in the `calcite-stepper-item` heading.                                               |boolean                          |TRUE                  |
#'  |numberingSystem  |numbering-system |Specifies the Unicode numeral system used by the component for localization.                                               |NumberingSystem &#124; undefined |TRUE                  |
#'  |scale            |scale            |Specifies the component's size.                                                                                            |Scale                            |TRUE                  |
#'  |selectedItem     |NA               |Specifies the component's selected item.                                                                                   |StepperItem &#124; null          |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                |Description                                           |
#'  |:--------------------|:-----------------------------------------------------|
#'  |calciteStepperChange |Fires when the active `calcite-stepper-item` changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                |
#'  |:-----------------|:------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-stepper-item`s. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param icon When `true`, displays a status icon in the `calcite-stepper-item` heading.
#' @param layout Defines the component's layout.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param numbered When `true`, displays the step number in the `calcite-stepper-item` heading.
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param scale Specifies the component's size.
#' @param selected_item Specifies the component's selected item.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/stepper/)
#' @examples
#' calcite_stepper(
#'   icon = TRUE,
#'   scale = 'm'
#' )
calcite_stepper <- function(
  ...,
  id = NULL,
  icon = NULL,
  layout = NULL,
  message_overrides = NULL,
  numbered = NULL,
  numbering_system = NULL,
  scale = NULL,
  selected_item = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(icon, null.ok = TRUE)
  checkmate::assertFlag(numbered, null.ok = TRUE)
  checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    icon = icon,
    layout = layout,
    message_overrides = message_overrides,
    numbered = numbered,
    `numbering-system` = numbering_system,
    scale = scale,
    selected_item = selected_item
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-stepper-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-stepper.js"
  )

  res <- htmltools::tag(
      "calcite-stepper",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
