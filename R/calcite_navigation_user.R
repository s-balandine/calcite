#' Create a NavigationUser component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name         |Attribute     |Description                                                                       |Values                  |Reflects to Attribute |
#'  |:------------|:-------------|:---------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |active       |active        |When `true`, the component is highlighted.                                        |boolean                 |TRUE                  |
#'  |fullName     |full-name     |Specifies the full name of the user.                                              |string &#124; undefined |FALSE                 |
#'  |label        |label         |Specifies an accessible label for the component.                                  |string &#124; undefined |FALSE                 |
#'  |textDisabled |text-disabled |When `true`, hides the `fullName` and `username` contents.                        |boolean                 |TRUE                  |
#'  |thumbnail    |thumbnail     |Specifies the `src` to an image (remember to add a token if the user is private). |string &#124; undefined |FALSE                 |
#'  |userId       |user-id       |Specifies the unique id of the user.                                              |string &#124; undefined |FALSE                 |
#'  |username     |username      |Specifies the username of the user.                                               |string &#124; undefined |FALSE                 |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param active When `true`, the component is highlighted.
#' @param full_name Specifies the full name of the user.
#' @param label Specifies an accessible label for the component.
#' @param text_disabled When `true`, hides the `fullName` and `username` contents.
#' @param thumbnail Specifies the `src` to an image (remember to add a token if the user is private).
#' @param user_id Specifies the unique id of the user.
#' @param username Specifies the username of the user.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/navigation-user/)
#' @examples
#' calcite_navigation_user(
#'   label = 'example'
#' )
calcite_navigation_user <- function(
  ...,
  id = NULL,
  active = NULL,
  full_name = NULL,
  label = NULL,
  text_disabled = NULL,
  thumbnail = NULL,
  user_id = NULL,
  username = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertFlag(active, null.ok = TRUE)
  checkmate::assertString(full_name, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertFlag(text_disabled, null.ok = TRUE)
  checkmate::assertString(thumbnail, null.ok = TRUE)
  checkmate::assertString(user_id, null.ok = TRUE)
  checkmate::assertString(username, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    active = active,
    `full-name` = full_name,
    label = label,
    `text-disabled` = text_disabled,
    thumbnail = thumbnail,
    `user-id` = user_id,
    username = username
  ))

  # Get extra content from dots
  attribs_extra <- rlang::dots_list(...)
  attribs <- c(attribs, attribs_extra[!names(attribs_extra) %in% names(attribs)])
  attribs <- clean_attribs(attribs)

  # Custom binding for the component
  component_binding <- htmltools::htmlDependency(
    name = "calcite-navigation-user-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-navigation-user.js"
  )

  res <- htmltools::tag(
      "calcite-navigation-user",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
