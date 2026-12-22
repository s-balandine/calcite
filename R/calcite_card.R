#' Create a Card component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name              |Attribute          |Description                                                                                                                                                 |Values                  |Reflects to Attribute |
#'  |:-----------------|:------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |disabled          |disabled           |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                    |boolean                 |TRUE                  |
#'  |label             |label              |Specifies an accessible label for the component.                                                                                                            |string &#124; undefined |FALSE                 |
#'  |loading           |loading            |When `true`, a busy indicator is displayed.                                                                                                                 |boolean                 |TRUE                  |
#'  |messageOverrides  |NA                 |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                  |Check API reference     |FALSE                 |
#'  |scale             |scale              |Specifies the size of the component. When contained in a parent `calcite-card-group`, inherits the parent's `scale` value, but can be overridden if needed. |Scale                   |TRUE                  |
#'  |selectable        |selectable         |When `true`, the component is selectable.                                                                                                                   |boolean                 |TRUE                  |
#'  |selected          |selected           |When `true`, the component is selected.                                                                                                                     |boolean                 |TRUE                  |
#'  |thumbnailPosition |thumbnail-position |Sets the placement of the thumbnail defined in the `thumbnail` slot.                                                                                        |LogicalFlowPosition     |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event             |Description                                                                                                                                        |
#'  |:-----------------|:--------------------------------------------------------------------------------------------------------------------------------------------------|
#'  |calciteCardSelect |Fires when the deprecated `selectable` is true, or `selectionMode` set on parent `calcite-card-group` is not `none` and the component is selected. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                          |
#'  |:-----------------|:------------------------------------|
#'  |Default (unnamed) |A slot for adding content.           |
#'  |thumbnail         |A slot for adding a thumbnail.       |
#'  |heading           |A slot for adding a heading.         |
#'  |description       |A slot for adding a description.     |
#'  |footer-start      |A slot for adding a leading footer.  |
#'  |footer-end        |A slot for adding a trailing footer. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param label Specifies an accessible label for the component.
#' @param loading When `true`, a busy indicator is displayed.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param scale Specifies the size of the component. When contained in a parent `calcite-card-group`, inherits the parent's `scale` value, but can be overridden if needed.
#' @param selectable When `true`, the component is selectable.
#' @param selected When `true`, the component is selected.
#' @param thumbnail_position Sets the placement of the thumbnail defined in the `thumbnail` slot.
#' @param thumbnail A slot for adding a thumbnail.
#' @param heading A slot for adding a heading.
#' @param description A slot for adding a description.
#' @param footer_start A slot for adding a leading footer.
#' @param footer_end A slot for adding a trailing footer.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/card/)
#' @examples
#' calcite_card(
#'   disabled = TRUE,
#'   label = 'example',
#'   scale = 'm',
#'   thumbnail = 'thumbnail content',
#'   heading = 'heading content',
#'   description = 'description content',
#'   footer_start = 'footer-start content',
#'   footer_end = 'footer-end content'
#' )
calcite_card <- function(
  ...,
  id = NULL,
  disabled = NULL,
  label = NULL,
  loading = NULL,
  message_overrides = NULL,
  scale = NULL,
  selectable = NULL,
  selected = NULL,
  thumbnail_position = NULL,
  thumbnail = NULL,
  heading = NULL,
  description = NULL,
  footer_start = NULL,
  footer_end = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(loading, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertFlag(selectable, null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)
  checkmate::assertChoice(thumbnail_position, choices = c("inline-start", "inline-end", "block-start", "block-end"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    disabled = disabled,
    label = label,
    loading = loading,
    message_overrides = message_overrides,
    scale = scale,
    selectable = selectable,
    selected = selected,
    `thumbnail-position` = thumbnail_position
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(thumbnail, "thumbnail"),
    add_slot(heading, "heading"),
    add_slot(description, "description"),
    add_slot(footer_start, "footer-start"),
    add_slot(footer_end, "footer-end")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-card-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-card.js"
  )

  res <- htmltools::tag(
      "calcite-card",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
