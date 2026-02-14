
test_that("create_game returns length 3 with two goats and one car", {
  g <- create_game()
  expect_length(g, 3)
  expect_true(all(g %in% c("goat", "car")))
  expect_equal(sum(g == "car"), 1)
  expect_equal(sum(g == "goat"), 2)
})

test_that("select_door returns an integer 1-3", {
  p <- select_door()
  expect_true(p %in% 1:3)
  expect_true(is.integer(p) || is.numeric(p))
})

test_that("open_goat_door never opens the picked door and always opens a goat", {
  g <- c("goat", "car", "goat")
  p <- 2
  o <- open_goat_door(game = g, a.pick = p)
  expect_true(o %in% c(1,3))
  expect_equal(g[o], "goat")
})

test_that("change_door stay keeps the pick and switch changes to the remaining door", {
  p <- 2
  o <- 1
  expect_equal(change_door(stay = TRUE, opened.door = o, a.pick = p), 2)
  expect_equal(change_door(stay = FALSE, opened.door = o, a.pick = p), 3)
})

test_that("determine_winner returns WIN/LOSE", {
  g <- c("goat", "car", "goat")
  expect_equal(determine_winner(final.pick = 2, game = g), "WIN")
  expect_equal(determine_winner(final.pick = 1, game = g), "LOSE")
})

test_that("play_game returns a 2-row data frame with expected columns", {
  df <- play_game()
  expect_s3_class(df, "data.frame")
  expect_equal(nrow(df), 2)
  expect_true(all(c("strategy","outcome") %in% names(df)))
  expect_true(all(df$strategy %in% c("stay","switch")))
  expect_true(all(df$outcome %in% c("WIN","LOSE")))
})
