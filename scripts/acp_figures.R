# Figures de la fiche ACP, refaites avec le code du tutoriel (partie 3)
# À lancer depuis la racine du site : source("scripts/acp_figures.R")

library(FactoMineR)
data(decathlon, package = "FactoMineR")
sortie <- "realisations/figures"

# Préparation (comme scripts/02_preparation_decathlon.R du projet d'équipe)
donnees_deca <- decathlon
names(donnees_deca) <- c("100m", "Longueur", "Poids", "Hauteur", "400m", "110m haies",
                         "Disque", "Perche", "Javelot", "1500m",
                         "Classement", "Points", "Competition")
donnees_deca$Competition <- ifelse(donnees_deca$Competition == "OlympicG", "JO", "Decastar")
donnees_deca <- data.frame(athlete = rownames(decathlon), donnees_deca, check.names = FALSE)

# Données
X_mo <- donnees_deca[, 2:11]
rownames(X_mo) <- donnees_deca$athlete
pts_mo  <- donnees_deca$Points
comp_mo <- factor(donnees_deca$Competition)

# ACP en R de base
n_mo <- nrow(X_mo)
p_mo <- ncol(X_mo)
ecart_type_n    <- function(x) sqrt(mean((x - mean(x))^2))
centrer_reduire <- function(x) (x - mean(x)) / ecart_type_n(x)
Z_mo <- apply(X_mo, 2, centrer_reduire)
R_mo <- t(Z_mo) %*% Z_mo / n_mo
diag_mo <- eigen(R_mo, symmetric = TRUE)
vp_mo <- diag_mo$values
signes <- sign(colSums(diag_mo$vectors))
U_mo <- diag_mo$vectors %*% diag(signes)
rownames(U_mo) <- colnames(X_mo)
inertie_mo <- 100 * vp_mo / sum(vp_mo)
F_mo <- Z_mo %*% U_mo
G_mo <- U_mo %*% diag(sqrt(vp_mo))
z_pts_mo <- centrer_reduire(pts_mo)
G_pts_mo <- as.vector(t(z_pts_mo) %*% F_mo) / n_mo / sqrt(vp_mo)

# Figure 1 : part de variance par axe
png(file.path(sortie, "acp-eboulis.png"), width = 8, height = 5, units = "in", res = 150)
pos_barres <- barplot(inertie_mo, names.arg = 1:p_mo, col = "#2E6DA4",
                      ylim = c(0, 40), xlab = "Axe",
                      ylab = "Part de variance expliquée (%)",
                      main = "Part de variance expliquée par axe (décathlon)")
etiquettes <- formatC(inertie_mo, digits = 1, format = "f", decimal.mark = ",")
text(pos_barres, inertie_mo, labels = paste(etiquettes, "%"), pos = 3, cex = 0.75)
dev.off()

# Figure 2 : nuage des performances
png(file.path(sortie, "acp-nuage-individus.png"), width = 9, height = 7, units = "in", res = 150)
axes <- c(1, 2)
F_plan   <- F_mo[, axes]
titres   <- paste0("Axe ", axes, " (", round(inertie_mo[axes], 1), " %)")
couleurs <- ifelse(comp_mo == "JO", "#2E6DA4", "#A34700")
plot(F_plan, asp = 1, pch = 19, col = couleurs,
     xlab = titres[1], ylab = titres[2],
     main = "Nuage des performances au décathlon")
abline(h = 0, v = 0, col = "grey70", lty = 2)
legend("bottomright", c("JO", "Décastar"), col = c("#2E6DA4", "#A34700"),
       pch = 19, bty = "n")
loin <- order(rowSums(F_plan^2), decreasing = TRUE)[1:8]
text(F_plan[loin, ], labels = rownames(F_plan)[loin],
     pos = rep(c(3, 1, 4), length.out = 8), cex = 0.7)
dev.off()

# Figure 3 : cercle des corrélations
png(file.path(sortie, "acp-cercle-correlations.png"), width = 8, height = 8, units = "in", res = 150)
G_plan <- G_mo[, axes]
plot(NULL, xlim = c(-1.2, 1.2), ylim = c(-1.2, 1.2), asp = 1,
     xlab = titres[1], ylab = titres[2], main = "Cercle des corrélations (décathlon)")
angle <- seq(0, 2 * pi, length.out = 200)
lines(cos(angle), sin(angle), col = "grey50")
abline(h = 0, v = 0, col = "grey70", lty = 2)
arrows(0, 0, G_plan[, 1], G_plan[, 2], length = 0.08, col = "#007F68")
text(G_plan, labels = rownames(G_plan), cex = 0.75,
     pos = ifelse(G_plan[, 1] >= 0, 4, 2))
arrows(0, 0, G_pts_mo[axes[1]], G_pts_mo[axes[2]], length = 0.08, lty = 2, lwd = 2, col = "#A34700")
text(G_pts_mo[axes[1]], G_pts_mo[axes[2]], "Points (supp.)", pos = 1, cex = 0.75, col = "#A34700")
dev.off()

# Contrôle avec FactoMineR
verif <- PCA(X_mo, scale.unit = TRUE, ncp = 10, graph = FALSE)
print(all.equal(verif$eig[, 1], vp_mo, check.attributes = FALSE))
print(round(cumsum(inertie_mo)[1:4], 2))
