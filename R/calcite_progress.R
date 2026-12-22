#' Create a Progress component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name     |Attribute |Description                                                                                          |Values                               |Reflects to Attribute |
#'  |:--------|:---------|:----------------------------------------------------------------------------------------------------|:------------------------------------|:---------------------|
#'  |label    |label     |Specifies an accessible label for the component.                                                     |string &#124; undefined              |FALSE                 |
#'  |reversed |reversed  |When `true` and type is `"indeterminate"`, reverses the animation direction.                         |boolean                              |TRUE                  |
#'  |text     |text      |Text that displays under the component's indicator.                                                  |string &#124; undefined              |FALSE                 |
#'  |type     |type      |Specifies the component type.  Use `"indeterminate"` if finding actual progress value is impossible. |"indeterminate" &#124; "determinate" |TRUE                  |
#'  |value    |value     |When `type` is `"determinate"`, specifies the component's value with a range of 0 to 100.            |number                               |FALSE                 |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param label Specifies an accessible label for the component.
#' @param reversed When `true` and type is `"indeterminate"`, reverses the animation direction.
#' @param text Text that displays under the component's indicator.
#' @param type Specifies the component type. Use `"indeterminate"` if finding actual progress value is impossible.
#' @param value When `type` is `"determinate"`, specifies the component's value with a range of 0 to 100.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/progress/)
#' @examples
#' calcite_progress(
#'   label = 'example'
#' )
calcite_progress <- function(
  ...,
  id = NULL,
  label = NULL,
  reversed = NULL,
  text = NULL,
  type = NULL,
  value = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(reversed, null.ok = TRUE)
  checkmate::assertString(text, null.ok = TRUE)
  checkmate::assertChoice(type, choices = c("indeterminate", "determinate"), null.ok = TRUE)
  checkmate::assertNumber(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    label = label,
    reversed = reversed,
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
    name = "calcite-progress-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-progress.js"
  )

  res <- htmltools::tag(
      "calcite-progress",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
