#' Create a Tab component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param selected When `true`, the component is selected. Only one tab can be selected within the `calcite-tabs` parent.
#' @param tab Specifies a unique name for the component. When specified, use the same value on the `calcite-tab-title`.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name     |Attribute |Description                                                                                                |Values                  |Reflects to Attribute |
#'  |:--------|:---------|:----------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |selected |selected  |When `true`, the component is selected.  Only one tab can be selected within the `calcite-tabs` parent.    |boolean                 |TRUE                  |
#'  |tab      |tab       |Specifies a unique name for the component.  When specified, use the same value on the `calcite-tab-title`. |string &#124; undefined |TRUE                  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                       |
#'  |:-----------------|:---------------------------------|
#'  |Default (unnamed) |A slot for adding custom content. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/tab/)
#'
#' @examples
#' calcite_tab()
calcite_tab <- function(
  ...,
  id = NULL,
  selected = NULL,
  tab = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(selected, null.ok = TRUE)
checkmate::assertString(tab, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    selected = selected,
    tab = tab
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-tab-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-tab.js"
  )

  res <- htmltools::tag(
      "calcite-tab",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
