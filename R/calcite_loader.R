#' Create a Loader component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param inline When `true`, the component displays smaller.
#' @param label Specifies an accessible label for the component.
#' @param scale Specifies the size of the component.
#' @param text When not `inline`, displays text under the component's indicator.
#' @param type Specifies the component type. Use `"indeterminate"` if finding actual progress value is impossible. Otherwise, use `"determinate"` to have the value indicate the progress or `"determinate-value"` to have the value label displayed along the progress.
#' @param value The component's value. Valid only for `"determinate"` indicators. Percent complete of 100.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name   |Attribute |Description                                                                                                                                                                                                                                                |Values                                                          |Reflects to Attribute |
#'  |:------|:---------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:---------------------------------------------------------------|:---------------------|
#'  |inline |inline    |When `true`, the component displays smaller.                                                                                                                                                                                                               |boolean                                                         |TRUE                  |
#'  |label  |label     |Specifies an accessible label for the component.                                                                                                                                                                                                           |string                                                          |FALSE                 |
#'  |scale  |scale     |Specifies the size of the component.                                                                                                                                                                                                                       |Scale                                                           |TRUE                  |
#'  |text   |text      |When not `inline`, displays text under the component's indicator.                                                                                                                                                                                          |string                                                          |FALSE                 |
#'  |type   |type      |Specifies the component type.  Use `"indeterminate"` if finding actual progress value is impossible. Otherwise, use `"determinate"` to have the value indicate the progress or `"determinate-value"` to have the value label displayed along the progress. |"indeterminate" &#124; "determinate" &#124; "determinate-value" |TRUE                  |
#'  |value  |value     |The component's value. Valid only for `"determinate"` indicators. Percent complete of 100.                                                                                                                                                                 |number                                                          |FALSE                 |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/loader/)
#'
#' @examples
#' calcite_loader(
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_loader <- function(
  ...,
  id = NULL,
  inline = NULL,
  label = NULL,
  scale = NULL,
  text = NULL,
  type = NULL,
  value = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(inline, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertString(text, null.ok = TRUE)
checkmate::assertChoice(type, choices = c("indeterminate", "determinate", "determinate-value"), null.ok = TRUE)
checkmate::assertNumber(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    inline = inline,
    label = label,
    scale = scale,
    text = text,
    type = type,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-loader-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-loader.js"
  )

  res <- htmltools::tag(
      "calcite-loader",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
