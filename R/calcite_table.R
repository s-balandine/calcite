#' Create a Table component
#'
#' 
#'
#' 
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @param id Component ID (required for Shiny reactivity)
#' @param bordered When `true`, displays borders between `calcite-table-rows`.
#' @param caption Specifies an accessible title for the component.
#' @param current_page Sets/gets the current page
#' @param group_separator When `true`, number values are displayed with a group separator corresponding to the language and country format.
#' @param interaction_mode When `"interactive"`, allows focus and keyboard navigation of `table-header`s and `table-cell`s. When `"static"`, prevents focus and keyboard navigation of `table-header`s and `table-cell`s when assistive technologies are not active. Selection affordances and slotted content within `table-cell`s remain focusable.
#' @param layout Specifies the layout of the component.
#' @param message_overrides Replace localized message strings with your own strings. _**Note**: Individual message keys may change between releases._
#' @param numbered When `true`, displays the position of the row in numeric form.
#' @param numbering_system Specifies the Unicode numeral system used by the component for localization.
#' @param page_size Specifies the page size of the component. When present, renders `calcite-pagination`.
#' @param scale Specifies the component's size.
#' @param selected_items Specifies the component's selected items.
#' @param selection_display When `selectionMode` is `"single"` or `"multiple"`, specifies the display of the selection interface. When `selectionMode` is `"none"`, content slotted in the `selection-actions` slot will not be displayed.
#' @param selection_mode Specifies the selection mode of the component. - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"none"` does not allow any selections.
#' @param sticky_header When `true`, displays the component's `table-header` slot as sticky while the component remains in view.
#' @param striped When `true`, displays striped styling on the component's `calcite-table-rows`.
#' @param table_header A slot for adding `calcite-table-row` elements containing `calcite-table-header` elements.
#' @param table_footer A slot for adding `calcite-table-row` elements containing `calcite-table-cell` and/or `calcite-table-header` elements.
#' @param selection_actions A slot for adding `calcite-actions` or other elements to display when `selectionMode` is not `"none"` and `selectionDisplay` is not `"none"`.
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name             |Attribute         |Description                                                                                                                                                                                                                                                                                                                 |Values                           |Reflects to Attribute |
#'  |:----------------|:-----------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|:--------------------------------|:---------------------|
#'  |bordered         |bordered          |When `true`, displays borders between `calcite-table-rows`.                                                                                                                                                                                                                                                                 |boolean                          |TRUE                  |
#'  |caption          |caption           |Specifies an accessible title for the component.                                                                                                                                                                                                                                                                            |string                           |FALSE                 |
#'  |currentPage      |current-page      |Sets/gets the current page                                                                                                                                                                                                                                                                                                  |number                           |TRUE                  |
#'  |groupSeparator   |group-separator   |When `true`, number values are displayed with a group separator corresponding to the language and country format.                                                                                                                                                                                                           |boolean                          |TRUE                  |
#'  |interactionMode  |interaction-mode  |When `"interactive"`, allows focus and keyboard navigation of `table-header`s and `table-cell`s.  When `"static"`, prevents focus and keyboard navigation of `table-header`s and `table-cell`s when assistive technologies are not active. Selection affordances and slotted content within `table-cell`s remain focusable. |TableInteractionMode             |TRUE                  |
#'  |layout           |layout            |Specifies the layout of the component.                                                                                                                                                                                                                                                                                      |TableLayout                      |TRUE                  |
#'  |messageOverrides |NA                |Replace localized message strings with your own strings.  _**Note**: Individual message keys may change between releases._                                                                                                                                                                                                  |Check API reference              |FALSE                 |
#'  |numbered         |numbered          |When `true`, displays the position of the row in numeric form.                                                                                                                                                                                                                                                              |boolean                          |TRUE                  |
#'  |numberingSystem  |numbering-system  |Specifies the Unicode numeral system used by the component for localization.                                                                                                                                                                                                                                                |NumberingSystem &#124; undefined |TRUE                  |
#'  |pageSize         |page-size         |Specifies the page size of the component. When present, renders `calcite-pagination`.                                                                                                                                                                                                                                       |number                           |TRUE                  |
#'  |scale            |scale             |Specifies the component's size.                                                                                                                                                                                                                                                                                             |Scale                            |TRUE                  |
#'  |selectedItems    |NA                |Specifies the component's selected items.                                                                                                                                                                                                                                                                                   |Check API reference              |FALSE                 |
#'  |selectionDisplay |selection-display |When `selectionMode` is `"single"` or `"multiple"`, specifies the display of the selection interface. When  `selectionMode` is `"none"`, content slotted in the `selection-actions` slot will not be displayed.                                                                                                             |TableSelectionDisplay            |TRUE                  |
#'  |selectionMode    |selection-mode    |Specifies the selection mode of the component.  - `"multiple"` allows any number of selections. - `"single"` allows only one selection. - `"none"` does not allow any selections.                                                                                                                                           |Check API reference              |TRUE                  |
#'  |stickyHeader     |sticky-header     |When `true`, displays the component's `table-header` slot as sticky while the component remains in view.                                                                                                                                                                                                                    |boolean                          |TRUE                  |
#'  |striped          |striped           |When `true`, displays striped styling on the component's `calcite-table-rows`.                                                                                                                                                                                                                                              |boolean                          |TRUE                  |

#' ## Events

#' The following events are observed by shiny:

#'  |Event                  |Description                                        |
#'  |:----------------------|:--------------------------------------------------|
#'  |calciteTablePageChange |Emits when the component's page selection changes. |
#'  |calciteTableSelect     |Emits when the component's selected rows change.   |

#' ## Slots

#' The following slots are provided by this component: 

#'  |Slot              |Description                                                                                                                                   |
#'  |:-----------------|:---------------------------------------------------------------------------------------------------------------------------------------------|
#'  |Default (unnamed) |A slot for adding `calcite-table-row` elements containing `calcite-table-cell` and/or `calcite-table-header` elements.                        |
#'  |table-header      |A slot for adding `calcite-table-row` elements containing `calcite-table-header` elements.                                                    |
#'  |table-footer      |A slot for adding `calcite-table-row` elements containing `calcite-table-cell` and/or `calcite-table-header` elements.                        |
#'  |selection-actions |A slot for adding `calcite-actions` or other elements to display when `selectionMode` is not `"none"` and `selectionDisplay` is not `"none"`. |
#'
#' @export
#'
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#'
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/table/)
#'
#' @examples
#' calcite_table(
#'   scale = 'm',
#'   table_header = 'table-header content',
#'   table_footer = 'table-footer content',
#'   selection_actions = 'selection-actions content'
#' )
calcite_table <- function(
  ...,
  id = NULL,
  bordered = NULL,
  caption = NULL,
  current_page = NULL,
  group_separator = NULL,
  interaction_mode = NULL,
  layout = NULL,
  message_overrides = NULL,
  numbered = NULL,
  numbering_system = NULL,
  page_size = NULL,
  scale = NULL,
  selected_items = NULL,
  selection_display = NULL,
  selection_mode = NULL,
  sticky_header = NULL,
  striped = NULL,
  table_header = NULL,
  table_footer = NULL,
  selection_actions = NULL
) {

  # Validate arguments
checkmate::assertString(id, null.ok = TRUE)
checkmate::assertFlag(bordered, null.ok = TRUE)
checkmate::assertString(caption, null.ok = TRUE)
checkmate::assertNumber(current_page, null.ok = TRUE)
checkmate::assertFlag(group_separator, null.ok = TRUE)
checkmate::assertFlag(numbered, null.ok = TRUE)
checkmate::assertChoice(numbering_system, choices = c("arab", "arabext", "latn"), null.ok = TRUE)
checkmate::assertNumber(page_size, null.ok = TRUE)
checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
checkmate::assertFlag(sticky_header, null.ok = TRUE)
checkmate::assertFlag(striped, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    bordered = bordered,
    caption = caption,
    `current-page` = current_page,
    `group-separator` = group_separator,
    `interaction-mode` = interaction_mode,
    layout = layout,
    message_overrides = message_overrides,
    numbered = numbered,
    `numbering-system` = numbering_system,
    `page-size` = page_size,
    scale = scale,
    selected_items = selected_items,
    `selection-display` = selection_display,
    `selection-mode` = selection_mode,
    `sticky-header` = sticky_header,
    striped = striped
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Collect slot content
  slot_content <- compact(list(
    add_slot(table_header, "table-header"),
    add_slot(table_footer, "table-footer"),
    add_slot(selection_actions, "selection-actions")
  ))

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-table-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-table.js"
  )

  res <- htmltools::tag(
      "calcite-table",
      c(
        attribs,
        slot_content,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
