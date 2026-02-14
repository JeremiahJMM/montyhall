\name{change_door}
\alias{change_door}
\title{Stay with the original door or switch.}
\description{\code{change_door()} returns the contestant's final door choice after the host opens a goat door.}
\usage{change_door(stay = TRUE, opened.door, a.pick)}
\arguments{
\item{stay}{Logical. If \code{TRUE}, keep the original pick. If \code{FALSE}, switch to the only remaining unopened door.}
\item{opened.door}{Integer in \code{1:3} indicating which door the host opened.}
\item{a.pick}{Integer in \code{1:3} indicating the contestant's original choice.}
}
\value{An integer in \code{1:3} representing the contestant's final door selection.}
\examples{
g <- c("goat", "car", "goat")
p <- 2
# Host will open a goat door (1 or 3)
o <- open_goat_door(game = g, a.pick = p)
change_door(stay = TRUE, opened.door = o, a.pick = p)
change_door(stay = FALSE, opened.door = o, a.pick = p)
}
