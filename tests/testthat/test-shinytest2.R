library(shinytest2)

test_that("{shinytest2} recording: statent-tool", {
  app <- AppDriver$new(
    name = "statent-tool",
    app_dir = run_app,
    height = 961,
    width = 1416
  )
  withr::defer(app$stop())
  
  app$set_inputs(`input_widgets-select_year` = c(2011, 2023))
  app$set_inputs(`input_widgets-select_size` = "Kleine Unternehmen")
  app$click("query_start")
  app$wait_for_idle()
  app$expect_values(transform = fix_reactable_key)
})

test_that("{shinytest2} recording: test-download", {
  app <- AppDriver$new(
    name = "test-download",
    app_dir = run_app,
    height = 961,
    width = 1416
  )
  withr::defer(app$stop())
  
  app$set_inputs(`input_widgets-select_year` = c(2011, 2023))
  app$set_inputs(`input_widgets-select_size` = "Kleine Unternehmen")
  app$set_inputs(`input_widgets-select_legal` = "Einzelfirmen")
  app$click("query_start")
  app$wait_for_idle()
  app$expect_values(transform = fix_reactable_key)
  app$set_inputs(`input_widgets-select_size` = "Mittlere Unternehmen")
  app$expect_values(transform = fix_reactable_key)
  app$expect_download("download-csvDownload")
})

