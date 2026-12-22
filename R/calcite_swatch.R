#' Create a Swatch component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name     |Attribute |Description                                                                                                                           |Values                  |Reflects to Attribute |
#'  |:--------|:---------|:-------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |color    |color     |Specifies the component's color                                                                                                       |string &#124; undefined |FALSE                 |
#'  |disabled |disabled  |When `true`, interaction is prevented and the component is displayed with lower opacity.                                              |boolean                 |TRUE                  |
#'  |label    |label     |Specifies an accessible label for the component.                                                                                      |string                  |FALSE                 |
#'  |scale    |scale     |Specifies the component's size. When contained in a parent `calcite-swatch-group`, the component inherits the parent's `scale` value. |Scale                   |TRUE                  |
#'  |selected |selected  |When `true`, the component is selected.                                                                                               |boolean                 |TRUE                  |
#'  |value    |value     |The component's value.                                                                                                                |any                     |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event               |Description                                             |
#'  |:-------------------|:-------------------------------------------------------|
#'  |calciteSwatchSelect |Fires when the selected state of the component changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot  |Description                            |
#'  |:-----|:--------------------------------------|
#'  |image |A slot for adding an image or pattern. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param color Specifies the component's color
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param label Specifies an accessible label for the component.
#' @param scale Specifies the component's size. When contained in a parent `calcite-swatch-group`, the component inherits the parent's `scale` value.
#' @param selected When `true`, the component is selected.
#' @param value The component's value.
#' @param image A slot for adding an image or pattern.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/swatch/)
#' @examples
#' calcite_swatch(
#'   disabled = TRUE,
#'   label = 'example',
#'   scale = 'm',
#'   image = 'image content'
#' )
calcite_swatch <- function(
  ...,
  id = NULL,
  color = NULL,
  disabled = NULL,
  label = NULL,
  scale = NULL,
  selected = NULL,
  value = NULL,
  image = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertString(color, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    color = color,
    disabled = disabled,
    label = label,
    scale = scale,
    selected = selected,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(image, "image")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-swatch-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-swatch.js"
  )

  res <- htmltools::tag(
      "calcite-swatch",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
