# Práctica Calificada 4 — Flujo Reproducible en R y GitHub

Análisis estadístico reproducible de la relación entre horas de práctica en R y puntaje obtenido, gestionado mediante control de versiones en RStudio y GitHub.

## Integrante

* Jhoana Lisseth Palomino Tinco

## Estructura del repositorio

* `PC04_Palomino-Tinco-Jhoana.Rproj`: Archivo de proyecto de RStudio.
* `datos/practica.csv`: Conjunto de datos de entrada (11 registros, `E01` a `E11`).
* `analisis.R`: Script principal de validación, limpieza, análisis descriptivo, correlación y visualización.
* `resultados/`: Carpeta de salidas generadas localmente por el script (`resumen.csv`, `dispersion.png`, `correlacion.txt`, `sesion.txt`), excluida del repositorio mediante `.gitignore`.
* `.gitignore`: Reglas de exclusión para archivos temporales de R/RStudio y salidas locales.

## Cómo reproducir el análisis

1. Clonar este repositorio desde GitHub:
   ```bash
   git clone [https://github.com/Jhoana-P/PC04_Palomino-Tinco-Jhoana.git](https://github.com/Jhoana-P/PC04_Palomino-Tinco-Jhoana.git)
