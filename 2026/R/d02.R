source("utils.R")

part1 <- function(d) {
  i <- 1
  steps <- 0
  path <- strsplit("roygbvroygbv", "")[[1]]
  for (ch in d) {
    j <- which(path == ch)[1]
    if (j <= i) j <- j + 6
    steps <- steps + (j - i)
    i <- if (j > 6) j - 6 else j 
  }
  steps
}

part2 <- function(d) {
  tab <- table(d)
  part1(c(unlist(lapply(c("r", "v", "b", "g", "y", "o"), function(ch) {
    if (ch %in% names(tab)) rep(ch, tab[[ch]]) else NULL }))))
}

d <- strsplit(rl("../inputs/input_2.txt"), "")[[1]]
part1(d)
part2(d)
