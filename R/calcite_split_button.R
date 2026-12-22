#' Create a SplitButton component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param appearance Specifies the appearance style of the component.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param download Prompts the user to save the linked URL instead of navigating to it. Can be used with or without a value: Without a value, the browser will suggest a filename/extension.
#' @param dropdown_icon_type Specifies the icon used for the dropdown menu.
#' @param dropdown_label Accessible name for the dropdown menu.
#' @param flip_placements Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.
#' @param href Specifies the URL of the linked resource, which can be set as an absolute or relative path.
#' @param kind Specifies the kind of the component, which will apply to border and background, if applicable.
#' @param loading When `true`, a busy indicator is displayed on the primary button.
#' @param overlay_positioning Specifies the type of positioning to use for overlaid content. - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout. - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`.
#' @param placement Determines where the component will be positioned relative to the container element.
#' @param primary_icon_end Specifies an icon to display at the end of the primary button.
#' @param primary_icon_flip_rtl Displays the `primaryIconStart` and/or `primaryIconEnd` as flipped when the element direction is right-to-left (`"rtl"`).
#' @param primary_icon_start Specifies an icon to display at the start of the primary button.
#' @param primary_label Specifies an accessible name for the primary button.
#' @param primary_text Specifies the text displayed in the primary button.
#' @param rel Defines the relationship between the `href` value and the current document.
#' @param scale Specifies the component's size.
#' @param target Specifies where to open the linked document defined in the `href` property.
#' @param top_layer_disabled When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.
#' @param width Specifies the width of the component. [Deprecated] The `"half"` value is deprecated in v3.0.0, removal target v6.0.0 - use `"full"` instead.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute             |Description                                                                                                                                                                                                                                                                                                                                          |Values                       |Reflects to Attribute |
#'  |:------------------|:---------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------|:---------------------|
#'  |appearance         |appearance            |Specifies the appearance style of the component.                                                                                                                                                                                                                                                                                                     |Check API reference          |TRUE                  |
#'  |disabled           |disabled              |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                                                                                                                                                                                             |boolean                      |TRUE                  |
#'  |download           |download              |Prompts the user to save the linked URL instead of navigating to it. Can be used with or without a value: Without a value, the browser will suggest a filename/extension.                                                                                                                                                                            |string &#124; boolean        |TRUE                  |
#'  |dropdownIconType   |dropdown-icon-type    |Specifies the icon used for the dropdown menu.                                                                                                                                                                                                                                                                                                       |DropdownIconType             |TRUE                  |
#'  |dropdownLabel      |dropdown-label        |Accessible name for the dropdown menu.                                                                                                                                                                                                                                                                                                               |string &#124; undefined      |TRUE                  |
#'  |flipPlacements     |NA                    |Specifies the component's fallback `placement` for slotted content when its initial or specified `placement` has insufficient space available.                                                                                                                                                                                                       |Check API reference          |FALSE                 |
#'  |href               |href                  |Specifies the URL of the linked resource, which can be set as an absolute or relative path.                                                                                                                                                                                                                                                          |string &#124; undefined      |TRUE                  |
#'  |kind               |kind                  |Specifies the kind of the component, which will apply to border and background, if applicable.                                                                                                                                                                                                                                                       |Check API reference          |TRUE                  |
#'  |loading            |loading               |When `true`, a busy indicator is displayed on the primary button.                                                                                                                                                                                                                                                                                    |boolean                      |TRUE                  |
#'  |overlayPositioning |overlay-positioning   |Specifies the type of positioning to use for overlaid content.  - `"absolute"` works for most cases - positioning the component inside of overflowing parent containers, which affects the container's layout.  - `"fixed"` is used to escape an overflowing parent container, or when the reference element's `position` CSS property is `"fixed"`. |OverlayPositioning           |TRUE                  |
#'  |placement          |placement             |Determines where the component will be positioned relative to the container element.                                                                                                                                                                                                                                                                 |LogicalPlacement             |TRUE                  |
#'  |primaryIconEnd     |primary-icon-end      |Specifies an icon to display at the end of the primary button.                                                                                                                                                                                                                                                                                       |IconName &#124; undefined    |TRUE                  |
#'  |primaryIconFlipRtl |primary-icon-flip-rtl |Displays the `primaryIconStart` and/or `primaryIconEnd` as flipped when the element direction is right-to-left (`"rtl"`).                                                                                                                                                                                                                            |FlipContext &#124; undefined |TRUE                  |
#'  |primaryIconStart   |primary-icon-start    |Specifies an icon to display at the start of the primary button.                                                                                                                                                                                                                                                                                     |IconName &#124; undefined    |TRUE                  |
#'  |primaryLabel       |primary-label         |Specifies an accessible name for the primary button.                                                                                                                                                                                                                                                                                                 |string &#124; undefined      |TRUE                  |
#'  |primaryText        |primary-text          |Specifies the text displayed in the primary button.                                                                                                                                                                                                                                                                                                  |string &#124; undefined      |TRUE                  |
#'  |rel                |rel                   |Defines the relationship between the `href` value and the current document.                                                                                                                                                                                                                                                                          |string &#124; undefined      |TRUE                  |
#'  |scale              |scale                 |Specifies the component's size.                                                                                                                                                                                                                                                                                                                      |Scale                        |TRUE                  |
#'  |target             |target                |Specifies where to open the linked document defined in the `href` property.                                                                                                                                                                                                                                                                          |string &#124; undefined      |TRUE                  |
#'  |topLayerDisabled   |top-layer-disabled    |When `true` and the component is `open`, disables top layer placement. Only set this if you need complex z-index control or if top layer placement causes conflicts with third-party components.                                                                                                                                                     |boolean                      |TRUE                  |
#'  |width              |width                 |Check API reference                                                                                                                                                                                                                                                                                                                                  |Check API reference          |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                            |Description                               |
#'  |:--------------------------------|:-----------------------------------------|
#'  |calciteSplitButtonPrimaryClick   |Fires when the primary button is clicked. |
#'  |calciteSplitButtonSecondaryClick |Fires when the dropdown menu is clicked.  |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                   |
#'  |:-----------------|:---------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-dropdown` content. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/split-button/)
#'
#' @examples
#' calcite_split_button(
#'   disabled = TRUE,
#'   scale = 'm'
#' )
calcite_split_button <- function(
  ...,
  id = NULL,
  appearance = NULL,
  disabled = NULL,
  download = NULL,
  dropdown_icon_type = NULL,
  dropdown_label = NULL,
  flip_placements = NULL,
  href = NULL,
  kind = NULL,
  loading = NULL,
  overlay_positioning = NULL,
  placement = NULL,
  primary_icon_end = NULL,
  primary_icon_flip_rtl = NULL,
  primary_icon_start = NULL,
  primary_label = NULL,
  primary_text = NULL,
  rel = NULL,
  scale = NULL,
  target = NULL,
  top_layer_disabled = NULL,
  width = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(disabled, null.ok = TRUE)
checkmate::assertString(dropdown_label, null.ok = TRUE)
checkmate::assertString(href, null.ok = TRUE)
checkmate::assertFlag(loading, null.ok = TRUE)
checkmate::assertChoice(overlay_positioning, choices = c("absolute", "fixed"), null.ok = TRUE)
checkmate::assertChoice(placement, choices = c("top", "top-start", "top-end", "bottom", "bottom-start", "bottom-end", "left", "right"), null.ok = TRUE)
checkmate::assertChoice(primary_icon_flip_rtl, choices = c("both", "start", "end"), null.ok = TRUE)
checkmate::assertString(primary_label, null.ok = TRUE)
checkmate::assertString(primary_text, null.ok = TRUE)
checkmate::assertString(rel, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertString(target, null.ok = TRUE)
checkmate::assertFlag(top_layer_disabled, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    appearance = appearance,
    disabled = disabled,
    download = download,
    `dropdown-icon-type` = dropdown_icon_type,
    `dropdown-label` = dropdown_label,
    flip_placements = flip_placements,
    href = href,
    kind = kind,
    loading = loading,
    `overlay-positioning` = overlay_positioning,
    placement = placement,
    `primary-icon-end` = primary_icon_end,
    `primary-icon-flip-rtl` = primary_icon_flip_rtl,
    `primary-icon-start` = primary_icon_start,
    `primary-label` = primary_label,
    `primary-text` = primary_text,
    rel = rel,
    scale = scale,
    target = target,
    `top-layer-disabled` = top_layer_disabled,
    width = width
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-split-button-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-split-button.js"
  )

  res <- htmltools::tag(
      "calcite-split-button",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
