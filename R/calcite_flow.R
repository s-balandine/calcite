#' Create a Flow component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#'
#' @details
#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                              |
#'  |:-----------------|:--------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-flow-item`s to the component. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/flow/)
#'
#' @examples
#' calcite_flow()
calcite_flow <- function(
  ...,
  id = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-flow-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-flow.js"
  )

  res <- htmltools::tag(
      "calcite-flow",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
