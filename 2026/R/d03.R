source("utils.R")

part1 <- function(d, p2 = FALSE) {
  score <- 0
  nr <- nrow(d)
  tt <- as.data.frame(which(d == 1, arr.ind = TRUE))
  for (i in seq_len(nrow(tt))) {
    x <- tt$col[i]
    y <- tt$row[i]
    tr <- tt[tt$col > x, ]
    tr <- if (p2) tr[tr$row >= y, ] else tr[(tr$row == y), ]
    for (j in seq_len(nrow(tr))) {
      x2 <- tr$col[j]
      y2 <- tr$row[j]
      x3 <- x2 - (y2 - y)
      y3 <- y2 + (x2 - x)
      x4 <- x3 - (x2 - x)
      y4 <- y3 - (y2 - y)
      if ((x3 < 1) || (x4 < 1) || (y3 > nr) || (y4 > nr)) next
      if (d[y3, x3] * d[y4, x4] == 1) score <- score + 1
    }
  }
  score
}

part2 <- function(d) {
  part1(d, TRUE)
}

d <- rig("../inputs/input_3.txt")
part1(d)
part2(d)
