# ============================================================
# Reproducir el artículo
# Author: Christian Salas Márquez
# Purpose: Ejecutar en orden los scripts de descarga, limpieza y análisis
#   desde la raíz del repositorio. Ver el artículo es un paso aparte,
#   documentado en README.md.
# Inputs:  Los scripts de code/cleaning y code/analysis
# Outputs: figuras en outputs/graphs/ y registro en outputs/tables/
# ============================================================

# 0. Setup ----

library(purrr)

# El script de análisis llama, en el orden original del autor, a
# 00_download_eut2012.R y 01_clean_uso_tiempo.R con source(), porque usa los
# objetos que estos crean. Por eso no se repiten aquí.

pipeline_scripts <- c(
  "code/analysis/01_describe_deporte.R"
)

# 1. Run the pipeline ----

# Cada script corre en su propio entorno para que los objetos no pasen de
# un paso a otro; un stop() en cualquier script detiene la corrida.

walk(
  pipeline_scripts,
  \(pipeline_script) {
    source(pipeline_script, local = new.env(), encoding = "UTF-8")
  }
)

# 2. Write run record ----

dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

writeLines(
  capture.output(sessionInfo()),
  "outputs/tables/session_info.txt"
)

message("Pipeline completo. Revisa outputs/graphs/.")
