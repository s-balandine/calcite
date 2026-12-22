#' Create a ListItemGroup component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param heading Specifies the heading text for the nested `calcite-list-item` rows.
#' @param scale Specifies the size of the component.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name     |Attribute |Description                                                                              |Values                  |Reflects to Attribute |
#'  |:--------|:---------|:----------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |disabled |disabled  |When `true`, interaction is prevented and the component is displayed with lower opacity. |boolean                 |TRUE                  |
#'  |heading  |heading   |Specifies the heading text for the nested `calcite-list-item` rows.                      |string &#124; undefined |TRUE                  |
#'  |scale    |scale     |Specifies the size of the component.                                                     |Scale                   |TRUE                  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                                   |
#'  |:-----------------|:-----------------------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-list-item` and `calcite-list-item-group` elements. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/list-item-group/)
#'
#' @examples
#' calcite_list_item_group(
#'   disabled = TRUE,
#'   heading = 'example',
#'   scale = 'm'
#' )
calcite_list_item_group <- function(
  ...,
  id = NULL,
  disabled = NULL,
  heading = NULL,
  scale = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(heading, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    disabled = disabled,
    heading = heading,
    scale = scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-list-item-group-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-list-item-group.js"
  )

  res <- htmltools::tag(
      "calcite-list-item-group",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
