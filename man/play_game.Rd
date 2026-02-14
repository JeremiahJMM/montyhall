\name{play_game}
\alias{play_game}
\title{Play a full Monty Hall game for both strategies.}
\description{\code{play_game()} runs one game from start to finish and returns outcomes for both staying and switching.}
\usage{play_game()}
\details{The function executes the standard five steps: create the game, choose a door, host opens a goat door, compute final picks for stay and switch, then determine outcomes.}
\value{A data frame with two rows (stay, switch) and columns \code{strategy} and \code{outcome}.}
\examples{
play_game()
}
