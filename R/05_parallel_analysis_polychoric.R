suppressMessages(library(psych))
set.seed(20261218)
d <- read.csv("../data/sample1_efa_N393.csv", check.names = FALSE)
items <- c("m12", "m14", "m11", "m13", "m10", "m7", "m17", "m6", "m22", "m25", "m21", "m29", "m35", "m27", "m33", "m52", "m51", "m57", "m50", "m54", "m59")
X <- d[, items]
n <- nrow(X)
k <- ncol(X)
R <- polychoric(X, correct = 0)$rho
obs_pc <- eigen(R)$values
obs_fa <- fa(R, nfactors = 1, n.obs = n, fm = "pa", rotate = "none", warnings = FALSE)$values
nit <- 1000
sim_pc <- matrix(NA, nit, k)
sim_fa <- matrix(NA, nit, k)
for (i in 1:nit) {
  Xs <- as.data.frame(lapply(X, function(col) sample(col, n, replace = FALSE)))
  Rs <- suppressWarnings(polychoric(Xs, correct = 0)$rho)
  sim_pc[i, ] <- eigen(Rs)$values
  sim_fa[i, ] <- fa(Rs, nfactors = 1, n.obs = n, fm = "pa", rotate = "none", warnings = FALSE)$values
}
q95_pc <- apply(sim_pc, 2, quantile, .95)
q95_fa <- apply(sim_fa, 2, quantile, .95)
print(round(cbind(obs_fa, q95_fa, obs_pc, q95_pc)[1:6, ], 3))
print(c(sum(obs_fa > q95_fa), sum(obs_pc > q95_pc)))
