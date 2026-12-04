# ============================================================
# Exportar los datos de los gráficos interactivos
# Author: Daniel Sánchez Pazmiño
# Purpose: Recalcular los promedios de horas semanales de ejercicio de los
#   tres gráficos del artículo con el diseño muestral de
#   01_describe_deporte.R, y escribirlos como JSON para los gráficos de
#   Observable Plot del sitio de El Quantificador.
# Inputs:  data/raw/Base EUT 2012.zip, data/raw/201912_multibdd_personas.sav.csv,
#   data/raw/202012_multibdd_personas.csv,
#   data/raw/202012_multibdd_educación_actfisica_tics.csv (leídos por
#   code/cleaning/00_download_eut2012.R y code/cleaning/01_clean_uso_tiempo.R)
# Outputs: outputs/observable/grafico1.json a outputs/observable/grafico3.json
# ============================================================

# 0. Setup ----

library(tidyverse)
library(srvyr)
library(jsonlite)

article_slug <- "deportes-2023"
source_script <- "code/analysis/02_export_observable_json.R"
output_dir <- "outputs/observable"

sex_palette <- list("Hombre" = "#647A8F", "Mujer" = "#FFAC8E")
provinces <- c("Azuay", "Guayas", "Pichincha")

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# 1. Read inputs ----

# La limpieza deja en el entorno las tres bases por persona con las horas
# semanales de ejercicio (t_horas_deporte), el grupo de edad y la provincia.

source("code/cleaning/00_download_eut2012.R")
source("code/cleaning/01_clean_uso_tiempo.R")

# 2. Prepare data ----

# El diseño muestral de cada encuesta es el de 01_describe_deporte.R.

survey_designs <- list(
  "2012" = UT111_UT2012 |>
    as_survey_design(ids = id_upm, strata = dominio, weights = fexp, nest = TRUE),
  "2019" = S6P4_UT2019 |>
    as_survey_design(ids = upm, strata = estrato, weights = fexp, nest = TRUE),
  "2020" = S6P4_UT2020 |>
    as_survey_design(ids = upm, strata = estrato, weights = fexp, nest = TRUE)
)

# 3. Calculate estimates ----

# Promedio de horas con su error estándar por año y grupo; el intervalo es
# media ± 1,96 errores estándar, como en las barras de error publicadas.

survey_means <- function(group_vars) {
  survey_designs |>
    imap(\(design, survey_year) {
      design |>
        group_by(!!!syms(group_vars)) |>
        summarise(media = survey_mean(t_horas_deporte, vartype = "se", na.rm = TRUE)) |>
        ungroup() |>
        mutate(anio = survey_year)
    }) |>
    list_rbind() |>
    mutate(
      across(all_of(group_vars), as.character),
      li = round(media - 1.96 * media_se, 3),
      ls = round(media + 1.96 * media_se, 3),
      etiqueta = str_replace(as.character(round(media, 2)), fixed("."), ","),
      media = round(media, 3)
    ) |>
    select(anio, all_of(group_vars), media, li, ls, etiqueta)
}

by_sex <- survey_means("sexo")

by_age_sex <-
  survey_means(c("edad_rango", "sexo")) |>
  filter(edad_rango != "Edad entre 0 y 11 años")

by_province_sex <-
  survey_means(c("prov", "sexo")) |>
  filter(prov %in% provinces)

# 4. Write outputs ----

note <- "Nota: Las barras de error representan intervalos de confianza de 95% para la media"
sources <- paste(
  "Fuente: Encuesta Específica de Uso del Tiempo (EUT) 2012,",
  "Encuesta Multipropósito 2019 y Encuesta Multipropósito 2020."
)

hour_tips <- list(
  list(field = "media", label = "Promedio de horas", format = "decimal2"),
  list(field = "li", label = "Límite inferior (IC 95%)", format = "decimal2"),
  list(field = "ls", label = "Límite superior (IC 95%)", format = "decimal2")
)

age_order <- c(
  "Edad entre 12 y 19 años", "Edad entre 20 y 29 años", "Edad entre 30 y 39 años",
  "Edad entre 40 y 49 años", "Edad entre 50 y 59 años", "Edad entre 60 y 69 años",
  "Edad mayor a 70 años"
)

charts <- list(
  grafico1 = list(
    id = paste0(article_slug, "-grafico1"),
    kind = "facet-bar",
    config = list(
      heading = list(
        title = "Promedio de horas semanales en hacer ejercicio o practicar algún deporte en 2012, 2019, y 2020 (por sexo)"
      ),
      source_note = paste(sources, note),
      facet = "anio",
      x = "sexo",
      y = "media",
      low = "li",
      high = "ls",
      label = "etiqueta",
      value_format = "decimal2",
      y_domain = c(0, 1.3),
      palette = sex_palette,
      legend = TRUE,
      tip_fields = c(
        list(list(field = "anio", label = "Año"), list(field = "sexo", label = "Sexo")),
        hour_tips
      )
    ),
    source_script = source_script,
    data = by_sex
  ),
  grafico2 = list(
    id = paste0(article_slug, "-grafico2"),
    kind = "facet-bar",
    config = list(
      heading = list(
        title = "Promedio de horas semanales en hacer ejercicio o practicar algún deporte en 2012, 2019, y 2020 (por grupo de edad y por sexo)"
      ),
      source_note = paste(sources, note),
      facet = "anio",
      horizontal = TRUE,
      x = "edad_rango",
      x_order = age_order,
      series = "sexo",
      series_order = c("Mujer", "Hombre"),
      y = "media",
      low = "li",
      high = "ls",
      label = "etiqueta",
      value_format = "decimal2",
      y_domain = c(0, 2.5),
      palette = sex_palette,
      columns = 1,
      category_mobile_labels = set_names(
        c("12 a 19 años", "20 a 29 años", "30 a 39 años", "40 a 49 años",
          "50 a 59 años", "60 a 69 años", "70 años o más"),
        age_order
      ) |> as.list(),
      tip_fields = c(
        list(
          list(field = "anio", label = "Año"),
          list(field = "edad_rango", label = "Grupo de edad"),
          list(field = "sexo", label = "Sexo")
        ),
        hour_tips
      )
    ),
    source_script = source_script,
    data = by_age_sex
  ),
  grafico3 = list(
    id = paste0(article_slug, "-grafico3"),
    kind = "facet-bar",
    config = list(
      heading = list(
        title = "Promedio de horas semanales en hacer ejercicio o practicar algún deporte en 2012, 2019, y 2020 (por provincia y por sexo)"
      ),
      source_note = paste(sources, note),
      facet = "anio",
      x = "prov",
      x_order = provinces,
      series = "sexo",
      series_order = c("Hombre", "Mujer"),
      y = "media",
      low = "li",
      high = "ls",
      label = "etiqueta",
      value_format = "decimal2",
      y_domain = c(0, 2.4),
      palette = sex_palette,
      tip_fields = c(
        list(
          list(field = "anio", label = "Año"),
          list(field = "prov", label = "Provincia"),
          list(field = "sexo", label = "Sexo")
        ),
        hour_tips
      )
    ),
    source_script = source_script,
    data = by_province_sex
  )
)

walk2(
  charts,
  names(charts),
  \(chart, chart_name) {
    write_json(
      chart,
      file.path(output_dir, paste0(chart_name, ".json")),
      auto_unbox = TRUE,
      pretty = TRUE,
      digits = NA
    )
  }
)
