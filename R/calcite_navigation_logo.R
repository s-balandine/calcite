#' Create a NavigationLogo component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name         |Attribute     |Description                                                                                                                      |Values                        |Reflects to Attribute |
#'  |:------------|:-------------|:--------------------------------------------------------------------------------------------------------------------------------|:-----------------------------|:---------------------|
#'  |active       |active        |When `true`, the component is highlighted.                                                                                       |boolean                       |TRUE                  |
#'  |description  |description   |Specifies a description for the component. Displays below the `heading`.                                                         |string &#124; undefined       |FALSE                 |
#'  |heading      |heading       |Specifies the component's heading text.                                                                                          |string &#124; undefined       |FALSE                 |
#'  |headingLevel |heading-level |Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling. |HeadingLevel &#124; undefined |TRUE                  |
#'  |href         |href          |Specifies the URL destination of the component, which can be set as an absolute or relative path.                                |string &#124; undefined       |TRUE                  |
#'  |icon         |icon          |Specifies an icon to display.                                                                                                    |IconName &#124; undefined     |TRUE                  |
#'  |iconFlipRtl  |icon-flip-rtl |When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).                                     |boolean                       |TRUE                  |
#'  |label        |label         |Specifies an accessible label for the component.                                                                                 |string &#124; undefined       |FALSE                 |
#'  |rel          |rel           |Defines the relationship between the `href` value and the current document.                                                      |string &#124; undefined       |TRUE                  |
#'  |target       |target        |Specifies where to open the linked document defined in the `href` property.                                                      |string &#124; undefined       |TRUE                  |
#'  |thumbnail    |thumbnail     |Specifies the `src` to an image.                                                                                                 |string &#124; undefined       |FALSE                 |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param active When `true`, the component is highlighted.
#' @param description Specifies a description for the component. Displays below the `heading`.
#' @param heading Specifies the component's heading text.
#' @param heading_level Specifies the heading level number of the component's `heading` for proper document structure, without affecting visual styling.
#' @param href Specifies the URL destination of the component, which can be set as an absolute or relative path.
#' @param icon Specifies an icon to display.
#' @param icon_flip_rtl When `true`, the icon will be flipped when the element direction is right-to-left (`"rtl"`).
#' @param label Specifies an accessible label for the component.
#' @param rel Defines the relationship between the `href` value and the current document.
#' @param target Specifies where to open the linked document defined in the `href` property.
#' @param thumbnail Specifies the `src` to an image.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/navigation-logo/)
#' @examples
#' calcite_navigation_logo(
#'   description = 'example',
#'   heading = 'example',
#'   icon = 'example',
#'   label = 'example'
#' )
calcite_navigation_logo <- function(
  ...,
  id = NULL,
  active = NULL,
  description = NULL,
  heading = NULL,
  heading_level = NULL,
  href = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  label = NULL,
  rel = NULL,
  target = NULL,
  thumbnail = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(active, null.ok = TRUE)
  checkmate::assertString(description, null.ok = TRUE)
  checkmate::assertString(heading, null.ok = TRUE)
  checkmate::assertChoice(heading_level, choices = c("1", "2", "3", "4", "5", "6"), null.ok = TRUE)
  checkmate::assertString(href, null.ok = TRUE)
  checkmate::assertString(icon, null.ok = TRUE)
  checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertString(rel, null.ok = TRUE)
  checkmate::assertString(target, null.ok = TRUE)
  checkmate::assertString(thumbnail, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    active = active,
    description = description,
    heading = heading,
    `heading-level` = heading_level,
    href = href,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    label = label,
    rel = rel,
    target = target,
    thumbnail = thumbnail
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-navigation-logo-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-navigation-logo.js"
  )

  res <- htmltools::tag(
      "calcite-navigation-logo",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
