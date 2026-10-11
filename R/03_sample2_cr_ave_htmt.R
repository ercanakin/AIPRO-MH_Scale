out <- sub("\r$", "", readLines("../mplus/01_cfa3_wlsmv.out"))
items <- c(paste0("AIB", 1:8), paste0("SA", 1:7), paste0("PDE", 1:6))
fac <- list(AIB = paste0("AIB", 1:8), SA = paste0("SA", 1:7), PDE = paste0("PDE", 1:6))
s <- grep("^STDYX Standardization", out)[1]
blk <- out[s:length(out)]
lam <- sapply(items, function(it) {
  i <- which(sapply(strsplit(trimws(blk), "\\s+"), `[`, 1) == it)[1]
  as.numeric(strsplit(trimws(blk[i]), "\\s+")[[1]][2])
})
cr  <- sapply(fac, function(v) sum(lam[v])^2 / (sum(lam[v])^2 + sum(1 - lam[v]^2)))
ave <- sapply(fac, function(v) mean(lam[v]^2))
print(round(lam, 3)); print(round(cr, 3)); print(round(ave, 3)); print(round(sqrt(ave), 3))
p0 <- grep("ESTIMATED SAMPLE STATISTICS", out)[1]
p1 <- grep("^MODEL FIT INFORMATION", out)[1]
hdr <- grep("CORRELATION MATRIX", out)
hdr <- hdr[hdr > p0 & hdr < p1]
R <- diag(1, 21); dimnames(R) <- list(items, items)
for (h in hdr) {
  cols <- strsplit(trimws(out[h + 1]), "\\s+")[[1]]
  j <- h + 3
  while (j <= length(out) && trimws(out[j]) != "") {
    v <- strsplit(trimws(out[j]), "\\s+")[[1]]
    if (length(v) > 1) R[v[1], cols[seq_along(v[-1])]] <- as.numeric(v[-1])
    j <- j + 1
  }
}
R[upper.tri(R)] <- t(R)[upper.tri(R)]
htmt <- function(a, b) {
  het <- mean(abs(R[a, b]))
  ma <- mean(abs(R[a, a][upper.tri(R[a, a])])); mb <- mean(abs(R[b, b][upper.tri(R[b, b])]))
  het / sqrt(ma * mb)
}
print(round(c(AIB_SA = htmt(fac$AIB, fac$SA), AIB_PDE = htmt(fac$AIB, fac$PDE), SA_PDE = htmt(fac$SA, fac$PDE)), 3))
