#' Create a Calcite Flow Item Component
#'
#' Flow items are panels used within a [calcite_flow()] container. They can
#' include a heading, description, back button, close button, and slots for
#' actions and footer content.
#'
#' @param ... Child content for the flow item (default slot)
#' @param id Component ID (required for Shiny reactivity)
#' @param heading Heading text for the flow item
#' @param description Description text displayed in the header
#' @param closable Whether to display a close button in the header (default: FALSE)
#' @param closed Whether the component is hidden (default: FALSE)
#' @param collapsed Whether the content area is hidden (default: FALSE)
#' @param collapse_direction Direction of the collapse icon: "down" or "up" (default: "down")
#' @param collapsible Whether the component can be collapsed (default: FALSE)
#' @param disabled Whether interaction is prevented (default: FALSE)
#' @param heading_level Semantic heading level (1-6) for accessibility
#' @param icon Icon to display in the header
#' @param icon_flip_rtl Flip icon in RTL languages (default: FALSE)
#' @param loading Whether to display a busy indicator (default: FALSE)
#' @param menu_open Whether the header menu actions are open (default: FALSE)
#' @param message_overrides Override individual strings used by the component
#' @param overlay_positioning Positioning type for overlaid content: "absolute" or "fixed" (default: "absolute")
#' @param scale Size of the component: "s" (small), "m" (medium), or "l" (large)
#' @param selected Whether the component is displayed within a parent flow (default: FALSE).
#'   Set this to `TRUE` (e.g. via [update_calcite()]) to show an item — a flow
#'   only displays the item that is selected.
#' @param top_layer_disabled Disables top layer placement (default: FALSE)
#' @param action_bar Content for the action-bar slot (typically [calcite_action_bar()])
#' @param alerts Content for the alerts slot (typically [calcite_alert()] components)
#' @param content_bottom Content below the main slot and above the footer
#' @param content_top Content above the main slot and below the action-bar
#' @param header_top Content for the header-top slot (above header actions and content)
#' @param header_actions_start Actions or content at the start of the header
#' @param header_actions_end Actions or content at the end of the header
#' @param header_content Custom content for the header
#' @param header_menu_actions Overflow menu with actions (typically in [calcite_dropdown()])
#' @param heading_slot Content for the heading slot (takes precedence over `heading`)
#' @param description_slot Content for the description slot (takes precedence over `description`)
#' @param fab Floating action button (typically [calcite_fab()])
#' @param footer Custom content for the footer (don't use with footer_start/footer_end)
#' @param footer_start Leading footer content (don't use with footer slot)
#' @param footer_end Trailing footer content (don't use with footer slot)
#'
#' @details
#' ## Shiny Integration
#'
#' The flow item emits events when its back, close, collapse, expand, or toggle
#' buttons are used, or when its content is scrolled.
#'
#' **Available properties in `input$id`:**
#' - `$closed` - Whether the component is hidden
#' - `$collapsed` - Whether the content area is collapsed
#' - `$heading` - The heading text
#' - `$selected` - Whether the item is selected in its parent flow
#' - Other component properties
#'
#' The back button of a flow item is managed by the parent [calcite_flow()]:
#' it is shown automatically on the currently selected item when it is not the
#' first one, and clicking it selects the previous item.
#'
#' **Events:**
#' - `calciteFlowItemBack` - Fires when the back button is clicked
#' - `calciteFlowItemClose` - Fires when the close button is clicked
#' - `calciteFlowItemCollapse` - Fires when the content area is collapsed
#' - `calciteFlowItemExpand` - Fires when the content area is expanded
#' - `calciteFlowItemScroll` - Fires when the content is scrolled
#' - `calciteFlowItemToggle` - Fires when the collapse button is clicked
#'
#' @export
#' @return An object of class `calcite_component`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/flow-item/)
#' @examples
#' # Basic flow item
#' calcite_flow(
#'   calcite_flow_item(
#'     id = "item1",
#'     heading = "Item 1",
#'     description = "First panel",
#'     selected = TRUE,
#'     "Item content goes here..."
#'   )
#' )
calcite_flow_item <- function(
  ...,
  id = NULL,
  heading = NULL,
  description = NULL,
  closable = NULL,
  closed = NULL,
  collapsed = NULL,
  collapse_direction = NULL,
  collapsible = NULL,
  disabled = NULL,
  heading_level = NULL,
  icon = NULL,
  icon_flip_rtl = NULL,
  loading = NULL,
  menu_open = NULL,
  message_overrides = NULL,
  overlay_positioning = NULL,
  scale = NULL,
  selected = NULL,
  top_layer_disabled = NULL,
  action_bar = NULL,
  alerts = NULL,
  content_bottom = NULL,
  content_top = NULL,
  header_top = NULL,
  header_actions_start = NULL,
  header_actions_end = NULL,
  header_content = NULL,
  header_menu_actions = NULL,
  heading_slot = NULL,
  description_slot = NULL,
  fab = NULL,
  footer = NULL,
  footer_start = NULL,
  footer_end = NULL
) {
  # Validate collapse_direction if provided
  if (!is.null(collapse_direction)) {
    collapse_direction <- rlang::arg_match(collapse_direction, c("down", "up"))
  }

  # Validate heading_level if provided
  if (!is.null(heading_level)) {
    heading_level <- rlang::arg_match(
      as.character(heading_level),
      as.character(1:6)
    )
  }

  # Validate overlay_positioning if provided
  if (!is.null(overlay_positioning)) {
    overlay_positioning <- rlang::arg_match(
      overlay_positioning,
      c("absolute", "fixed")
    )
  }

  # Validate scale if provided
  if (!is.null(scale)) {
    scale <- rlang::arg_match(scale, c("s", "m", "l"))
  }

  # Build attributes list
  attribs <- compact(list(
    id = id,
    heading = heading,
    description = description,
    closable = closable,
    closed = closed,
    collapsed = collapsed,
    `collapse-direction` = collapse_direction,
    collapsible = collapsible,
    disabled = disabled,
    `heading-level` = heading_level,
    icon = icon,
    `icon-flip-rtl` = icon_flip_rtl,
    loading = loading,
    `menu-open` = menu_open,
    `overlay-positioning` = overlay_positioning,
    scale = scale,
    selected = selected,
    `top-layer-disabled` = top_layer_disabled
  ))

  attribs <- clean_attribs(attribs)

  # Collect all slot content
  slot_content <- c(
    add_slot(action_bar, "action-bar"),
    add_slot(alerts, "alerts"),
    add_slot(content_bottom, "content-bottom"),
    add_slot(content_top, "content-top"),
    add_slot(header_top, "header-top"),
    add_slot(header_actions_start, "header-actions-start"),
    add_slot(header_actions_end, "header-actions-end"),
    add_slot(header_content, "header-content"),
    add_slot(header_menu_actions, "header-menu-actions"),
    add_slot(heading_slot, "heading"),
    add_slot(description_slot, "description"),
    add_slot(fab, "fab"),
    add_slot(footer, "footer"),
    add_slot(footer_start, "footer-start"),
    add_slot(footer_end, "footer-end")
  )

  # Remove NULLs
  slot_content <- Filter(Negate(is.null), slot_content)

  # Custom binding for flow-item
  flow_item_binding <- htmltools::htmlDependency(
    name = "calcite-flow-item-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-flow-item.js"
  )

  res <- htmltools::tag(
    "calcite-flow-item",
    c(
      attribs,
      slot_content,
      rlang::dots_list(...),
      list(calcite_dependency(), flow_item_binding)
    )
  )

  class(res) <- c("calcite_component", class(res))
  res
}