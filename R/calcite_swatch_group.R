#' Create a SwatchGroup component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param label Specifies an accessible label for the component.
#' @param scale Specifies the component's size. Child `calcite-swatch`s inherit the component's value.
#' @param selected_items Specifies the component's selected items.
#' @param selection_mode Specifies the selection mode of the component. - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"single-persist"` allows one selection and prevents de-selection. - `"none"` does not allow any selections.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name          |Attribute      |Description                                                                                                                                                                                                                                            |Values              |Reflects to Attribute |
#'  |:-------------|:--------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |disabled      |disabled       |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                                                                                               |boolean             |TRUE                  |
#'  |label         |label          |Specifies an accessible label for the component.                                                                                                                                                                                                       |string              |FALSE                 |
#'  |scale         |scale          |Specifies the component's size. Child `calcite-swatch`s inherit the component's value.                                                                                                                                                                 |Scale               |TRUE                  |
#'  |selectedItems |NA             |Specifies the component's selected items.                                                                                                                                                                                                              |Check API reference |FALSE                 |
#'  |selectionMode |selection-mode |Specifies the selection mode of the component.  - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"single-persist"` allows one selection and prevents de-selection. - `"none"` does not allow any selections. |Check API reference |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                    |Description                                   |
#'  |:------------------------|:---------------------------------------------|
#'  |calciteSwatchGroupSelect |Fires when the component's selection changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                      |
#'  |:-----------------|:------------------------------------------------|
#'  |Default (unnamed) |A slot for adding one or more `calcite-swatch`s. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/swatch-group/)
#'
#' @examples
#' calcite_swatch_group(
#'   disabled = TRUE,
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_swatch_group <- function(
  ...,
  id = NULL,
  disabled = NULL,
  label = NULL,
  scale = NULL,
  selected_items = NULL,
  selection_mode = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    disabled = disabled,
    label = label,
    scale = scale,
    selected_items = selected_items,
    `selection-mode` = selection_mode
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-swatch-group-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-swatch-group.js"
  )

  res <- htmltools::tag(
      "calcite-swatch-group",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
