#' Create a Link component
#'
#' 
#'
#' Any attributes placed on <calcite-link> component will propagate to the rendered child  Passing a 'href' allows the component to behave like a link  It is the consumers responsibility to add aria information, rel, target, for links, and any link attributes for form submission
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param download When specified, prompts the user to save the linked URL instead of navigating to it. Can be used with or without a value: Without a value, the browser will suggest a filename/extension.
#' @param href Specifies the URL of the linked resource, which can be set as an absolute or relative path.
#' @param icon_end Specifies an icon to display at the end of the component.
#' @param icon_flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the component's `iconStart` and/or `iconEnd`.
#' @param icon_start Specifies an icon to display at the start of the component.
#' @param rel Specifies the relationship to the linked resource defined in `href`.
#' @param target Specifies the frame or window to open the linked resource.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name        |Attribute     |Description                                                                                                                                                                               |Values                       |Reflects to Attribute |
#'  |:-----------|:-------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------|:---------------------|
#'  |disabled    |disabled      |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                  |boolean                      |TRUE                  |
#'  |download    |download      |When specified, prompts the user to save the linked URL instead of navigating to it. Can be used with or without a value: Without a value, the browser will suggest a filename/extension. |string &#124; boolean        |TRUE                  |
#'  |href        |href          |Specifies the URL of the linked resource, which can be set as an absolute or relative path.                                                                                               |string &#124; undefined      |TRUE                  |
#'  |iconEnd     |icon-end      |Specifies an icon to display at the end of the component.                                                                                                                                 |IconName &#124; undefined    |TRUE                  |
#'  |iconFlipRtl |icon-flip-rtl |When `true` and the element direction is right-to-left (`"rtl"`), flips the component's `iconStart` and/or `iconEnd`.                                                                     |FlipContext &#124; undefined |TRUE                  |
#'  |iconStart   |icon-start    |Specifies an icon to display at the start of the component.                                                                                                                               |IconName &#124; undefined    |TRUE                  |
#'  |rel         |rel           |Specifies the relationship to the linked resource defined in `href`.                                                                                                                      |string &#124; undefined      |FALSE                 |
#'  |target      |target        |Specifies the frame or window to open the linked resource.                                                                                                                                |string &#124; undefined      |FALSE                 |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description             |
#'  |:-----------------|:-----------------------|
#'  |Default (unnamed) |A slot for adding text. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/link/)
#'
#' @examples
#' calcite_link(
#'   disabled = TRUE
#' )
calcite_link <- function(
  ...,
  id = NULL,
  disabled = NULL,
  download = NULL,
  href = NULL,
  icon_end = NULL,
  icon_flip_rtl = NULL,
  icon_start = NULL,
  rel = NULL,
  target = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(href, null.ok = TRUE)
checkmate::assertChoice(icon_flip_rtl, choices = c("both", "start", "end"), null.ok = TRUE)
checkmate::assertString(rel, null.ok = TRUE)
checkmate::assertString(target, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    disabled = disabled,
    download = download,
    href = href,
    `icon-end` = icon_end,
    `icon-flip-rtl` = icon_flip_rtl,
    `icon-start` = icon_start,
    rel = rel,
    target = target
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-link-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-link.js"
  )

  res <- htmltools::tag(
      "calcite-link",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
