source("utils.R")

solve <- function(d) {
  d <- strsplit(d, "")[[1]]
  if (all(d == "?")) return(1)
  
  n <- length(d)
  for (lgth in seq_len(n)) {
    valid <- TRUE
    for (i in seq_len(lgth)) {
      chars <- unique(d[seq(from = i, to = n, by = lgth)])
      if (length(chars[chars != "?"]) > 1) {
        valid <- FALSE
        break
      }
    }
    if (valid) return(lgth)
  }
} 

part1 <- function(d) {
  sum(unlist(lapply(d, solve)))
}

part2 <- function(d) {
  d <- paste0(d, collapse = "")
  solve(d)
}

d <- rl("../inputs/input_4.txt")
part1(d)
part2(d)
