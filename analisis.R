if (!dir.exists("resultados")) {
  dir.create("resultados")
}

datos <- read.csv("datos/practica.csv", stringsAsFactors = FALSE)

cat("Registros recibidos:", nrow(datos), "\n")
cat("Columnas:", paste(names(datos), collapse = ", "), "\n")
cat("IDs unicos:", length(unique(datos$id)) == nrow(datos), "\n")
cat("Horas >= 0:", all(datos$horas >= 0, na.rm = TRUE), "\n")
cat("Puntaje en [0, 20]:", all(datos$puntaje >= 0 & datos$puntaje <= 20, na.rm = TRUE), "\n")

excluidos <- datos[!complete.cases(datos), ]
cat("Registros excluidos:", nrow(excluidos), "| ID:", paste(excluidos$id, collapse = ", "), "\n")

pares <- datos[complete.cases(datos), ]
n_val <- nrow(pares)
cat("Registros analizados:", n_val, "\n")

resumen <- data.frame(
  variable = c("horas", "puntaje"),
  n = c(n_val, n_val),
  media = c(mean(pares$horas), mean(pares$puntaje)),
  de_muestral = c(sd(pares$horas), sd(pares$puntaje))
)
write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)

png("resultados/dispersion.png", width = 800, height = 600, res = 120)
plot(
  pares$horas, pares$puntaje,
  main = "Horas de practica en R vs. puntaje obtenido",
  xlab = "Horas semanales de practica en R",
  ylab = "Puntaje en evaluacion (0 - 20)",
  pch = 19, col = "#1f78b4", cex = 1.3
)
abline(lm(puntaje ~ horas, data = pares), col = "#d95f02", lwd = 2, lty = 2)
grid()
dev.off()

prueba <- cor.test(pares$horas, pares$puntaje, method = "pearson", alternative = "two.sided", conf.level = 0.95)

sink("resultados/correlacion.txt")
cat("Registros recibidos:", nrow(datos), "\n")
cat("Registros analizados (n):", n_val, "\n")
cat("Registro excluido por faltantes:", paste(excluidos$id, collapse = ", "), "\n\n")
print(resumen, row.names = FALSE)
cat("\nPrueba bilateral de Pearson (alfa = 0.05):\n")
print(prueba)
sink()

sink("resultados/sesion.txt")
sessionInfo()
sink()