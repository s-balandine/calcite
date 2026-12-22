#' Create a AutocompleteItem component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name        |Attribute     |Description                                                                                                                                                                                                                                                        |Values                       |Reflects to Attribute |
#'  |:-----------|:-------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------|:---------------------|
#'  |description |description   |Specifies a description for the component. Displays below the `label`.                                                                                                                                                                                             |string &#124; undefined      |FALSE                 |
#'  |disabled    |disabled      |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                                                                                                           |boolean                      |TRUE                  |
#'  |heading     |heading       |Specifies the component's heading text.                                                                                                                                                                                                                            |string                       |FALSE                 |
#'  |iconEnd     |icon-end      |Specifies an icon to display at the end of the component.                                                                                                                                                                                                          |IconName &#124; undefined    |TRUE                  |
#'  |iconFlipRtl |icon-flip-rtl |Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).                                                                                                                                                        |FlipContext &#124; undefined |TRUE                  |
#'  |iconStart   |icon-start    |Specifies an icon to display at the start of the component.                                                                                                                                                                                                        |IconName &#124; undefined    |TRUE                  |
#'  |label       |label         |Specifies an accessible label for the component.                                                                                                                                                                                                                   |string &#124; undefined      |FALSE                 |
#'  |selected    |selected      |When `true`, the component is selected. The parent `calcite-autocomplete` synchronizes this property with its non-empty `value`; declarative selection is preserved when no initial value is provided, but is cleared when a controlled value is explicitly reset. |boolean                      |TRUE                  |
#'  |value       |value         |Specifies the component's value.                                                                                                                                                                                                                                   |string                       |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                         |Description                        |
#'  |:-----------------------------|:----------------------------------|
#'  |calciteAutocompleteItemSelect |Fires when selection is requested. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot          |Description                                                                |
#'  |:-------------|:--------------------------------------------------------------------------|
#'  |content-end   |A slot for adding non-actionable elements after content of the component.  |
#'  |content-start |A slot for adding non-actionable elements before content of the component. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param description Specifies a description for the component. Displays below the `label`.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param heading Specifies the component's heading text.
#' @param icon_end Specifies an icon to display at the end of the component.
#' @param icon_flip_rtl Displays the `iconStart` and/or `iconEnd` as flipped when the element direction is right-to-left (`"rtl"`).
#' @param icon_start Specifies an icon to display at the start of the component.
#' @param label Specifies an accessible label for the component.
#' @param selected When `true`, the component is selected. The parent `calcite-autocomplete` synchronizes this property with its non-empty `value`; declarative selection is preserved when no initial value is provided...
#' @param value Specifies the component's value.
#' @param content_end A slot for adding non-actionable elements after content of the component.
#' @param content_start A slot for adding non-actionable elements before content of the component.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/autocomplete-item/)
#' @examples
#' calcite_autocomplete_item(
#'   description = 'example',
#'   disabled = TRUE,
#'   heading = 'example',
#'   label = 'example',
#'   content_end = 'content-end content',
#'   content_start = 'content-start content'
#' )
calcite_autocomplete_item <- function(
  ...,
  id = NULL,
  description = NULL,
  disabled = NULL,
  heading = NULL,
  icon_end = NULL,
  icon_flip_rtl = NULL,
  icon_start = NULL,
  label = NULL,
  selected = NULL,
  value = NULL,
  content_end = NULL,
  content_start = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertString(description, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(heading, null.ok = TRUE)
  checkmate::assertString(icon_end, null.ok = TRUE)
  checkmate::assertChoice(icon_flip_rtl, choices = c("both", "start", "end"), null.ok = TRUE)
  checkmate::assertString(icon_start, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)
  checkmate::assertString(value, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    description = description,
    disabled = disabled,
    heading = heading,
    `icon-end` = icon_end,
    `icon-flip-rtl` = icon_flip_rtl,
    `icon-start` = icon_start,
    label = label,
    selected = selected,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(content_end, "content-end"),
    add_slot(content_start, "content-start")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-autocomplete-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-autocomplete-item.js"
  )

  res <- htmltools::tag(
      "calcite-autocomplete-item",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
