#' Add mutiple file attachments to an email message
#'
#' Fundamentally works the same as [add_attachment()]. Uses `purrr::map()` to stay 
#' within tidyverse syntax to achieve adding mutiple files
#' 
#'
#' @inheritParams add_attachment
#' @param files The list of filenames for the files to be attached.
#' @param content_types The list of MIME types for the attachment. By default, this is
#'   guessed by the `mime::guess_type()` function on the basis of the `files`'s
#'   extension. The available MIME types that can be guessed are available in
#'   the `mime::mimemap` named character vector.
#' @param filenames the list of filenames for the attachment. This can be different than
#'   the basename provided to `files` for the purpose of customization. By
#'   default, the basename of `files` is taken to be the attachment's filename.
#'
#' @export
add_attachments <- function(
    email,
    files,
    content_types = files |> purrr::map(mime::guess_type),
    filenames = files |> purrr::map(basename)
) {

  # Get the expanded paths for the file
  expanded_paths <-
    files %>%
    purrr::map(\(path) {path.expand(path) |> normalizePath(mustWork = TRUE)})

  # Create the attachment lists
  attachment_lists <-
    list(expanded_paths, content_types, filenames) |>
    purrr::pmap(\(expanded_path, content_type, filename) {
      list(
        file_path = expanded_path,
        content_type = content_type,
        disposition = "attachment",
        filename = filename
      )
    })

  # Add the attachment lists to `email$attachments`
  email$attachments <- c(email$attachments, attachment_lists)

  email
}