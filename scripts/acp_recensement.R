# Figure de la fiche ACP : application au Recensement 2021 (partie 5 du tutoriel)
# À lancer depuis la racine du site : source("scripts/acp_recensement.R")
# Source : Statistique Canada, Profil du recensement 2021 (98-401-X2021004)

library(FactoMineR)
library(factoextra)
library(ggplot2)

# Données
donnees_acp <- read.csv("data/base_finale_acp_canada.csv", check.names = FALSE)
X <- as.data.frame(donnees_acp[, -(1:2)])
X$province <- factor(X$province)
rownames(X) <- donnees_acp$DR

# ACP : la population et la province sont supplémentaires
acp_DR <- PCA(X, scale.unit = TRUE,
              quanti.sup = "Population 2021",
              quali.sup  = "province",
              ncp = 12, graph = FALSE)
print(round(acp_DR$eig[1:4, ], 2))

# Divisions de recensement et centre de chaque province (plan 1-2)
centres <- as.data.frame(acp_DR$quali.sup$coord)
centres$province <- rownames(centres)

graphe <- fviz_pca_ind(acp_DR, axes = c(1, 2), habillage = "province", label = "none",
                       title = "Divisions de recensement selon la province") +
  ggrepel::geom_text_repel(data = centres,
                           aes(x = centres[, 1], y = centres[, 2], label = province),
                           inherit.aes = FALSE, size = 3.5, fontface = "bold") +
  theme(plot.title = element_text(hjust = 0.5), legend.position = "none")

ggsave("realisations/figures/acp-recensement-provinces.png", graphe,
       width = 9, height = 7, dpi = 150)
