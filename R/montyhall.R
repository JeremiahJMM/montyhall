#' montyhall: Simulate the Monty Hall Problem
#'
#' A small teaching package that implements the steps of the classic Monty Hall
#' Problem ("Let's Make a Deal") and provides a wrapper to play a full game.
#'
#' @docType package
#' @name montyhall
NULL

#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#####
#####   create_game
#####
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#' Create a new Monty Hall Problem game.
#'
#' @description
#' `create_game()` generates a new game that consists of two doors with goats
#' behind them and one door with a car.
#'
#' @details
#' The game setup replicates the game on the TV show "Let's Make a Deal" where
#' there are three doors for a contestant to choose from: one has a car behind
#' it and two have goats.
#'
#' @return
#' A character vector of length 3 containing the prizes behind each door,
#' in random order. Values are `"goat"` and `"car"`.
#'
#' @examples
#' create_game()
#'
#' @export
create_game <- function() {
  prizes <- c("goat", "goat", "car")
  a.game <- sample(x = prizes, size = 3, replace = FALSE)
  return(a.game)
}


#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#####
#####   select_door
#####
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#' Select an initial door.
#'
#' @description
#' `select_door()` randomly selects one of the three doors.
#'
#' @return
#' An integer in `1:3` indicating the contestant's first choice.
#'
#' @examples
#' select_door()
#'
#' @export
select_door <- function() {
  doors <- 1:3
  a.pick <- sample(x = doors, size = 1, replace = FALSE)
  return(a.pick)
}


#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#####
#####   open_goat_door
#####
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#' Host opens a goat door.
#'
#' @description
#' `open_goat_door()` implements the host's move. Given the game vector and the
#' contestant's initial pick, the host opens one of the remaining doors that
#' contains a goat.
#'
#' @param game A character vector of length 3 created by `create_game()`.
#' @param a.pick An integer in `1:3` indicating the contestant's first choice.
#'
#' @return
#' An integer in `1:3` indicating which door the host opened.
#'
#' @examples
#' g <- create_game()
#' p <- select_door()
#' open_goat_door(game = g, a.pick = p)
#'
#' @export
open_goat_door <- function(game, a.pick) {

  doors <- 1:3

  # basic input checks
  stopifnot(length(game) == 3, all(game %in% c("goat", "car")))
  stopifnot(a.pick %in% doors)

  remaining <- setdiff(doors, a.pick)
  goat.options <- remaining[game[remaining] == "goat"]

  # host must have at least one goat option under the standard rules
  stopifnot(length(goat.options) >= 1)

  opened.door <- sample(goat.options, size = 1, replace = FALSE)
  return(opened.door)
}


#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#####
#####   change_door
#####
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#' Decide whether to stay with the original door or switch.
#'
#' @description
#' `change_door()` returns the contestant's final door choice after the host has
#' opened a goat door.
#'
#' @param stay Logical. If `TRUE`, keep the original pick. If `FALSE`, switch to
#' the only remaining unopened door.
#' @param opened.door Integer in `1:3` indicating which door the host opened.
#' @param a.pick Integer in `1:3` indicating the contestant's original choice.
#'
#' @return
#' An integer in `1:3` representing the contestant's final door selection.
#'
#' @examples
#' g <- c("goat", "car", "goat")
#' p <- 2
#' o <- open_goat_door(game = g, a.pick = p)
#' change_door(stay = TRUE, opened.door = o, a.pick = p)
#' change_door(stay = FALSE, opened.door = o, a.pick = p)
#'
#' @export
change_door <- function(stay = TRUE, opened.door, a.pick) {

  doors <- 1:3
  stopifnot(opened.door %in% doors, a.pick %in% doors)

  if (isTRUE(stay)) {
    final.pick <- a.pick
  } else {
    final.pick <- setdiff(doors, c(a.pick, opened.door))
    final.pick <- as.integer(final.pick[1])
  }

  return(final.pick)
}


#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#####
#####   determine_winner
#####
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#' Determine the outcome of a Monty Hall game.
#'
#' @description
#' `determine_winner()` returns `"WIN"` if the final pick is a car and `"LOSE"`
#' otherwise.
#'
#' @param final.pick Integer in `1:3` indicating the contestant's final choice.
#' @param game A character vector of length 3 created by `create_game()`.
#'
#' @return
#' A single character string: `"WIN"` or `"LOSE"`.
#'
#' @examples
#' g <- c("goat", "car", "goat")
#' determine_winner(final.pick = 2, game = g)
#' determine_winner(final.pick = 1, game = g)
#'
#' @export
determine_winner <- function(final.pick, game) {

  stopifnot(final.pick %in% 1:3, length(game) == 3)

  if (game[final.pick] == "car") {
    return("WIN")
  } else {
    return("LOSE")
  }
}


#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#####
#####   play_game
#####
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#' Play a full Monty Hall game for both strategies.
#'
#' @description
#' `play_game()` runs one Monty Hall game from start to finish and returns the
#' outcome for both strategies: staying with the original door and switching.
#'
#' @details
#' The function executes the standard five steps:
#' (1) create a game, (2) pick a door, (3) host opens a goat door,
#' (4) compute final door under stay and switch strategies, and
#' (5) determine outcomes.
#'
#' @return
#' A data frame with two rows (stay, switch) and columns `strategy` and
#' `outcome`.
#'
#' @examples
#' play_game()
#'
#' @export
play_game <- function() {

  game <- create_game()
  first.pick <- select_door()
  opened.door <- open_goat_door(game = game, a.pick = first.pick)

  final.stay <- change_door(stay = TRUE, opened.door = opened.door, a.pick = first.pick)
  final.switch <- change_door(stay = FALSE, opened.door = opened.door, a.pick = first.pick)

  outcome.stay <- determine_winner(final.pick = final.stay, game = game)
  outcome.switch <- determine_winner(final.pick = final.switch, game = game)

  data.frame(
    strategy = c("stay", "switch"),
    outcome  = c(outcome.stay, outcome.switch),
    stringsAsFactors = FALSE
  )
}
