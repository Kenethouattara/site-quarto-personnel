# Site Quarto personnel - Fahd Keneth Ouattara

C'est mon site personnel pour le cours STT-4230/6230 à l'Université Laval. Je l'ai fait avec
Quarto, je fais le rendu dans le dossier `docs/` et je le publie avec GitHub Pages
(branche `main`, dossier `/docs`).

- Mon site : https://kenethouattara.github.io/site-quarto-personnel/
- Mon dépôt : https://github.com/Kenethouattara/site-quarto-personnel
- Réalisation commentée 1 (mon portfolio, semaine 6, graphiques avec `ggplot2`) :
  `realisations/portfolio-individuel.qmd`
- Réalisation commentée 2 (notre projet d'équipe, le tutoriel sur l'ACP, avec la
  justification technique STT-6230) : `realisations/projet-equipe-acp.qmd`

## Ce qu'il y a dans le dépôt

```
_quarto.yml                          la configuration : menu, thème, sortie dans docs/
theme.scss, styles.css               les couleurs, la police et la mise en page
index.qmd                            la page d'accueil avec ses six sections et mes projets
cv.qmd                               mon CV en ligne
files/cv-fahd-ouattara.pdf           mon CV en PDF (juste mon courriel, pas de téléphone)
realisations.qmd                     tous mes projets, qu'on peut filtrer par catégorie
realisations/*.qmd                   une fiche pour chaque projet
realisations/figures/                les figures des fiches
images/                              mon monogramme et les vignettes des projets
scripts/                             mes scripts R pour refaire les figures et vérifier les calculs
data/                                les données publiques utilisées par ces scripts
reflexion.qmd                        ma réflexion
references.qmd                       mes références
.nojekyll                            pour que GitHub Pages n'utilise pas Jekyll
docs/                                le site généré par quarto render
```

## Comment j'ai fait le site

### 1. Je suis parti du gabarit

J'ai commencé avec le gabarit du cours. Ensuite, j'ai réfléchi à ce que je voulais montrer :
mon parcours, mes compétences et surtout mes projets. Pour chaque projet, j'ai fait une fiche,
et j'ai gardé la même structure partout : le contexte, ce que j'ai fait, les méthodes, ce que
j'ai vérifié, ce que ça montre, et les limites.

### 2. J'ai fait l'accueil comme un portfolio

Je voulais que la page d'accueil ressemble à un vrai portfolio. Il y a d'abord une présentation,
puis six parties : À propos, Expériences, Projets, Compétences, Formation et Contact. Mes projets
s'affichent sous forme de cartes. Pour ça, j'utilise un *listing* Quarto : il prend le titre, la
description, les catégories et l'image de chaque fiche et il construit la grille tout seul. Donc
quand je veux ajouter un projet, je crée sa fiche et je l'ajoute dans la liste `contents` de
`index.qmd`.

### 3. J'ai écrit les fiches de mes projets

- **Portfolio (semaine 6)** : mon portfolio est un dépôt privé. Je ne le republie pas, je montre
  plutôt une version résumée avec une figure. Les données `quakes` viennent avec R, donc je peux
  les montrer.
- **Tutoriel ACP** : j'explique ma partie, c'est-à-dire les parties 3 et 4. Je montre un petit
  extrait de mon code et trois figures. J'ai vérifié mon calcul fait en R de base avec
  `FactoMineR::PCA()`.
- **TALN, détection routière et stage au HCP** : je les ai résumés à partir de mes rapports, de
  mon notebook et de notre poster, avec les principaux résultats.
- **Lacs du Québec** : je n'ai plus les données de ce projet. Donc j'ai juste décrit l'objectif,
  les méthodes et les compétences, sans mettre de résultats.
- **Ventes de vin en Australie** : j'avais perdu mes données, mais mon rapport sur Overleaf
  disait quelle série j'avais utilisée. C'est la série « Fortified » de la *Time Series Data
  Library* de Hyndman. Je l'ai récupérée (`data/vins_fortifies_australie.csv`) et j'ai refait
  l'analyse dans `scripts/vin_previsions.R`, avec le même découpage que dans mon devoir
  (apprentissage de 1980 à 1992, test sur 1993 et 1994). Je retrouve le même classement des
  méthodes : STL reste la meilleure.

### 4. J'ai ajouté mon CV

Mon CV est sur la page `cv.qmd` et aussi en PDF dans `files/`. Comme le site est public, j'ai
laissé seulement mon courriel, pas mon numéro de téléphone. J'ai mis `files/` dans `resources`
(dans `_quarto.yml`) pour que Quarto copie le PDF dans `docs/` quand je fais le rendu.

### 5. Je fais le rendu et je publie

Dans le **Terminal** de RStudio, dans le dossier où il y a `_quarto.yml`, je lance :

```bash
quarto render
git add -A
git commit -m "Mise à jour du site personnel"
git push
```

La première fois, j'ai aussi réglé GitHub Pages : Settings, puis Pages, Deploy from a branch,
`main` et `/docs`, puis Save.

## Les problèmes que j'ai rencontrés

| Problème | Pourquoi | Ce que j'ai fait |
|---|---|---|
| `fatal: destination path ... already exists` quand je clonais | j'avais déjà un dossier avec le même nom | j'ai renommé l'ancien dossier et j'ai cloné de nouveau |
| `Erreur : symbole inattendu dans "quarto render"` | je tapais la commande dans la **Console** R | je l'ai tapée dans le **Terminal** de RStudio |
| Dans Settings, Pages, je voyais seulement `None` comme branche | mon dépôt était vide : j'avais fait le commit, mais pas le push (`upstream is gone`) | j'ai fait `git push -u origin main` pour créer la branche `main` sur GitHub |
| Page 404 sur GitHub Pages | GitHub ne trouvait pas `index.html` | j'ai vérifié `main` et `/docs` dans Pages, et que `docs/index.html` était bien poussé |
| La mise en forme ne marchait pas en ligne | GitHub Pages utilise Jekyll, qui ignore certains dossiers de Quarto | j'ai ajouté le fichier vide `.nojekyll` |
| Je n'avais plus les données de certains projets | données perdues | pour les lacs, une fiche descriptive sans résultats inventés ; pour le vin, j'ai retrouvé la série publique et refait l'analyse |

## Comment je vérifie mon code

Le code dans les fiches est seulement affiché, il ne tourne pas pendant le rendu. Pour être sûr
qu'il est juste, je fais ceci :

- **ACP** : les extraits viennent de `reports/tutoriel_acp.Rmd` dans notre projet d'équipe
  (parties 3.2, 3.4 et 3.7). Dans la Console R, je lance `source("scripts/acp_figures.R")`. Il
  refait les trois figures et affiche `TRUE` (mêmes valeurs propres que `PCA()`) et
  `32.72 50.09 64.14 74.71` (la variance cumulée des 4 premiers axes). Ensuite
  `source("scripts/acp_recensement.R")` donne les valeurs propres du recensement (37,62 %,
  27,66 % et 15,29 %, donc 80,57 % pour 3 axes) et refait la figure des provinces. Il faut les
  packages FactoMineR, factoextra et ggplot2.
- **Vin** : je lance `source("scripts/vin_previsions.R")` (packages forecast, tseries et
  ggplot2). Dans le tableau des erreurs, STL doit avoir la plus petite RMSE, `0.1092`. Le script
  refait aussi les figures `vin-serie.png` et `vin-previsions.png`.
- **TALN** : l'extrait vient de mon notebook `rag.ipynb` (les fonctions `retrieve_candidates`
  et `rerank`).
- **Tout le site** : quand je lance `quarto render` dans le Terminal, ça doit finir par
  `Output created: docs/index.html`, sans `ERROR`.

## Références

Toutes mes références sont sur la page `references.qmd` : le cours, les données que j'ai
utilisées (quakes, decathlon, recensement 2021, RDD2022, photos de drone de la Forêt
Montmorency, série des vins de Hyndman, Banque mondiale, Alpaca) et le portfolio dont je me
suis inspiré pour mon site : https://djamal029.github.io/portfolio-markdown-templates/y/fr/index.html

Pour construire mon portfolio, je me suis aussi appuyé sur ces ressources :

- Bryer, J. (2025). *Building a portfolio with GitHub and Quarto*.
  [jbryer.github.io/portfoliotalk](https://jbryer.github.io/portfoliotalk/posts/2025-02-19-Github_Portfolio.html)
- Menghani, D. (2023). *Create your data science portfolio with Quarto* (Posit Meetup).
  [opensource.posit.co](https://opensource.posit.co/resources/videos/2023-01-24_meetup-deepsha-menghani-microsoft-create-your-data-science-portfolio-with-quarto/)
- Handel, A. *Portfolio Creation* (cours Modern Data Science Tools).
  [andreashandel.github.io/mds-tools](https://andreashandel.github.io/mds-tools/courses/fc6-portfolio-creation/portfolio-creation/portfolio-creation.html)
- Timbers, T., Ostblom, J., Lee, M. et al. *Reproducible and Trustworthy Workflows for Data
  Science*, chapitre « Quarto and GitHub Pages ». UBC.
  [ubc-dsci.github.io](https://ubc-dsci.github.io/reproducible-and-trustworthy-workflows-for-data-science/lectures/930-quarto-ghpages.html)
- Sandve, G. K., Nekrutenko, A., Taylor, J. et Hovig, E. (2013). Ten Simple Rules for
  Reproducible Computational Research. *PLOS Computational Biology*, 9(10), e1003285.
  [doi:10.1371/journal.pcbi.1003285](https://doi.org/10.1371/journal.pcbi.1003285)
- Wilson, G., Bryan, J., Cranston, K., Kitzes, J., Nederbragt, L. et Teal, T. K. (2017). Good
  enough practices in scientific computing. *PLOS Computational Biology*, 13(6), e1005510.
  [doi:10.1371/journal.pcbi.1005510](https://doi.org/10.1371/journal.pcbi.1005510)



## Déclaration de l'utilisation de l'IA

Je reconnais avoir utiliser le chatgpt du cours ainsi que celui d'open IA à des fins 
de compréhension de code  de la génération et du déploiement d'un site quarto.
