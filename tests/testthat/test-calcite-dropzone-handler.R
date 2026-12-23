test_that("init registers a data object and sends the upload url", {
  session <- mock_session()
  res <- .calcite_dropzone_input_handler(
    list(action = "init", name = "a.txt", size = 5, type = "text/plain"),
    session, "fichier"
  )
  expect_null(res)
  expect_equal(session$registered$name, "calcite-dropzone-fichier")
  expect_equal(
    session$sent[["calcite-dropzone-url-fichier"]]$url,
    "session/tok/dataobj/x"
  )
})

test_that("state is stored per session (isolated between sessions)", {
  s1 <- mock_session(token = "t1")
  s2 <- mock_session(token = "t2")

  .calcite_dropzone_input_handler(
    list(action = "init", name = "a.txt", size = 1, type = "text/plain"),
    s1, "u"
  )
  .calcite_dropzone_input_handler(
    list(action = "init", name = "b.txt", size = 1, type = "text/plain"),
    s2, "u"
  )
  expect_equal(s1$registered$data$name, "a.txt")
  expect_equal(s2$registered$data$name, "b.txt")
  expect_false(identical(s1$registered$data, s2$registered$data))
})

test_that("done returns a one-row data.frame with a path column", {
  session <- mock_session()
  .calcite_dropzone_input_handler(
    list(action = "init", name = "a.txt", size = 5, type = "text/plain"),
    session, "fichier"
  )
  st <- session$registered$data
  on.exit(unlink(st$path), add = TRUE)

  .calcite_dropzone_receiver(st, mock_rook_req(charToRaw("he"), 0))
  .calcite_dropzone_receiver(st, mock_rook_req(charToRaw("llo"), 1))

  out <- .calcite_dropzone_input_handler(list(action = "done"), session, "fichier")
  expect_s3_class(out, "data.frame")
  expect_equal(nrow(out), 1)
  expect_equal(names(out), c("name", "size", "type", "path"))
  expect_equal(out$name, "a.txt")
  expect_equal(out$size, 5)
  expect_true(file.exists(out$path))
  expect_equal(rawToChar(readBin(out$path, "raw", n = 100)), "hello")
})

test_that("input handler is registered at package load", {
  # .onLoad registers the "calcite.dropzone" input handler.
  expect_true("calcite.dropzone" %in% shiny:::inputHandlers$keys())
})

test_that("cancel removes the partial temp file and clears state", {
  session <- mock_session()
  .calcite_dropzone_input_handler(
    list(action = "init", name = "a.txt", size = 5, type = "text/plain"),
    session, "fichier"
  )
  st <- session$registered$data
  .calcite_dropzone_receiver(st, mock_rook_req(charToRaw("he"), 0))
  expect_true(file.exists(st$path))

  .calcite_dropzone_input_handler(list(action = "cancel"), session, "fichier")
  expect_false(file.exists(st$path))

  # state cleared -> done returns NULL
  expect_null(.calcite_dropzone_input_handler(list(action = "done"), session, "fichier"))
})
