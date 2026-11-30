# Cleaning

## Propósito

Descarga y limpieza de cada fuente. Un script por fuente y etapa.

## Contenido

- `00_download_eut2012.R`: descomprime la EUT 2012 desde `data/raw/Base EUT 2012.zip` en una carpeta temporal (si falta el .zip, lo baja del repositorio del autor).
- `01_clean_uso_tiempo.R`: lee la EUT 2012 y la Multipropósito 2019 y 2020 y calcula las horas semanales de ejercicio, los grupos de edad y la provincia.

Los scripts de limpieza dejan objetos en memoria, no archivos; los llama `code/analysis/01_describe_deporte.R`.

## Convención de nombres

`NN_download_<fuente>.R` y `NN_clean_<base>.R`.

## Dependencias

Lee `data/raw/`.
