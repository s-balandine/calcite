#' Create a TabNav component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param position Specifies the position of `calcite-tab-nav` and `calcite-tab-title` components in relation to, and is inherited from the parent `calcite-tabs`.
#' @param selected_title Specifies the component's selected `calcite-tab-title`.
#' @param storage_id Specifies the name when saving selected `calcite-tab` data to `localStorage`.
#' @param sync_id Specifies text to update multiple components to keep in sync if one changes.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute  |Description                                                                                                                                     |Values                  |Reflects to Attribute |
#'  |:----------------|:----------|:-----------------------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |messageOverrides |NA         |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                      |Check API reference     |FALSE                 |
#'  |position         |position   |Specifies the position of `calcite-tab-nav` and `calcite-tab-title` components in relation to, and is inherited from the parent `calcite-tabs`. |TabPosition             |FALSE                 |
#'  |selectedTitle    |NA         |Specifies the component's selected `calcite-tab-title`.                                                                                         |TabTitle &#124; null    |FALSE                 |
#'  |storageId        |storage-id |Specifies the name when saving selected `calcite-tab` data to `localStorage`.                                                                   |string &#124; undefined |TRUE                  |
#'  |syncId           |sync-id    |Specifies text to update multiple components to keep in sync if one changes.                                                                    |string &#124; undefined |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event            |Description                                    |
#'  |:----------------|:----------------------------------------------|
#'  |calciteTabChange |Emits when the selected `calcite-tab` changes. |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                             |
#'  |:-----------------|:---------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-tab-title`s. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/tab-nav/)
#'
#' @examples
#' calcite_tab_nav()
calcite_tab_nav <- function(
  ...,
  id = NULL,
  message_overrides = NULL,
  position = NULL,
  selected_title = NULL,
  storage_id = NULL,
  sync_id = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertChoice(position, choices = c("top", "bottom"), null.ok = TRUE)
checkmate::assertString(storage_id, null.ok = TRUE)
checkmate::assertString(sync_id, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    message_overrides = message_overrides,
    position = position,
    selected_title = selected_title,
    `storage-id` = storage_id,
    `sync-id` = sync_id
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-tab-nav-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-tab-nav.js"
  )

  res <- htmltools::tag(
      "calcite-tab-nav",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
