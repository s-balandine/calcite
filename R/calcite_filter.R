#' Create a Filter component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param filtered_items The component's resulting items after filtering.
#' @param filter_props When `value` is an object, specifies the properties to match against when filtering. If not set, all properties will be matched.
#' @param items Specifies the items to filter. The component uses the values as the starting point, and returns items that contain the string entered in the input, using a partial match and recursive search. This property is needed to conduct filtering.
#' @param label Specifies an accessible label for the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param placeholder Specifies the component's input placeholder text.
#' @param scale Specifies the size of the component.
#' @param value The component's value.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute   |Description                                                                                                                                                                                                                                     |Values                  |Reflects to Attribute |
#'  |:----------------|:-----------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |disabled         |disabled    |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                                                                        |boolean                 |TRUE                  |
#'  |filteredItems    |NA          |The component's resulting items after filtering.                                                                                                                                                                                                |Check API reference     |FALSE                 |
#'  |filterProps      |NA          |When `value` is an object, specifies the properties to match against when filtering. If not set, all properties will be matched.                                                                                                                |Check API reference     |FALSE                 |
#'  |items            |NA          |Specifies the items to filter. The component uses the values as the starting point, and returns items  that contain the string entered in the input, using a partial match and recursive search.  This property is needed to conduct filtering. |Check API reference     |FALSE                 |
#'  |label            |label       |Specifies an accessible label for the component.                                                                                                                                                                                                |string &#124; undefined |FALSE                 |
#'  |messageOverrides |NA          |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                      |Check API reference     |FALSE                 |
#'  |placeholder      |placeholder |Specifies the component's input placeholder text.                                                                                                                                                                                               |string &#124; undefined |FALSE                 |
#'  |scale            |scale       |Specifies the size of the component.                                                                                                                                                                                                            |Scale                   |TRUE                  |
#'  |value            |value       |The component's value.                                                                                                                                                                                                                          |string                  |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event               |Description                         |
#'  |:-------------------|:-----------------------------------|
#'  |calciteFilterChange |Fires when the filter text changes. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/filter/)
#'
#' @examples
#' calcite_filter(
#'   disabled = TRUE,
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_filter <- function(
  ...,
  id = NULL,
  disabled = NULL,
  filtered_items = NULL,
  filter_props = NULL,
  items = NULL,
  label = NULL,
  message_overrides = NULL,
  placeholder = NULL,
  scale = NULL,
  value = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertString(placeholder, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertString(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    disabled = disabled,
    filtered_items = filtered_items,
    filter_props = filter_props,
    items = items,
    label = label,
    message_overrides = message_overrides,
    placeholder = placeholder,
    scale = scale,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-filter-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-filter.js"
  )

  res <- htmltools::tag(
      "calcite-filter",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
