#' Create a Calcite Flow Component
#'
#' Flow is a container component that houses [calcite_flow_item()] components,
#' allowing users to navigate through a series of panels (e.g. a drill-down
#' experience). Only the selected flow item is displayed at a time.
#'
#' @param ... One or more [calcite_flow_item()] components
#' @param id Component ID (required for Shiny reactivity)
#'
#' @details
#' ## Selecting a flow item
#'
#' A flow displays **only** the flow item that has `selected = TRUE`; all other
#' items are hidden. If no item is selected, the flow automatically selects the
#' last item.
#'
#' To display a specific item, set it as selected from the server:
#'
#' ```r
#' update_calcite("my_flow_item", selected = TRUE)
#' ```
#'
#' ## Shiny Integration
#'
#' The flow tracks its child flow items. Use [update_calcite()] to change
#' flow item properties (e.g. `selected`, `closed`) from the server.
#'
#' **Update from server:**
#' ```r
#' update_calcite("my_flow_item", selected = TRUE)
#' ```
#'
#' @export
#' @return An object of class `calcite_component`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/flow/)
#' @examples
#' # Basic flow with two items
#' calcite_flow(
#'   calcite_flow_item(
#'     id = "item1",
#'     heading = "Item 1",
#'     description = "First panel",
#'     "Content 1"
#'   ),
#'   calcite_flow_item(
#'     id = "item2",
#'     heading = "Item 2",
#'     description = "Second panel",
#'     selected = TRUE,
#'     "Content 2"
#'   )
#' )
calcite_flow <- function(..., id = NULL) {
  attribs <- compact(list(id = id))
  attribs <- clean_attribs(attribs)

  # Custom binding for flow
  flow_binding <- htmltools::htmlDependency(
    name = "calcite-flow-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-flow.js"
  )

  res <- htmltools::tag(
    "calcite-flow",
    c(
      attribs,
      rlang::dots_list(...),
      list(calcite_dependency(), flow_binding)
    )
  )

  class(res) <- c("calcite_component", class(res))
  res
}