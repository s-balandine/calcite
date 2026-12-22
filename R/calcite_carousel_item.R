#' Create a CarouselItem component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param label Specifies an accessible label for the component.
#' @param selected When `true`, the component is selected.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name     |Attribute |Description                                      |Values  |Reflects to Attribute |
#'  |:--------|:---------|:------------------------------------------------|:-------|:---------------------|
#'  |label    |label     |Specifies an accessible label for the component. |string  |FALSE                 |
#'  |selected |selected  |When `true`, the component is selected.          |boolean |TRUE                  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                |
#'  |:-----------------|:--------------------------|
#'  |Default (unnamed) |A slot for adding content. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/carousel-item/)
#'
#' @examples
#' calcite_carousel_item(
#'   label = 'example'
#' )
calcite_carousel_item <- function(
  ...,
  id = NULL,
  label = NULL,
  selected = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertFlag(selected, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    label = label,
    selected = selected
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-carousel-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-carousel-item.js"
  )

  res <- htmltools::tag(
      "calcite-carousel-item",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
