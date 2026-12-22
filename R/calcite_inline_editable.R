#' Create a InlineEditable component
#'
#' in v5.2.0, removal target v7.0.0 - Use `calcite-input`, `calcite-input-number`, or `calcite-input-text` with built-in inline edit (`inline-edit` and `inline-edit="controls-disabled"` prop) instead.
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute       |Description                                                                                                                                                  |Values              |Reflects to Attribute |
#'  |:----------------|:---------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |afterConfirm     |NA              |Specifies a callback to be executed prior to disabling editing via the controls. When provided, the component's loading state will be handled automatically. |Check API reference |FALSE                 |
#'  |controls         |controls        |When `true` and `editingEnabled` is `true`, displays save and cancel controls.                                                                               |boolean             |TRUE                  |
#'  |disabled         |disabled        |When `true`, prevents interaction and decreases the component's opacity.                                                                                     |boolean             |TRUE                  |
#'  |editingEnabled   |editing-enabled |When `true`, inline editing is enabled.                                                                                                                      |boolean             |TRUE                  |
#'  |loading          |loading         |When `true`, a busy indicator is displayed.                                                                                                                  |boolean             |TRUE                  |
#'  |messageOverrides |NA              |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                   |Check API reference |FALSE                 |
#'  |scale            |scale           |Specifies the size of the component.                                                                                                                         |Scale               |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                            |Description                                                    |
#'  |:--------------------------------|:--------------------------------------------------------------|
#'  |calciteInlineEditableEditCancel  |Fires when the component's "cancel editing" button is pressed. |
#'  |calciteInlineEditableEditConfirm |Fires when the component's "confirm edits" button is pressed.  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                          |
#'  |:-----------------|:------------------------------------|
#'  |Default (unnamed) |A slot for adding a `calcite-input`. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param after_confirm Specifies a callback to be executed prior to disabling editing via the controls. When provided, the component's loading state will be handled automatically.
#' @param controls When `true` and `editingEnabled` is `true`, displays save and cancel controls.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param editing_enabled When `true`, inline editing is enabled.
#' @param loading When `true`, a busy indicator is displayed.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param scale Specifies the size of the component.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/inline-editable/)
#' @examples
#' calcite_inline_editable(
#'   disabled = TRUE,
#'   scale = 'm'
#' )
calcite_inline_editable <- function(
  ...,
  id = NULL,
  after_confirm = NULL,
  controls = NULL,
  disabled = NULL,
  editing_enabled = NULL,
  loading = NULL,
  message_overrides = NULL,
  scale = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(controls, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertFlag(editing_enabled, null.ok = TRUE)
  checkmate::assertFlag(loading, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    after_confirm = after_confirm,
    controls = controls,
    disabled = disabled,
    `editing-enabled` = editing_enabled,
    loading = loading,
    message_overrides = message_overrides,
    scale = scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-inline-editable-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-inline-editable.js"
  )

  res <- htmltools::tag(
      "calcite-inline-editable",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
