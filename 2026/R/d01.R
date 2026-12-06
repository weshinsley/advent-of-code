source("utils.R")

part1 <- function(d, dec = TRUE) {
  prod(as.integer(names(sort(d, decreasing = dec))[1:3]))
}

part2 <- function(d) {
  part1(d, FALSE)
}

d <- table(ri("../inputs/input_1.txt"))
part1(d)
part2(d)
