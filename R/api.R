query_colorhex <- function(){
  if(!curl::has_internet()){
    cli::cli_alert_warning("Not connected to internet.")
    return(invisible(NULL))
  }
  req <- httr2::request(colour_url())
  req <- httr2::req_retry(req,
                          max_tries = 2,
                          backoff = ~ 10,
                          is_transient = ~ httr2::resp_status(.x) %in% c(429, 500:599))
  req <- httr2::req_error(req,
                   is_error = function(resp) FALSE,
                   body = error_body)
  req
}

colour_url <- function(full = TRUE){
  url <- "www.color-hex.com"
  if(!full)
    return(url)
  paste0("https://", url, "/")
}

error_body <- function(resp) {
  httr2::resp_body_json(resp)$error
}

status_ok <- function(req){
  test <- httr2::req_perform(req)
  if(httr2::resp_status(test) > 400 ){
    cli::cli_alert_warning("Cannot connect to service.")
    cli::cli_inform(httr2::resp_status_desc(test))
    return(FALSE)
  }
  TRUE
}

#' Is color-hex.com reachable?
#'
#' Checks whether the color-hex website can currently be reached.
#' The site intermittently refuses programmatic clients outright, in which
#' case being online is not enough for the retrieval functions to work.
#' Used to guard examples and tests.
#'
#' @return `TRUE` if the site answers with a non-error status, `FALSE` otherwise
#' @export
#'
#' @examples
#' colorhex_available()
colorhex_available <- function(){
  if(!curl::has_internet())
    return(FALSE)
  req <- httr2::request(colour_url())
  req <- httr2::req_method(req, "HEAD")
  req <- httr2::req_error(req, is_error = function(resp) FALSE)
  resp <- try(httr2::req_perform(req), silent = TRUE)
  if(inherits(resp, "try-error"))
    return(FALSE)
  httr2::resp_status(resp) < 400
}
