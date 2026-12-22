#' Create a Avatar component
#'
#' 
#'
#' 
#'
#' @details
#' ## Properties

#' The following properties are provided by this component: 

#'  |Name      |Attribute |Description                                                                                                                         |Values                  |Reflects to Attribute |
#'  |:---------|:---------|:-----------------------------------------------------------------------------------------------------------------------------------|:-----------------------|:---------------------|
#'  |fullName  |full-name |Specifies the full name of the user. When `label` and `thumbnail` are not defined, specifies the accessible name for the component. |string &#124; undefined |TRUE                  |
#'  |label     |label     |Specifies alternative text when `thumbnail` is defined, otherwise specifies an accessible label for the component.                  |string &#124; undefined |FALSE                 |
#'  |scale     |scale     |Specifies the size of the component.                                                                                                |Scale                   |TRUE                  |
#'  |thumbnail |thumbnail |Specifies the `src` to an image. If the image is private, include an access token in the URL.                                       |string &#124; undefined |TRUE                  |
#'  |userId    |user-id   |Specifies the unique id of the user.                                                                                                |string &#124; undefined |TRUE                  |
#'  |username  |username  |Specifies the username of the user.                                                                                                 |string &#124; undefined |TRUE                  |
#'
#' @param id Component ID (required for Shiny reactivity)
#' @param full_name Specifies the full name of the user. When `label` and `thumbnail` are not defined, specifies the accessible name for the component.
#' @param label Specifies alternative text when `thumbnail` is defined, otherwise specifies an accessible label for the component.
#' @param scale Specifies the size of the component.
#' @param thumbnail Specifies the `src` to an image. If the image is private, include an access token in the URL.
#' @param user_id Specifies the unique id of the user.
#' @param username Specifies the username of the user.
#'
#' @param ... named attributes passed to `htmltools::tag()`
#' @export
#' @return an object of class `calcite_component` which is a subclass of `shiny.tag`
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/avatar/)
#' @examples
#' calcite_avatar(
#'   label = 'example',
#'   scale = 'm'
#' )
calcite_avatar <- function(
  ...,
  id = NULL,
  full_name = NULL,
  label = NULL,
  scale = NULL,
  thumbnail = NULL,
  user_id = NULL,
  username = NULL
) {

  # Validate arguments
  checkmate::assertString(id, null.ok = TRUE)
  checkmate::assertString(full_name, null.ok = TRUE)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertChoice(scale, choices = c("s", "m", "l"), null.ok = TRUE)
  checkmate::assertString(thumbnail, null.ok = TRUE)
  checkmate::assertString(user_id, null.ok = TRUE)
  checkmate::assertString(username, null.ok = TRUE)

  # Build attributes list
  attribs <- compact(list(
    id = id,
    `full-name` = full_name,
    label = label,
    scale = scale,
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
    name = "calcite-avatar-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-avatar.js"
  )

  res <- htmltools::tag(
      "calcite-avatar",
      c(
        attribs,
        list(calcite_dependency(), component_binding)
      )
    )

  class(res) <- c("calcite_component", class(res))
  res
}
