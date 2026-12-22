#' Create a Carousel component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name               |Attribute           |Description                                                                                                                                                                      |Values              |Reflects to Attribute |
#'  |:------------------|:-------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:-------------------|:---------------------|
#'  |arrowType          |arrow-type          |Specifies how and if the "previous" and "next" arrows are displayed.                                                                                                             |ArrowType           |TRUE                  |
#'  |autoplay           |autoplay            |When `true`, the carousel will autoplay and controls will be displayed. When "paused" at time of initialization, the carousel will not autoplay, but controls will be displayed. |AutoplayType        |TRUE                  |
#'  |autoplayDuration   |autoplay-duration   |When `autoplay` is `true`, specifies in milliseconds the length of time to display each Carousel Item.                                                                           |number              |TRUE                  |
#'  |controlOverlay     |control-overlay     |Specifies if the component's controls are positioned absolutely on top of slotted Carousel Items.                                                                                |boolean             |TRUE                  |
#'  |disabled           |disabled            |When `true`, interaction is prevented and the component is displayed with lower opacity.                                                                                         |boolean             |TRUE                  |
#'  |label              |label               |Specifies an accessible label for the component.                                                                                                                                 |string              |FALSE                 |
#'  |messageOverrides   |NA                  |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                       |Check API reference |FALSE                 |
#'  |paginationDisabled |pagination-disabled |When `true`, the component's pagination controls are hidden.                                                                                                                     |boolean             |FALSE                 |
#'  |paginationPosition |pagination-position |Specifies the position of the component's pagination controls.                                                                                                                   |PaginationPosition  |TRUE                  |
#'  |selectedItem       |NA                  |The component's selected `calcite-carousel-item`.                                                                                                                                |CarouselItem        |FALSE                 |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                 |Description                                                                                                                                        |
#'  |:---------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------|
#'  |calciteCarouselChange |Fires when the selected `calcite-carousel-item` changes.                                                                                           |
#'  |calciteCarouselPause  |Fires when the carousel autoplay state pauses due to a user hovering over the component or focusing on the component or slotted content            |
#'  |calciteCarouselPlay   |Fires when the carousel autoplay is invoked by the user.                                                                                           |
#'  |calciteCarouselResume |Fires when the carousel autoplay state resumes due to a user no longer hovering over the component or focusing on the component or slotted content |
#'  |calciteCarouselStop   |Fires when the carousel autoplay state is stopped by a user.                                                                                       |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                 |
#'  |:-----------------|:-------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-carousel-item`s. |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param arrow_type Specifies how and if the "previous" and "next" arrows are displayed.
#' @param autoplay When `true`, the carousel will autoplay and controls will be displayed. When "paused" at time of initialization, the carousel will not autoplay, but controls will be displayed.
#' @param autoplay_duration When `autoplay` is `true`, specifies in milliseconds the length of time to display each Carousel Item.
#' @param control_overlay Specifies if the component's controls are positioned absolutely on top of slotted Carousel Items.
#' @param disabled When `true`, interaction is prevented and the component is displayed with lower opacity.
#' @param label Specifies an accessible label for the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param pagination_disabled When `true`, the component's pagination controls are hidden.
#' @param pagination_position Specifies the position of the component's pagination controls.
#' @param selected_item The component's selected `calcite-carousel-item`.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/carousel/)
#' @examples
#' calcite_carousel(
#'   disabled = TRUE,
#'   label = 'example'
#' )
calcite_carousel <- function(
  ...,
  id = NULL,
  arrow_type = NULL,
  autoplay = NULL,
  autoplay_duration = NULL,
  control_overlay = NULL,
  disabled = NULL,
  label = NULL,
  message_overrides = NULL,
  pagination_disabled = NULL,
  pagination_position = NULL,
  selected_item = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertChoice(arrow_type, choices = c("full", "partial", "none"), null.ok = TRUE)
  checkmate::assertChoice(autoplay, choices = c("on", "off", "paused"), null.ok = TRUE)
  checkmate::assertNumber(autoplay_duration, null.ok = TRUE)
  checkmate::assertFlag(control_overlay, null.ok = TRUE)
  checkmate::assertFlag(disabled, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(pagination_disabled, null.ok = TRUE)
  checkmate::assertChoice(pagination_position, choices = c("top", "bottom"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `arrow-type` = arrow_type,
    autoplay = autoplay,
    `autoplay-duration` = autoplay_duration,
    `control-overlay` = control_overlay,
    disabled = disabled,
    label = label,
    message_overrides = message_overrides,
    `pagination-disabled` = pagination_disabled,
    `pagination-position` = pagination_position,
    selected_item = selected_item
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-carousel-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-carousel.js"
  )

  res <- htmltools::tag(
      "calcite-carousel",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
