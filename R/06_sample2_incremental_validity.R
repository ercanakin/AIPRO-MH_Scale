suppressMessages(library(pROC))
d <- read.csv("../data/sample2_cfa_N241.csv")
d <- d[!is.na(d$AIAS_mean), ]
cat("n =", nrow(d), " users =", sum(d$ai_use == 1), " non-users =", sum(d$ai_use == 0), "\n")
z <- function(x) as.numeric(scale(x))
d$A <- z(d$AIAS_mean); d$B <- z(d$AIB_sum); d$S <- z(d$SA_sum); d$P <- z(d$PDE_sum)
m0 <- glm(ai_use ~ 1, data = d, family = binomial)
m1 <- glm(ai_use ~ A, data = d, family = binomial)
m2 <- glm(ai_use ~ A + B + S + P, data = d, family = binomial)
nag <- function(m) { n <- nrow(d); r2 <- 1 - exp((m$deviance - m0$deviance) / n); r2 / (1 - exp(-m0$deviance / n)) }
pr <- function(m) { co <- coef(summary(m)); ci <- suppressMessages(confint.default(m)); data.frame(OR = round(exp(co[, 1]), 3), lo = round(exp(ci[, 1]), 3), hi = round(exp(ci[, 2]), 3), p = round(co[, 4], 4)) }
cat("Step 1 LR chi2(1) =", round(m0$deviance - m1$deviance, 3), " p =", signif(pchisq(m0$deviance - m1$deviance, 1, lower.tail = FALSE), 3), " Nagelkerke R2 =", round(nag(m1), 4), " AUC =", round(as.numeric(auc(d$ai_use, fitted(m1))), 4), "\n")
print(pr(m1))
cat("Step 2 LR chi2(3) =", round(m1$deviance - m2$deviance, 3), " p =", signif(pchisq(m1$deviance - m2$deviance, 3, lower.tail = FALSE), 3), " Nagelkerke R2 =", round(nag(m2), 4), " AUC =", round(as.numeric(auc(d$ai_use, fitted(m2))), 4), "\n")
print(pr(m2))
X <- model.matrix(m2)[, -1]
cat("VIF:\n"); print(round(diag(solve(cor(X))), 3))
