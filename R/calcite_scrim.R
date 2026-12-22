#' Create a Scrim component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param loading When `true`, a busy indicator is displayed.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute |Description                                                                                                                |Values              |Reflects to Attribute |
#'  |:----------------|:---------|:--------------------------------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |loading          |loading   |When `true`, a busy indicator is displayed.                                                                                |boolean             |TRUE                  |
#'  |messageOverrides |NA        |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference |FALSE                 |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                      |
#'  |:-----------------|:----------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding custom content, primarily loading information. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/scrim/)
#'
#' @examples
#' calcite_scrim()
calcite_scrim <- function(
  ...,
  id = NULL,
  loading = NULL,
  message_overrides = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(loading, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    loading = loading,
    message_overrides = message_overrides
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-scrim-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-scrim.js"
  )

  res <- htmltools::tag(
      "calcite-scrim",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
