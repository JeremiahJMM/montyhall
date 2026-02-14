\name{open_goat_door}
\alias{open_goat_door}
\title{Host opens a goat door.}
\description{Given a game vector and the contestant's initial pick, the host opens one of the remaining doors that contains a goat.}
\usage{open_goat_door(game, a.pick)}
\arguments{
\item{game}{A character vector of length 3 created by \code{create_game()}.}
\item{a.pick}{An integer in \code{1:3} indicating the contestant's first choice.}
}
\value{An integer in \code{1:3} indicating which door the host opened.}
\examples{
g <- create_game()
p <- select_door()
open_goat_door(game = g, a.pick = p)
}
