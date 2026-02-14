\name{create_game}
\alias{create_game}
\title{Create a new Monty Hall Problem game.}
\description{\code{create_game()} generates a new game that consists of two doors with goats behind them and one door with a car.}
\usage{create_game()}
\arguments{\item{...}{No arguments are used by the function.}}
\details{The game setup replicates the game on the TV show \dQuote{Let's Make a Deal} where there are three doors: one has a car and two have goats.}
\value{A character vector of length 3 containing \code{"goat"} and \code{"car"} in random order.}
\examples{
create_game()
}
