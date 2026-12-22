#' Create a Icon component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name      |Attribute  |Description                                                                                               |Values                    |Reflects to Attribute |
#'  |:---------|:----------|:---------------------------------------------------------------------------------------------------------|:-------------------------|:---------------------|
#'  |flipRtl   |flip-rtl   |When `true` and the element direction is right-to-left (`"rtl"`), flips the component's `icon`.           |boolean                   |TRUE                  |
#'  |icon      |icon       |Specifies an icon to display.                                                                             |IconName &#124; undefined |TRUE                  |
#'  |preload   |preload    |When `true`, preloads the `icon` data.                                                                    |boolean                   |TRUE                  |
#'  |scale     |scale      |Specifies the size of the component.                                                                      |Scale                     |TRUE                  |
#'  |textLabel |text-label |Specifies the component's accessible name.  It is recommended to set this value if your icon is semantic. |string &#124; undefined   |FALSE                 |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the component's `icon`.
#' @param icon Specifies an icon to display.
#' @param preload When `true`, preloads the `icon` data.
#' @param scale Specifies the size of the component.
#' @param text_label Specifies the component's accessible name. It is recommended to set this value if your icon is semantic.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/icon/)
#' @examples
#' calcite_icon(
#'   icon = 'example',
#'   scale = 'm'
#' )
calcite_icon <- function(
  ...,
  id = NULL,
  flip_rtl = NULL,
  icon = NULL,
  preload = NULL,
  scale = NULL,
  text_label = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(flip_rtl, null.ok = TRUE)
  checkmate::assertString(icon, null.ok = TRUE)
  checkmate::assertFlag(preload, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertString(text_label, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `flip-rtl` = flip_rtl,
    icon = icon,
    preload = preload,
    scale = scale,
    `text-label` = text_label
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-icon-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-icon.js"
  )

  res <- htmltools::tag(
      "calcite-icon",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
