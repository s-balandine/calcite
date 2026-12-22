#' Create a Menu component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param label Specifies an accessible label for the component.
#' @param layout Specifies the layout of the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param scale Specifies the size of the component.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute |Description                                                                                                                |Values              |Reflects to Attribute |
#'  |:----------------|:---------|:--------------------------------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |label            |label     |Specifies an accessible label for the component.                                                                           |string              |FALSE                 |
#'  |layout           |layout    |Specifies the layout of the component.                                                                                     |Layout              |TRUE                  |
#'  |messageOverrides |NA        |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference |FALSE                 |
#'  |scale            |scale     |Specifies the size of the component.                                                                                       |Scale               |TRUE                  |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/menu/)
#'
#' @examples
#' calcite_menu(
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_menu <- function(
  ...,
  id = NULL,
  label = NULL,
  layout = NULL,
  message_overrides = NULL,
  scale = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertChoice(layout, choices = c("inline", "grid", "horizontal", "vertical"), null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    label = label,
    layout = layout,
    message_overrides = message_overrides,
    scale = scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-menu-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-menu.js"
  )

  res <- htmltools::tag(
      "calcite-menu",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
