\name{determine_winner}
\alias{determine_winner}
\title{Determine whether the contestant won.}
\description{\code{determine_winner()} returns \code{"WIN"} if the final pick is a car and \code{"LOSE"} otherwise.}
\usage{determine_winner(final.pick, game)}
\arguments{
\item{final.pick}{Integer in \code{1:3} indicating the contestant's final choice.}
\item{game}{A character vector of length 3 created by \code{create_game()}.}
}
\value{A single character string: \code{"WIN"} or \code{"LOSE"}.}
\examples{
g <- c("goat", "car", "goat")
determine_winner(final.pick = 2, game = g)
determine_winner(final.pick = 1, game = g)
}
