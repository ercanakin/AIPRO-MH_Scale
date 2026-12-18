suppressMessages({library(psych); library(GPArotation)})
d <- read.csv("../data/sample1_efa_N393.csv", check.names = FALSE)
AIB <- c("m12", "m14", "m11", "m13", "m10", "m7", "m17", "m6")
SA  <- c("m22", "m25", "m21", "m29", "m35", "m27", "m33")
PDE <- c("m52", "m51", "m57", "m50", "m54", "m59")
items <- c(AIB, SA, PDE)
X <- d[, items]
n <- nrow(X)
R <- polychoric(X, correct = 0)$rho
k <- KMO(R)
print(k$MSA); print(range(k$MSAi)); print(cortest.bartlett(R, n = n))
print(eigen(R)$values[1:6])
v <- vss(R, n = 6, n.obs = n, fm = "pa", rotate = "oblimin", plot = FALSE)
print(round(v$map[1:6], 4)); print(which.min(v$map[1:6]))
f3 <- fa(R, nfactors = 3, n.obs = n, fm = "pa", rotate = "oblimin")
L <- unclass(f3$loadings)
prim <- apply(abs(L), 1, max)
sec  <- apply(abs(L), 1, function(r) sort(r, decreasing = TRUE)[2])
print(round(L, 3)); print(round(f3$communality, 3)); print(round(f3$Phi, 3))
print(range(prim)); print(max(sec)); print(min(prim - sec)); print(any(f3$communality >= 1))
print(c(chi = f3$STATISTIC, df = f3$dof, RMSEA = f3$RMSEA[1:3], TLI = f3$TLI, BIC = f3$BIC, RMSR = f3$rms))
fp <- fa(X, nfactors = 3, fm = "pa", rotate = "oblimin")
A <- unclass(fp$loadings)
print(round(t(A) %*% L / sqrt(outer(colSums(A^2), colSums(L^2))), 4))
for (m in c(2, 4)) {
  f <- fa(R, nfactors = m, n.obs = n, fm = "pa", rotate = "oblimin")
  print(round(unclass(f$loadings), 3))
  print(c(chi = f$STATISTIC, df = f$dof, RMSEA = f$RMSEA[1], TLI = f$TLI, BIC = f$BIC, RMSR = f$rms, heywood = any(f$communality >= 1)))
}
ord <- function(v) {
  Rv <- polychoric(X[, v], correct = 0)$rho
  c(alpha = psych::alpha(Rv, n.obs = n)$total$raw_alpha,
    omega = suppressWarnings(psych::omega(Rv, nfactors = 1, n.obs = n, plot = FALSE))$omega.tot)
}
print(round(rbind(AIB = ord(AIB), SA = ord(SA), PDE = ord(PDE)), 3))
