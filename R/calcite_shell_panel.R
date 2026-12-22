#' Create a ShellPanel component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param collapsed When `true`, hides the component's content area.
#' @param display_mode Specifies the component's display mode. - `"dock"` displays at full height adjacent to center content. - `"overlay"` displays at full height on top of center content. - `"float-content"` does not display at full height with content separately detached from `calcite-action-bar` on top of center content. - `"float-all"` detaches the `calcite-panel` and `calcite-action-bar` on top of center content. - `"float"` does not display at full height with content separately detached from `calcite-action-bar` on top of center content. [Deprecated] in v2.11.0, removal target v6.0.0 - use `"float-content"` instead.
#' @param height Specifies the component's height.
#' @param height_scale When `layout` is `horizontal`, specifies the component's maximum height.
#' @param layout Specifies the component's direction.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param position Specifies the component's position. Will be flipped when the element direction is right-to-left (`"rtl"`).
#' @param resizable When `true` and `displayMode` is `"dock"` or `"overlay"`, the component's content area is resizable.
#' @param shell_sizing_data_provider Component property.
#' @param width Specifies the component's width.
#' @param width_scale When `layout` is `vertical`, specifies the component's width.
#' @param action_bar A slot for adding a `calcite-action-bar` to the component.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name                    |Attribute    |Description                                                                                                                |Values                                   |Reflects to Attribute |
#'  |:-----------------------|:------------|:--------------------------------------------------------------------------------------------------------------------------|:----------------------------------------|:---------------------|
#'  |collapsed               |collapsed    |When `true`, hides the component's content area.                                                                           |boolean                                  |TRUE                  |
#'  |displayMode             |display-mode |Check API reference                                                                                                        |DisplayMode                              |TRUE                  |
#'  |height                  |height       |Specifies the component's height.                                                                                          |Height &#124; undefined                  |TRUE                  |
#'  |heightScale             |height-scale |When `layout` is `horizontal`, specifies the component's maximum height.                                                   |Scale &#124; undefined                   |TRUE                  |
#'  |layout                  |layout       |Specifies the component's direction.                                                                                       |Check API reference                      |TRUE                  |
#'  |messageOverrides        |NA           |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._ |Check API reference                      |FALSE                 |
#'  |position                |position     |Specifies the component's position. Will be flipped when the element direction is right-to-left (`"rtl"`).                 |Check API reference                      |TRUE                  |
#'  |resizable               |resizable    |When `true` and `displayMode` is `"dock"` or `"overlay"`, the component's content area is resizable.                       |boolean                                  |TRUE                  |
#'  |shellSizingDataProvider |NA           |                                                                                                                           |ShellSizingDataProvider &#124; undefined |FALSE                 |
#'  |width                   |width        |Specifies the component's width.                                                                                           |Check API reference                      |TRUE                  |
#'  |widthScale              |width-scale  |When `layout` is `vertical`, specifies the component's width.                                                              |Scale                                    |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                     |Description                                           |
#'  |:-------------------------|:-----------------------------------------------------|
#'  |calciteShellPanelCollapse |Fires when the component's content area is collapsed. |
#'  |calciteShellPanelExpand   |Fires when the component's content area is expanded.  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                |
#'  |:-----------------|:----------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding custom content.                          |
#'  |action-bar        |A slot for adding a `calcite-action-bar` to the component. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/shell-panel/)
#'
#' @examples
#' calcite_shell_panel(
#'   action_bar = 'action-bar content'
#' )
calcite_shell_panel <- function(
  ...,
  id = NULL,
  collapsed = NULL,
  display_mode = NULL,
  height = NULL,
  height_scale = NULL,
  layout = NULL,
  message_overrides = NULL,
  position = NULL,
  resizable = NULL,
  shell_sizing_data_provider = NULL,
  width = NULL,
  width_scale = NULL,
  action_bar = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(collapsed, null.ok = TRUE)
checkmate::assertChoice(display_mode, choices = c("float", "overlay", "dock"), null.ok = TRUE)
checkmate::assertChoice(height_scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(resizable, null.ok = TRUE)
checkmate::assertChoice(width_scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    collapsed = collapsed,
    `display-mode` = display_mode,
    height = height,
    `height-scale` = height_scale,
    layout = layout,
    message_overrides = message_overrides,
    position = position,
    resizable = resizable,
    shell_sizing_data_provider = shell_sizing_data_provider,
    width = width,
    `width-scale` = width_scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(action_bar, "action-bar")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-shell-panel-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-shell-panel.js"
  )

  res <- htmltools::tag(
      "calcite-shell-panel",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
