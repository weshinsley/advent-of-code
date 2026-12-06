source("utils.R")

parse <- function(d) {
  res <- list()
  for (x in d) {
    x <- strsplit(x, "-")[[1]]
    id <- as.integer(x[1])
    links <- as.integer(strsplit(x[2], ",")[[1]])
    res[[id]] <- if (id > length(res)) links else unique(c(res[[id]], links))
    for (link in links) {
      res[[link]] <- if (link > length(res)) id else unique(c(res[[link]], id))
    }
  }
  res
}

solve <- function(d, rot = 1, flip = FALSE) {
  m <- matrix(FALSE, nrow = length(d), ncol = length(d))
  for (i in seq_along(d)) {
    for (j in d[[i]]) {
      m[i, j] <- TRUE
      m[j, i] <- TRUE
    }
  }
  grid <- new.env(parent = emptyenv())
  seed <- 1
  xs <- rep(NA, length(d))
  ys <- rep(NA, length(d))
  while (length(d[[seed]]) < 4) seed <- seed + 1
  x <- 47
  y <- 30
  xs[seed] <- x
  ys[seed] <- y
  assign(sprintf("%s_%s", x, y), seed, envir = grid)
  n <- which(m[seed, ])
  n <- c(n[rot], n[-rot])
  xs[n[1]] <- x
  ys[n[1]] <- y + 1
  assign(sprintf("%x_%s", x, y - 1), n[1], envir = grid)
  n1 <- setdiff(which(m[n[1], ]), seed)
  x1x3 <- if (flip) x + 1 else x - 1
  for (j in 2:4) {
    n2 <- setdiff(which(m[n[j], ]), seed)
    if (length(intersect(n1, n2)) == 0) {
      xs[n[j]] <- x
      ys[n[j]] <- y - 1
      assign(sprintf("%s_%s", x, y + 1), n[j], envir = grid)
    } else {
      xs[n[j]] <- x1x3
      ys[n[j]] <- y
      assign(sprintf("%s_%s", x1x3, y), n[j], envir = grid)
      x1x3 <- x1x3 + if (flip) -2 else +2
    }
  }
  
  work <- TRUE
  while (work) {  
    work <- FALSE
    for (i in seq_along(d)) {
      n <- d[[i]]
      count <- sum(!is.na(xs[n]))
      
      if ((count == 3) && (length(d[[i]]) == 4) && (!is.na(xs[i]))) {
        x2 <- c(xs[i] - 1, xs[i], xs[i] + 1, xs[i])
        y2 <- c(ys[i], ys[i] - 1, ys[i], ys[i] + 1)
        g <- which(is.na(xs[n]))
        for (j in 1:4) {
          if (!exists(sprintf("%s_%s", x2[j], y2[j]), envir = grid)) {
            xs[n[g]] <- x2[j]
            ys[n[g]] <- y2[j]
            assign(sprintf("%s_%s", x2[j], y2[j]), n[g], envir = grid)
            work <- TRUE
            break
          }
        }
      } else if ((count == 2) && (is.na(xs[i]))) {
        g <- which(!is.na(xs[n]))
        x2 <- xs[n[g[2]]]
        y2 <- ys[n[g[1]]]
        if (exists(sprintf("%s_%s", x2, y2), envir = grid)) {
          x2 <- xs[n[g[1]]]
          y2 <- ys[n[g[2]]]
          work <- TRUE
        }
        xs[i] <- x2
        ys[i] <- y2
        assign(sprintf("%s_%s", x2, y2), i, envir = grid)
      }
    }
  }
  
  p2_status <- FALSE
  if ((exists("29_59", envir = grid)) && (exists("56_35", envir = grid))) {
    p2_status <- ((get("29_59", envir = grid) == 2) && 
                  (get("56_35", envir = grid) == 3))
  }
  
  midx <- min(xs, na.rm = TRUE) + ((max(xs, na.rm = TRUE) - min(xs, na.rm = TRUE)) %/% 2)
  midy <- min(ys, na.rm = TRUE) + ((max(ys, na.rm = TRUE) - min(ys, na.rm = TRUE)) %/% 2)
  
  list(get(sprintf("%s_%s", midx, midy), envir = grid),
           sprintf("%s,%s", xs[2026], ys[2026]),
       p2_status)
}

part1 <- function(d) {
  solve(d)[[1]]
}

part2 <- function(d) { 
  for (i in 1:4) {
    for (flip in TRUE:FALSE) {
      res <- solve(d, i, flip)
      if (res[[3]]) return(res[[2]])
    }
  }
}

d <- parse(rl("../inputs/input_6.txt"))
part1(d)
part2(d)
