#' Create a Navigation component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param label When `navigationAction` is `true`, specifies an accessible label for the `calcite-action`.
#' @param navigation_action When `true`, displays a `calcite-action` and emits a `calciteNavActionSelect` event on selection change.
#' @param scale Specifies the size of the component.
#' @param logo A slot for adding a `calcite-logo` component to the primary navigation level.
#' @param user A slot for adding a `calcite-user` component to the primary navigation level.
#' @param progress A slot for adding a `calcite-progress` component to the primary navigation level.
#' @param content_start A slot for adding a `calcite-menu`, `calcite-action`, or other interactive elements in the start position of any navigation level.
#' @param content_center A slot for adding a `calcite-menu`, `calcite-action`, or other interactive elements in the center position of the primary navigation level.
#' @param content_end A slot for adding a `calcite-menu`, `calcite-action`, or other interactive elements in the end position of any navigation level.
#' @param navigation_secondary A slot for adding a `calcite-navigation` component in the secondary navigation level. Components rendered here will not display `calcite-navigation-logo` or `calcite-navigation-user` components.
#' @param navigation_tertiary A slot for adding a `calcite-navigation` component in the tertiary navigation level. Components rendered here will not display `calcite-navigation-logo` or `calcite-navigation-user` components.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute         |Description                                                                                              |Values                  |Reflects to Attribute |
#'  |:----------------|:-----------------|:--------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |label            |label             |When `navigationAction` is `true`, specifies an accessible label for the `calcite-action`.               |string &#124; undefined |FALSE                 |
#'  |navigationAction |navigation-action |When `true`, displays a `calcite-action` and emits a `calciteNavActionSelect` event on selection change. |boolean                 |TRUE                  |
#'  |scale            |scale             |Specifies the size of the component.                                                                     |Scale                   |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                         |Description                                                                           |
#'  |:-----------------------------|:-------------------------------------------------------------------------------------|
#'  |calciteNavigationActionSelect |When `navigationAction` is `true`, emits when the displayed action selection changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot                 |Description                                                                                                                                                                                        |
#'  |:--------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
#'  |logo                 |A slot for adding a `calcite-logo` component to the primary navigation level.                                                                                                                      |
#'  |user                 |A slot for adding a `calcite-user` component to the primary navigation level.                                                                                                                      |
#'  |progress             |A slot for adding a `calcite-progress` component to the primary navigation level.                                                                                                                  |
#'  |navigation-action    |A slot for adding a `calcite-action` component to the primary navigation level.                                                                                                                    |
#'  |content-start        |A slot for adding a `calcite-menu`, `calcite-action`, or other interactive elements in the start position of any navigation level.                                                                 |
#'  |content-center       |A slot for adding a `calcite-menu`, `calcite-action`, or other interactive elements in the center position of the primary navigation level.                                                        |
#'  |content-end          |A slot for adding a `calcite-menu`, `calcite-action`, or other interactive elements in the end position of any navigation level.                                                                   |
#'  |navigation-secondary |A slot for adding a `calcite-navigation` component in the secondary navigation level. Components rendered here will not display `calcite-navigation-logo` or `calcite-navigation-user` components. |
#'  |navigation-tertiary  |A slot for adding a `calcite-navigation` component in the tertiary navigation level.  Components rendered here will not display `calcite-navigation-logo` or `calcite-navigation-user` components. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/navigation/)
#'
#' @examples
#' calcite_navigation(
#'   label = 'example',
#'   scale = 'm',
#'   logo = 'logo content',
#'   user = 'user content',
#'   progress = 'progress content',
#'   content_start = 'content-start content',
#'   content_center = 'content-center content',
#'   content_end = 'content-end content',
#'   navigation_secondary = 'navigation-secondary content',
#'   navigation_tertiary = 'navigation-tertiary content'
#' )
calcite_navigation <- function(
  ...,
  id = NULL,
  label = NULL,
  navigation_action = NULL,
  scale = NULL,
  logo = NULL,
  user = NULL,
  progress = NULL,
  content_start = NULL,
  content_center = NULL,
  content_end = NULL,
  navigation_secondary = NULL,
  navigation_tertiary = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertString(label, null.ok = TRUE)
checkmate::assertFlag(navigation_action, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    label = label,
    `navigation-action` = navigation_action,
    scale = scale
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(logo, "logo"),
    add_slot(user, "user"),
    add_slot(progress, "progress"),
    add_slot(content_start, "content-start"),
    add_slot(content_center, "content-center"),
    add_slot(content_end, "content-end"),
    add_slot(navigation_secondary, "navigation-secondary"),
    add_slot(navigation_tertiary, "navigation-tertiary")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-navigation-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-navigation.js"
  )

  res <- htmltools::tag(
      "calcite-navigation",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
