source("utils.R")

replace <- function(x, a, b) {
  x[x == a] <- b
  x
}

append <- function(x, a) {
  x2 <- if (identical(x, "0")) a else c(x, a)
  return (if (length(x2) <= 4) x2 else x)
}

oct <- function(x, spare) {
  x2 <- strsplit(sprintf("%o", as.numeric(paste0(x, collapse = ""))), "")[[1]]
  return (if (length(x2) <= 4) x2 else x)
}

bksp <- function(x, spare) {
  if (length(x) == 1) "0" else as.character(x[-length(x)])
}

mul <- function(x, y) {
  x2 <- strsplit(as.character(as.numeric(paste0(x, collapse = "")) * y), "")[[1]]
  return (if (length(x2) <= 4) x2 else x)
}

div <- function(x, y) {
  strsplit(as.character(as.numeric(paste0(x, collapse = "")) %/% y), "")[[1]]
}

parse <- function(d) {
  d <- strsplit(gsub("\\[", "", gsub("\\]", "", d)), " ")[[1]]
  lapply(d, function(x) {
    if (grepl("->", x)) list("replace", strsplit(x, "->")[[1]])
    else if (grepl("/", x)) list("div", as.integer(gsub("/", "", x)))
    else if (grepl("\\*", x)) list("mul", as.integer(gsub("\\*", "", x)))
    else if (x %in% c("bksp", "oct")) list(x, NA)
    else list("append", x)
  })
}

search <- function(inst, val, steps) {
  hash <- paste0(c(val), collapse = "")
  hash_s <- paste0(hash, "_", steps)
  if (exists(hash_s, envir = done)) return()
  assign(hash_s, 1, envir = done)
  assign(hash, 1, envir = found)
  if (steps == 0) return()
  lapply(inst, function(x) {
    search(inst, do.call(x[[1]], c(list(val), x[[2]])), steps - 1)})
}

part1 <- function(d, n = 3) {
  found <<- new.env(parent = emptyenv())
  done <<- new.env(parent = emptyenv())
  search(d, "0", n)
  sum(as.numeric(ls(found)))
}

part2 <- function(d) {
  val <- n <- 4
  while(TRUE) {
    if ((val2 <- part1(d, (n <- n + 1))) == val) return(val)
    val <- val2
  }
}

d <- parse(rl("../inputs/input_5.txt"))
part1(d)
part2(d)
