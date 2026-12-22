#' Create a ComboboxItem component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name           |Attribute       |Description                                                                                                                                                                 |Values                    |Reflects to Attribute |
#'  |:--------------|:---------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-------------------------|:---------------------|
#'  |active         |active          |When `true`, the component is active.                                                                                                                                       |boolean                   |TRUE                  |
#'  |ancestors      |NA              |Specifies the parent and grandparent `calcite-combobox-item`s, which are set on `calcite-combobox`.                                                                         |Check API reference       |FALSE                 |
#'  |description    |description     |Specifies a description for the component. Displays below the `heading`.                                                                                                    |string &#124; undefined   |FALSE                 |
#'  |disabled       |disabled        |When `true`, prevents interaction and decreases the component's opacity.                                                                                                    |boolean                   |TRUE                  |
#'  |filterDisabled |filter-disabled |When `true`, omits the component from the `calcite-combobox` filtered search results.                                                                                       |boolean                   |TRUE                  |
#'  |guid           |guid            |The `id` attribute of the component. When omitted, a globally unique identifier is used.                                                                                    |string                    |TRUE                  |
#'  |heading        |heading         |Specifies the component's heading text.                                                                                                                                     |string                    |FALSE                 |
#'  |icon           |icon            |Specifies an icon to display.                                                                                                                                               |IconName &#124; undefined |TRUE                  |
#'  |iconFlipRtl    |icon-flip-rtl   |When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`.                                                                             |boolean                   |TRUE                  |
#'  |label          |label           |Specifies an accessible label for the component.                                                                                                                            |any                       |FALSE                 |
#'  |metadata       |NA              |Specifies additional metadata to the component for use in filtering.                                                                                                        |Check API reference       |FALSE                 |
#'  |selected       |selected        |When `true`, the component is selected.                                                                                                                                     |boolean                   |TRUE                  |
#'  |shortHeading   |short-heading   |Specifies the component's short heading.  When provided, the short heading will be displayed in the component's selection.  It is recommended to use 5 characters or fewer. |string &#124; undefined   |FALSE                 |
#'  |value          |value           |The component's value. Falls back to `heading` if not provided.                                                                                                             |any                       |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                     |Description                                             |
#'  |:-------------------------|:-------------------------------------------------------|
#'  |calciteComboboxItemChange |Fires whenever the component is selected or unselected. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                               |
#'  |:-----------------|:-------------------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding nested `calcite-combobox-item`s.                        |
#'  |content-end       |A slot for adding non-actionable elements after the component's content.  |
#'  |content-start     |A slot for adding non-actionable elements before the component's content. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param active When `true`, the component is active.
#' @param ancestors Specifies the parent and grandparent `calcite-combobox-item`s, which are set on `calcite-combobox`.
#' @param description Specifies a description for the component. Displays below the `heading`.
#' @param disabled When `true`, prevents interaction and decreases the component's opacity.
#' @param filter_disabled When `true`, omits the component from the `calcite-combobox` filtered search results.
#' @param guid The `id` attribute of the component. When omitted, a globally unique identifier is used.
#' @param heading Specifies the component's heading text.
#' @param icon Specifies an icon to display.
#' @param icon_flip_rtl When `true` and the element direction is right-to-left (`"rtl"`), flips the component`s `icon`.
#' @param label Specifies an accessible label for the component.
#' @param metadata Specifies additional metadata to the component for use in filtering.
#' @param selected When `true`, the component is selected.
#' @param short_heading Specifies the component's short heading. When provided, the short heading will be displayed in the component's selection. It is recommended to use 5 characters or fewer.
#' @param value The component's value. Falls back to `heading` if not provided.
#' @param content_end A slot for adding non-actionable elements after the component's content.
#' @param content_start A slot for adding non-actionable elements before the component's content.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/combobox-item/)
#' @examples
#' calcite_combobox_item(
#'   description = 'example',
#'   disabled = TRUE,
#'   heading = 'example',
#'   icon = 'example',
#'   content_end = 'content-end content',
#'   content_start = 'content-start content'
#' )
calcite_combobox_item <- function(
  ...,
  id = NULL,
  active = NULL,
  ancestors = NULL,
  description = NULL,
  disabled = NULL,
  filter_disabled = NULL,
  guid = NULL,
  heading = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  label = NULL,
  metadata = NULL,
  selected = NULL,
  short_heading = NULL,
  value = NULL,
  content_end = NULL,
  content_start = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(active, null.ok = TRUE)
  checkmate::assertString(description, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertFlag(filter_disabled, null.ok = TRUE)
  checkmate::assertString(guid, null.ok = TRUE)
  checkmate::assertString(heading, null.ok = TRUE)
  checkmate::assertString(icon, null.ok = TRUE)
  checkmate::assertFlag(icon_flip_rtl, null.ok = TRUE)
  checkmate::assertFlag(selected, null.ok = TRUE)
  checkmate::assertString(short_heading, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    active = active,
    ancestors = ancestors,
    description = description,
    disabled = disabled,
    `filter-disabled` = filter_disabled,
    guid = guid,
    heading = heading,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    label = label,
    metadata = metadata,
    selected = selected,
    `short-heading` = short_heading,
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
    name = "calcite-combobox-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-combobox-item.js"
  )

  res <- htmltools::tag(
      "calcite-combobox-item",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
