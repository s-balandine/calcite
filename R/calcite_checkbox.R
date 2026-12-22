#' Create a Checkbox component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute     |Description                                                                                                                                                              |Values                  |Reflects to Attribute |
#'  |:----------------|:-------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |checked          |checked       |When `true`, the component is checked.                                                                                                                                   |boolean                 |TRUE                  |
#'  |disabled         |disabled      |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                 |boolean                 |TRUE                  |
#'  |form             |form          |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                          |string &#124; undefined |TRUE                  |
#'  |indeterminate    |indeterminate |When `true`, the component is initially indeterminate, which is independent from its `checked` value.  The state is visual only, and can look different across browsers. |boolean                 |TRUE                  |
#'  |label            |label         |Specifies an accessible label for the component.                                                                                                                         |string &#124; undefined |FALSE                 |
#'  |labelText        |label-text    |Specifies the component's label text.                                                                                                                                    |string &#124; undefined |FALSE                 |
#'  |messageOverrides |NA            |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                               |Check API reference     |FALSE                 |
#'  |name             |name          |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                                       |string &#124; undefined |TRUE                  |
#'  |required         |required      |When `true` and the component resides in a form, the component must have a value in order for the form to submit.                                                        |boolean                 |TRUE                  |
#'  |scale            |scale         |Specifies the size of the component.                                                                                                                                     |Scale                   |TRUE                  |
#'  |status           |status        |Specifies the status of the input field, which determines message and icons.                                                                                             |Status                  |TRUE                  |
#'  |validity         |NA            |The component's current validation state.                                                                                                                                |ValidityState           |FALSE                 |
#'  |value            |value         |The component's value.                                                                                                                                                   |any                     |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                 |Description                                          |
#'  |:---------------------|:----------------------------------------------------|
#'  |calciteCheckboxChange |Fires when the component's `checked` status changes. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param checked When `true`, the component is checked.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param indeterminate When `true`, the component is initially indeterminate, which is independent from its `checked` value. The state is visual only, and can look different across browsers.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param required When `true` and the component resides in a form, the component must have a value in order for the form to submit.
#' @param scale Specifies the size of the component.
#' @param status Specifies the status of the input field, which determines message and icons.
#' @param validity The component's current validation state.
#' @param value The component's value.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/checkbox/)
#' @examples
#' calcite_checkbox(
#'   disabled = TRUE,
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_checkbox <- function(
  ...,
  id = NULL,
  checked = NULL,
  disabled = NULL,
  form = NULL,
  indeterminate = NULL,
  label = NULL,
  label_text = NULL,
  message_overrides = NULL,
  name = NULL,
  required = NULL,
  scale = NULL,
  status = NULL,
  validity = NULL,
  value = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(checked, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(form, null.ok = TRUE)
  checkmate::assertFlag(indeterminate, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertString(label_text, null.ok = TRUE)
  checkmate::assertString(name, null.ok = TRUE)
  checkmate::assertFlag(required, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    checked = checked,
    disabled = disabled,
    form = form,
    indeterminate = indeterminate,
    label = label,
    `label-text` = label_text,
    message_overrides = message_overrides,
    name = name,
    required = required,
    scale = scale,
    status = status,
    validity = validity,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-checkbox-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-checkbox.js"
  )

  res <- htmltools::tag(
      "calcite-checkbox",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
