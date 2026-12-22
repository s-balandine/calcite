#' Create a Combobox component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param allow_custom_values When `true`, allows entry of custom values, which are not in the original set of items.
#' @param clear_disabled When `true`, disables value-clearing.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param filtered_items The component's filtered items.
#' @param filter_props Specifies the properties to match against when filtering. If not set, all properties will be matched (`description`, `label`, `metadata`, `shortHeading`).
#' @param filter_text The component's filter input field text.
#' @param flip_placements Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.
#' @param form Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.
#' @param label Specifies an accessible label for the component.
#' @param label_text Specifies the component's label text.
#' @param max_items Specifies the maximum number of `calcite-combobox-item-group`s & `calcite-combobox-item`s (including nested children) to display before displaying a scrollbar.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param name Specifies the name of the component. Required to pass the component's `value` on form submission.
#' @param open When `true`, displays and positions the component.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placeholder Specifies the input's placeholder text.
#' @param placeholder_icon Specifies the input's placeholder icon.
#' @param placeholder_icon_flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the input's `placeholderIcon`.
#' @param placement Specifies the component's position relative to the `referenceElement`.
#' @param read_only When `true`, the component's value can be read, but controls are not accessible and the value cannot be modified.
#' @param required When `true` and the component resides in a form, the component must have a value in order for the form to submit.
#' @param scale Specifies the size of the component.
#' @param select_all_enabled When `true` and `selectionMode` is `"multiple"` or `"ancestors"`, displays a checkbox for selecting all `calcite-combobox-item`s.
#' @param selected_items The component's selected items.
#' @param selection_appearance Specifies the selection appearance. - `"icon"` displays a checkmark or dot. - `"highlight"` displays a background highlight.
#' @param selection_display When `selectionMode` is `"ancestors"` or `"multiple"`, specifies the display of multiple `calcite-combobox-item` selections. - `"all"` displays all selections with individual `calcite-chip`s. - `"fit"` displays individual `calcite-chip`s that scale to the component's size, including a non-closable `calcite-chip`, which provides the number of additional `calcite-combobox-item` selections not visually displayed. - `"single"` displays one `calcite-chip` with the total number of selections.
#' @param selection_mode Specifies the selection mode of the component. - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"single-persist"` allows one selection and prevents de-selection. - `"ancestors"` allows multiple selections, but shows ancestors of selected items as selected, with only deepest children shown in chips.
#' @param status Specifies the input field's status, which determines message and icons.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param validation_icon Specifies the validation icon to display under the component.
#' @param validation_message Specifies the validation message to display under the component.
#' @param validity The component's current validation state.
#' @param value The component's value(s) from the selected `calcite-combobox-item`(s).
#' @param label_content A slot for rendering content next to the component's `labelText`.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                   |Attribute                 |Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |Values                                   |Reflects to Attribute |
#'  |:----------------------|:-------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |allowCustomValues      |allow-custom-values       |When `true`, allows entry of custom values, which are not in the original set of items.                                                                                                                                                                                                                                                                                                                                                                                                                      |boolean &#124; undefined                 |TRUE                  |
#'  |clearDisabled          |clear-disabled            |When `true`, disables value-clearing.                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |boolean                                  |TRUE                  |
#'  |disabled               |disabled                  |When `true`, prevents interaction and decreases the component's opacity.                                                                                                                                                                                                                                                                                                                                                                                                                                     |boolean                                  |TRUE                  |
#'  |filteredItems          |NA                        |The component's filtered items.                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |Check API reference                      |FALSE                 |
#'  |filterProps            |NA                        |Specifies the properties to match against when filtering. If not set, all properties will be matched (`description`, `label`, `metadata`, `shortHeading`).                                                                                                                                                                                                                                                                                                                                                   |Check API reference                      |FALSE                 |
#'  |filterText             |filter-text               |The component's filter input field text.                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |string                                   |TRUE                  |
#'  |flipPlacements         |NA                        |Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.                                                                                                                                                                                                                                                                                                                                                               |Check API reference                      |FALSE                 |
#'  |form                   |form                      |Specifies the `id` of the component's associated form. When not set, the component is associated with its ancestor form element, if one exists.                                                                                                                                                                                                                                                                                                                                                              |string &#124; undefined                  |TRUE                  |
#'  |label                  |label                     |Specifies an accessible label for the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                             |string                                   |FALSE                 |
#'  |labelText              |label-text                |Specifies the component's label text.                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |string &#124; undefined                  |FALSE                 |
#'  |maxItems               |max-items                 |Specifies the maximum number of `calcite-combobox-item-group`s & `calcite-combobox-item`s (including nested children) to display before displaying a scrollbar.                                                                                                                                                                                                                                                                                                                                              |number                                   |TRUE                  |
#'  |messageOverrides       |NA                        |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                                                                                                                                                                                                   |Check API reference                      |FALSE                 |
#'  |name                   |name                      |Specifies the name of the component.  Required to pass the component's `value` on form submission.                                                                                                                                                                                                                                                                                                                                                                                                           |string &#124; undefined                  |TRUE                  |
#'  |open                   |open                      |When `true`, displays and positions the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                           |boolean                                  |TRUE                  |
#'  |overlayPositioning     |overlay-positioning       |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.                                                                                                                                                         |OverlayPositioning                       |TRUE                  |
#'  |placeholder            |placeholder               |Specifies the input's placeholder text.                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |string &#124; undefined                  |FALSE                 |
#'  |placeholderIcon        |placeholder-icon          |Specifies the input's placeholder icon.                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |IconName &#124; undefined                |TRUE                  |
#'  |placeholderIconFlipRtl |placeholder-icon-flip-rtl |When `true` and the element direction is right-to-left (`"rtl"`), flips the input's `placeholderIcon`.                                                                                                                                                                                                                                                                                                                                                                                                       |boolean                                  |TRUE                  |
#'  |placement              |placement                 |Specifies the component's position relative to the `referenceElement`.                                                                                                                                                                                                                                                                                                                                                                                                                                       |LogicalPlacement                         |TRUE                  |
#'  |readOnly               |read-only                 |When `true`, the component's value can be read, but controls are not accessible and the value cannot be modified.                                                                                                                                                                                                                                                                                                                                                                                            |boolean                                  |TRUE                  |
#'  |required               |required                  |When `true` and the component resides in a form, the component must have a value in order for the form to submit.                                                                                                                                                                                                                                                                                                                                                                                            |boolean                                  |TRUE                  |
#'  |scale                  |scale                     |Specifies the size of the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |Scale                                    |TRUE                  |
#'  |selectAllEnabled       |select-all-enabled        |When `true` and `selectionMode` is `"multiple"` or `"ancestors"`, displays a checkbox for selecting all `calcite-combobox-item`s.                                                                                                                                                                                                                                                                                                                                                                            |boolean                                  |TRUE                  |
#'  |selectedItems          |NA                        |The component's selected items.                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |Check API reference                      |FALSE                 |
#'  |selectionAppearance    |selection-appearance      |Specifies the selection appearance.  - `"icon"` displays a checkmark or dot. - `"highlight"` displays a background highlight.                                                                                                                                                                                                                                                                                                                                                                                |Check API reference                      |TRUE                  |
#'  |selectionDisplay       |selection-display         |When `selectionMode` is `"ancestors"` or `"multiple"`, specifies the display of multiple `calcite-combobox-item` selections.  - `"all"` displays all selections with individual `calcite-chip`s. - `"fit"` displays individual `calcite-chip`s that scale to the component's size, including a non-closable `calcite-chip`, which provides the number of additional `calcite-combobox-item` selections not visually displayed. - `"single"` displays one `calcite-chip` with the total number of selections. |SelectionDisplay                         |TRUE                  |
#'  |selectionMode          |selection-mode            |Specifies the selection mode of the component.  - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"single-persist"` allows one selection and prevents de-selection. - `"ancestors"` allows multiple selections, but shows ancestors of selected items as selected, with only deepest children shown in chips.                                                                                                                                                       |Check API reference                      |TRUE                  |
#'  |status                 |status                    |Specifies the input field's status, which determines message and icons.                                                                                                                                                                                                                                                                                                                                                                                                                                      |Status                                   |TRUE                  |
#'  |topLayerDisabled       |top-layer-disabled        |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                                                                                                                                                                             |boolean                                  |TRUE                  |
#'  |validationIcon         |validation-icon           |Specifies the validation icon to display under the component.                                                                                                                                                                                                                                                                                                                                                                                                                                                |IconName &#124; boolean &#124; undefined |TRUE                  |
#'  |validationMessage      |validation-message        |Specifies the validation message to display under the component.                                                                                                                                                                                                                                                                                                                                                                                                                                             |string &#124; undefined                  |FALSE                 |
#'  |validity               |NA                        |The component's current validation state.                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |ValidityState                            |FALSE                 |
#'  |value                  |value                     |The component's value(s) from the selected `calcite-combobox-item`(s).                                                                                                                                                                                                                                                                                                                                                                                                                                       |Check API reference                      |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                       |Description                                                                                              |
#'  |:---------------------------|:--------------------------------------------------------------------------------------------------------|
#'  |calciteComboboxBeforeClose  |Fires when the component is requested to be closed, and before the closing transition begins.            |
#'  |calciteComboboxBeforeOpen   |Fires when the component is added to the DOM but not rendered, and before the opening transition begins. |
#'  |calciteComboboxChange       |Fires when the selected item(s) changes.                                                                 |
#'  |calciteComboboxChipClose    |Fires when a selected item in the component is closed via its `calcite-chip`.                            |
#'  |calciteComboboxClose        |Fires when the component is closed and animation is complete.                                            |
#'  |calciteComboboxFilterChange |Fires when text is added to filter the options list.                                                     |
#'  |calciteComboboxOpen         |Fires when the component is open and animation is complete.                                              |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                       |
#'  |:-----------------|:-----------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-combobox-item`s.                       |
#'  |label-content     |A slot for rendering content next to the component's `labelText`. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/combobox/)
#'
#' @examples
#' calcite_combobox(
#'   disabled = TRUE,
#'   label = 'example',
#'   open = TRUE,
#'   scale = 'm',
#'   label_content = 'label-content content'
#' )
calcite_combobox <- function(
  ...,
  id = NULL,
  allow_custom_values = NULL,
  clear_disabled = NULL,
  disabled = NULL,
  filtered_items = NULL,
  filter_props = NULL,
  filter_text = NULL,
  flip_placements = NULL,
  form = NULL,
  label = NULL,
  label_text = NULL,
  max_items = NULL,
  message_overrides = NULL,
  name = NULL,
  open = NULL,
  overlay_positioning = NULL,
  placeholder = NULL,
  placeholder_icon = NULL,
  placeholder_icon_flip_rtl = NULL,
  placement = NULL,
  read_only = NULL,
  required = NULL,
  scale = NULL,
  select_all_enabled = NULL,
  selected_items = NULL,
  selection_appearance = NULL,
  selection_display = NULL,
  selection_mode = NULL,
  status = NULL,
  top_layer_disabled = NULL,
  validation_icon = NULL,
  validation_message = NULL,
  validity = NULL,
  value = NULL,
  label_content = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(allow_custom_values, null.ok = TRUE)
checkmate::assertFlag(clear_disabled, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(filter_text, null.ok = TRUE)
checkmate::assertString(form, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertString(label_text, null.ok = TRUE)
checkmate::assertNumber(max_items, null.ok = TRUE)
checkmate::assertString(name, null.ok = TRUE)
checkmate::assertFlag(open, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertString(placeholder, null.ok = TRUE)
checkmate::assertFlag(placeholder_icon_flip_rtl, null.ok = TRUE)
checkmate::assertChoice(placement, choices = c("top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end", "left", "right"), null.ok = TRUE)
checkmate::assertFlag(read_only, null.ok = TRUE)
checkmate::assertFlag(required, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(select_all_enabled, null.ok = TRUE)
checkmate::assertChoice(status, choices = c("invalid", "valid", "idle"), null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)
checkmate::assertString(validation_message, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `allow-custom-values` = allow_custom_values,
    `clear-disabled` = clear_disabled,
    disabled = disabled,
    filtered_items = filtered_items,
    filter_props = filter_props,
    `filter-text` = filter_text,
    flip_placements = flip_placements,
    form = form,
    label = label,
    `label-text` = label_text,
    `max-items` = max_items,
    message_overrides = message_overrides,
    name = name,
    open = open,
    `overlay-positioning` = overlay_positioning,
    placeholder = placeholder,
    `placeholder-icon` = placeholder_icon,
    `placeholder-icon-flip-rtl` = placeholder_icon_flip_rtl,
    placement = placement,
    `read-only` = read_only,
    required = required,
    scale = scale,
    `select-all-enabled` = select_all_enabled,
    selected_items = selected_items,
    `selection-appearance` = selection_appearance,
    `selection-display` = selection_display,
    `selection-mode` = selection_mode,
    status = status,
    `top-layer-disabled` = top_layer_disabled,
    `validation-icon` = validation_icon,
    `validation-message` = validation_message,
    validity = validity,
    value = value
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(label_content, "label-content")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-combobox-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-combobox.js"
  )

  res <- htmltools::tag(
      "calcite-combobox",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
