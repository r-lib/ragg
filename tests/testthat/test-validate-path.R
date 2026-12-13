test_that("`%%` in the directory is written as a single `%`", {
  dir <- tempfile()
  on.exit(unlink(dir, recursive = TRUE), add = TRUE)
  agg_png(file.path(dir, "a%%b", "plot.png"))
  plot(1:10, 1:10)
  dev.off()

  expect_true(file.exists(file.path(dir, "a%b", "plot.png")))
  expect_false(dir.exists(file.path(dir, "a%%b")))
})

test_that("a `%` in the absolute directory is escaped", {
  dir <- file.path(tempfile(), "100%")
  dir.create(dir, recursive = TRUE)
  on.exit(unlink(dirname(dir), recursive = TRUE), add = TRUE)
  old <- setwd(dir)
  on.exit(setwd(old), add = TRUE, after = FALSE)
  agg_png("plot%d.png")
  plot(1:10, 1:10)
  dev.off()

  expect_true(file.exists(file.path(dir, "plot1.png")))
})

test_that("a page number format in the directory is left to the device", {
  dir <- tempfile()
  dir.create(file.path(dir, "page1"), recursive = TRUE)
  on.exit(unlink(dir, recursive = TRUE), add = TRUE)
  agg_png(file.path(dir, "page%d", "plot.png"))
  plot(1:10, 1:10)
  dev.off()

  expect_true(file.exists(file.path(dir, "page1", "plot.png")))
  expect_false(dir.exists(file.path(dir, "page%d")))
})

test_that("agg_webp_anim() writes the path as given", {
  dir <- tempfile()
  on.exit(unlink(dir, recursive = TRUE), add = TRUE)
  agg_webp_anim(file.path(dir, "a%%b", "anim.webp"))
  plot(1:10, 1:10)
  dev.off()

  expect_true(file.exists(file.path(dir, "a%%b", "anim.webp")))

  agg_webp_anim(file.path(dir, "100%", "anim.webp"))
  plot(1:10, 1:10)
  dev.off()

  expect_true(file.exists(file.path(dir, "100%", "anim.webp")))
})
