# Calvin et al. - Aproximación a la cronología de las sepulturas en
# mampostería del Grupo Arqueológico de Los Millares (Almería): un
# análisis de su variabilidad a partir del estudio estadístico de las
# dataciones disponibles


# 1. CARGA DE LIBRERÍAS Y DATOS ################################################

library(rcarbon)
library(readr)
library(here)

dataciones <- read_delim(here("data", "dataciones.csv"),
  delim = ";",
  escape_double = FALSE,
  locale = locale(encoding = "macintosh"),
  trim_ws = TRUE
)

# Eliminamos las dataciones de CSIC-201A y CSIC-201B,
# que corresponden a muestras problemáticas (ver texto del artículo)
dataciones <- dataciones[which(dataciones$Labcode != "CSIC-201A" &
                                 dataciones$Labcode != "CSIC-201B"), ]

# 2. CALIBRACIÓN DE LAS DATACIONES #############################################

dat_calibradas <- calibrate(x = dataciones$C14, errors = dataciones$SD,
                            calCurves = "intcal20")

# 3. CÁLCULO DE LA SPD Y BINS ##################################################

# Cálculo de la SPD con bins cada 100 años
dat_bins <- binPrep(sites = dataciones$Sepultura, ages = dataciones$C14,
                    h = 100)

dat_spd_bins <- spd(dat_calibradas, bins = dat_bins, timeRange = c(5500, 2500))

# Agregación de las medianas dentro de cada bin
dat_bins_med <- binMed(x = dat_calibradas, bins = dat_bins)

# 4. CÁLCULO KDE ###############################################################

set.seed(12345)
dat_kde <- sampleDates(dat_calibradas, bins = dat_bins, nsim = 1000,
                       verbose = FALSE)

dat_ckde <- ckde(dat_kde, timeRange = c(5500, 2500), bw = 100)

# 5. GENERACIÓN GRÁFICO COMPUESTO SPD Y KDE (FIGURAS 5A Y 5B) #################

pdf(here("output", "Figuras_5A_5B.pdf"), width = 7, height = 9)
par(mfrow = c(2, 1))

# Figura 5A: SPD con media móvil
plot(dat_spd_bins, calendar = "BCAD",
     main = "SPD calibrada con media móvil de 100 años")
plot(dat_spd_bins, runm = 100, add = TRUE,
     type = "simple", col = "darkorange",
     lwd = 1.5, lty = 1, calendar = "BCAD")
barCodes(1950 - dat_bins_med, yrng = c(0, 0.0030),
         col = "darkorange", lwd = 0.005)

# Figura 5B: KDE
plot(dat_ckde, type = "envelope",
     calendar = "BCAD",
     line.type = 1,
     line.col = "#FF8C00",
     lwd = 1,
     main = "Distribución KDE calibrada")

dev.off()

# 6. SPD POR TIPO DE CUBIERTA ##################################################

spd_cubierta <- stackspd(x = dat_calibradas, group = dataciones$Tipo,
                         timeRange = c(5500, 2500),
                         bins = dat_bins, runm = 100, verbose = FALSE)

# 7. SPD POR GRUPO ARQUITECTÓNICO ##############################################

spd_grupos <- stackspd(x = dat_calibradas, group = dataciones$Grupo,
                       timeRange = c(5500, 2500),
                       bins = dat_bins, runm = 100, verbose = FALSE)

# 8. GENERACIÓN GRÁFICO COMPUESTO SPDS (FIGURAS 6A Y 6B) ######################

pdf(here("output", "Figuras_6A_6B.pdf"), width = 7, height = 9)
par(mfrow = c(2, 1))

# Figura 6A: SPD por tipo de cubierta
plot(spd_cubierta, type = "lines", calendar = "BCAD", lwd = 2)
title("SPD calibrada por tipo de cubierta (m.m. 100 años)")

# Figura 6B: SPD por grupo arquitectónico
plot(spd_grupos, type = "lines", calendar = "BCAD", lwd = 2)
title("SPD calibrada por grupo arquitectónico (m.m. 100 años)")

dev.off()
