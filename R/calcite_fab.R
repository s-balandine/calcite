#' Create a Fab component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name        |Attribute     |Description                                                                                     |Values                  |Reflects to Attribute |
#'  |:-----------|:-------------|:-----------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |appearance  |appearance    |Specifies the component's appearance style.                                                     |Check API reference     |TRUE                  |
#'  |disabled    |disabled      |When `true`, prevents interaction and decreases the component's opacity.                        |boolean                 |TRUE                  |
#'  |icon        |icon          |Specifies an icon to display.                                                                   |IconName                |TRUE                  |
#'  |iconFlipRtl |icon-flip-rtl |When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`. |boolean                 |TRUE                  |
#'  |kind        |kind          |Specifies the component's kind, which determines border and background styling.                 |Check API reference     |TRUE                  |
#'  |label       |label         |Specifies an accessible label for the component.                                                |string &#124; undefined |FALSE                 |
#'  |loading     |loading       |When `true`, a busy indicator is displayed.                                                     |boolean                 |TRUE                  |
#'  |scale       |scale         |Specifies the size of the component.                                                            |Scale                   |TRUE                  |
#'  |text        |text          |Specifies text to accompany the component's icon.                                               |string &#124; undefined |FALSE                 |
#'  |textEnabled |text-enabled  |When `true`, displays the `text` value in the component.                                        |boolean                 |TRUE                  |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param appearance Specifies the component's appearance style.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param icon Specifies an icon to display.
#' @param icon_flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`.
#' @param kind Specifies the component's kind, which determines border and background styling.
#' @param label Specifies an accessible label for the component.
#' @param loading When `true`, a busy indicator is displayed.
#' @param scale Specifies the size of the component.
#' @param text Specifies text to accompany the component's icon.
#' @param text_enabled When `true`, displays the `text` value in the component.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/fab/)
#' @examples
#' calcite_fab(
#'   disabled = TRUE,
#'   icon = 'example',
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_fab <- function(
  ...,
  id = NULL,
  appearance = NULL,
  disabled = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  kind = NULL,
  label = NULL,
  loading = NULL,
  scale = NULL,
  text = NULL,
  text_enabled = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(icon, null.ok = TRUE)
  checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(loading, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertString(text, null.ok = TRUE)
  checkmate::assertFlag(text_enabled, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    appearance = appearance,
    disabled = disabled,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    kind = kind,
    label = label,
    loading = loading,
    scale = scale,
    text = text,
    `text-enabled` = text_enabled
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-fab-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-fab.js"
  )

  res <- htmltools::tag(
      "calcite-fab",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
