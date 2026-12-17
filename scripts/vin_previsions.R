# Prévision des ventes mensuelles de vin fortifié en Australie
# Données : ventes en milliers de litres, janvier 1980 à juillet 1995
# (Time Series Data Library de R. Hyndman, série « Fortified »)

library(forecast)
library(ggplot2)

# Données
donnees <- read.csv("data/vins_fortifies_australie.csv")
vins <- ts(donnees$ventes, start = c(1980, 1), frequency = 12)

# On retire 1995 (année incomplète)
vins <- window(vins, end = c(1994, 12))

# Transformation logarithmique
BoxCox.lambda(vins)  # proche de 0, donc on prend le log
lvins <- log(vins)

# Échantillons d'apprentissage et de test
train <- window(lvins, end = c(1992, 12))
test  <- window(lvins, start = c(1993, 1))
h <- length(test)

# Stationnarité après différenciation saisonnière
library(tseries)
adf.test(diff(train, lag = 12))
kpss.test(diff(train, lag = 12))

# Modèle SARIMA retenu
sarima <- Arima(train, order = c(1, 0, 0), seasonal = c(0, 1, 1))
summary(sarima)
Box.test(residuals(sarima), lag = 24, type = "Ljung-Box", fitdf = 2)

# Prévisions des différentes méthodes
prev_sarima <- forecast(sarima, h = h)
prev_ets    <- forecast(ets(train), h = h)
prev_tbats  <- forecast(tbats(train), h = h)
prev_stl    <- stlf(train, h = h)
prev_naive  <- naive(train, h = h)
prev_snaive <- snaive(train, h = h)
prev_mean   <- meanf(train, h = h)

# Erreurs sur l'échantillon de test
liste <- list(SARIMA = prev_sarima, ETS = prev_ets, TBATS = prev_tbats,
              STL = prev_stl, Naive = prev_naive, SNaive = prev_snaive,
              Mean = prev_mean)
erreurs <- t(sapply(liste, function(p) accuracy(p, test)["Test set", c("ME", "MAE", "RMSE", "MASE")]))
round(erreurs, 4)

# Figure : prévisions STL et valeurs observées (en milliers de litres)
graphe <- autoplot(exp(window(lvins, start = c(1988, 1))), series = "Observé") +
  autolayer(exp(prev_stl$mean), series = "Prévision STL") +
  autolayer(exp(prev_sarima$mean), series = "Prévision SARIMA") +
  labs(x = "Année", y = "Ventes (milliers de litres)", colour = "") +
  theme_minimal()
graphe
ggsave("realisations/figures/vin-previsions.png", graphe, width = 8, height = 4, dpi = 150)

# Figure : série complète
graphe_serie <- autoplot(vins) +
  labs(x = "Année", y = "Ventes (milliers de litres)") +
  theme_minimal()
ggsave("realisations/figures/vin-serie.png", graphe_serie, width = 8, height = 3.5, dpi = 150)
