#' Create a Calcite list Item Component
#'
#' Creates an individual list item that can be used within a calcite-list.
#' list items can be expanded and collapsed to show or hide content.
#'
#' @param ... Child content for the list item (default slot)
#' @param id Component ID (required for Shiny reactivity)
#' @param label Label text for the list item (accessible name), displays above the description
#' @param description Description text displayed below the label
#' @param closable When TRUE, displays a close button in the component (default: FALSE)
#' @param closed When TRUE, hides the component (default: FALSE)
#' @param disabled When TRUE, interaction is prevented and the component is displayed with lower opacity (default: FALSE)
#' @param drag_disabled When TRUE, the item is not draggable (default: FALSE)
#' @param expanded When TRUE, expands the component and its contents (default: FALSE)
#' @param icon_start Icon to display at the start of the header
#' @param icon_end Icon to display at the end of the header
#' @param icon_flip_rtl Displays the icon_start and/or icon_end flipped when the element direction is RTL (default: FALSE)
#' @param selected When TRUE and the parent `calcite-list`'s selection_mode is "single", "single-persist", or "multiple", the component is selected (default: FALSE)
#' @param sort_handle_open When TRUE, displays and positions the sort handle (default: FALSE)
#' @param top_layer_disabled When TRUE and the component is open, disables top layer placement (default: FALSE)
#' @param unavailable When TRUE, the component's content displays as inactive (default: FALSE)
#' @param value The component's value
#' @param metadata Provides additional metadata to the component. Primary use is for a filter on the parent `calcite-list`
#' @param message_overrides Replace localized message strings with your own strings (named list)
#' @param actions_start Content for the actions-start slot
#' @param actions_end Content for the actions-end slot
#' @param content_start Content for the content-start slot
#' @param content Content for the default (centered) content slot
#' @param content_end Content for the content-end slot
#' @param content_bottom Content for the content-bottom slot
#'
#' @details
#' ## Shiny Integration
#'
#' The list item emits events when it's clicked, selected, expanded, or collapsed.
#'
#' **Available properties in `input$id`:**
#' - `$expanded` - Whether the item is currently expanded
#' - `$label` - The label text
#' - `$description` - The description text
#' - Other component properties
#'
#' **Events:**
#' - `input$<id>_click` - Fires when the list item is clicked
#' - `input$<id>_select` - Fires when the list item is selected
#' - `input$<id>_expand` - Fires when the list item is expanded
#' - `input$<id>_collapse` - Fires when the list item is collapsed
#' - `input$<id>_close` - Fires when the close button is clicked
#' - `input$<id>_toggle` - Fires when the open button is clicked
#' - `input$<id>_sort_handle_before_open` - Fires before the sort handle opens
#' - `input$<id>_sort_handle_open` - Fires when the sort handle is open
#' - `input$<id>_sort_handle_before_close` - Fires before the sort handle closes
#' - `input$<id>_sort_handle_close` - Fires when the sort handle is closed
#'
#' **Basic usage:**
#' ```r
#' calcite_list_item(
#'   id = "item1",
#'   label = "Watercraft",
#'   description = "Yachts, boats, and dinghies",
#'   icon_start = "embark",
#'   # Item content...
#' )
#'
#' # In server
#' observeEvent(input$item1$expanded, {
#'   if (input$item1$expanded) {
#'     message("Item was expanded")
#'   } else {
#'     message("Item was collapsed")
#'   }
#' })
#' ```
#'
#' @export
#' @return An object of class `calcite_component`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/list-item/)
#' @examples
#' # Basic list item
#' calcite_list_item(
#'   id = 'watercraft',
#'   label = 'Watercraft',
#'   description = 'Yachts, boats, and dinghies',
#'   icon_start = 'embark',
#'   'Content goes here...'
#' )
calcite_list_item <- function(
  ...,
  id = NULL,
  label = NULL,
  description = NULL,
  closable = NULL,
  closed = NULL,
  disabled = NULL,
  drag_disabled = NULL,
  expanded = NULL,
  icon_start = NULL,
  icon_end = NULL,
  icon_flip_rtl = NULL,
  selected = NULL,
  sort_handle_open = NULL,
  top_layer_disabled = NULL,
  unavailable = NULL,
  value = NULL,
  metadata = NULL,
  message_overrides = NULL,
  actions_start = NULL,
  actions_end = NULL,
  content = NULL,
  content_start = NULL,
  content_end = NULL,
  content_bottom = NULL
) {
  # Validate icon_flip_rtl if provided
  if (!is.null(icon_flip_rtl)) {
    icon_flip_rtl <- rlang::arg_match(icon_flip_rtl, c('start', 'end', 'both'))
  }

  # Build attributes list
  attribs <- compact(list(
    id = id,
    label = label,
    description = description,
    closable = closable,
    closed = closed,
    disabled = disabled,
    `drag-disabled` = drag_disabled,
    expanded = expanded,
    `icon-start` = icon_start,
    `icon-end` = icon_end,
    `icon-flip-rtl` = icon_flip_rtl,
    selected = selected,
    `sort-handle-open` = sort_handle_open,
    `top-layer-disabled` = top_layer_disabled,
    unavailable = unavailable,
    value = value,
    metadata = metadata,
    `message-overrides` = message_overrides
  ))

  # Combine with dots (child content)
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(
    attribs,
    attribs_extra[!names(attribs_extra) %in% names(attribs)]
  )

  attribs <- clean_attribs(attribs)

  # Collect all slot content
  slot_content <- c(
    add_slot(actions_start, 'actions-start'),
    add_slot(actions_end, 'actions-end'),
    add_slot(content_start, 'content-start'),
    add_slot(content, 'content'),
    add_slot(content_end, 'content-end'),
    add_slot(content_bottom, 'content-bottom')
  )

  # Remove NULLs
  slot_content <- Filter(Negate(is.null), slot_content)

  # Custom binding for list-item
  list_item_binding <- htmltools::htmlDependency(
    name = 'calcite-list-item-binding',
    version = calcite_version(),
    src = c(file = system.file('www', package = 'calcite')),
    script = 'calcite-list-item.js'
  )

  res <- htmltools::tag(
    'calcite-list-item',
    c(
      attribs,
      slot_content,
      list(calcite_dependency(), list_item_binding)
    )
  )

  class(res) <- c('calcite_component', class(res))
  res
}
