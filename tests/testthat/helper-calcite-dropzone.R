# Test helpers for calcite_dropzone() internals ------------------------------

# Build a minimal httpuv-like request for the dropzone receiver.
mock_rook_req <- function(bytes, index) {
  done <- FALSE
  list(
    REQUEST_METHOD = "POST",
    HTTP_X_CHUNK_INDEX = as.character(index),
    rook.input = list(read = function(n) {
      if (done) return(raw(0))
      done <<- TRUE
      bytes
    })
  )
}

# Build a fresh upload state environment (as created by the input handler).
mock_state <- function(path = tempfile(), size = 0) {
  st <- new.env(parent = emptyenv())
  st$id <- "u"
  st$name <- "a.txt"
  st$size <- size
  st$type <- "text/plain"
  st$path <- path
  st$next_index <- 0
  st$bytes_written <- 0
  st
}

# Build a mock Shiny session capturing sendCustomMessage/registerDataObj.
mock_session <- function(token = "tok") {
  s <- new.env(parent = emptyenv())
  s$token <- token
  s$userData <- new.env(parent = emptyenv())
  s$sent <- list()
  s$registered <- NULL
  s$registerDataObj <- function(name, data, filterFunc) {
    s$registered <- list(name = name, data = data, filterFunc = filterFunc)
    "session/tok/dataobj/x"
  }
  s$sendCustomMessage <- function(type, message) {
    s$sent[[type]] <- message
  }
  s$onSessionEnded <- function(fun) {
    s$ended <- fun
  }
  s
}
