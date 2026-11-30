# Ficha del artículo

Completa esta ficha al crear el repositorio y mantenla al día. Es el único
lugar con datos propios del artículo; el README es igual en todos los
repositorios.

## Identificación

- **Título:** Uso del tiempo: ¿cuántas horas semanales dedican los ecuatorianos a la actividad física?
- **Autoría:** Christian Salas Márquez
- **Fecha de publicación:** 2023-06-02
- **Artículo publicado:** https://elquantificador.org/post/valores/2023-06-02-uso-del-tiempo-deportes/
- **Categoría:** Valores y comportamiento
- **Edición:** Febrero - Agosto 2023

## Estado

Publicado el 2023-06-02 (el `.Rmd` del repositorio está fechado el
2023-05-15). El texto publicado está en `article/index.md` y el PDF en
`pdf/articulos/2023-06-02-actividad-fisica.pdf`. El repositorio se adaptó a la
plantilla en noviembre de 2026: `Rscript MASTER.R` corre de punta a punta con
los datos versionados y reproduce los tres gráficos del artículo con los mismos
valores. Las figuras de `outputs/graphs/` no se copian a `article/images/`.

## Pregunta y alcance

El artículo estudia cuántas horas semanales dedican los ecuatorianos al
ejercicio o al deporte y las compara con el tiempo que recomienda la OMS. Usa
la Encuesta Específica de Uso del Tiempo 2012 y la Encuesta Nacional
Multipropósito de Hogares de diciembre de 2019 y de diciembre de 2020, con
cobertura nacional. La unidad de análisis es la persona, y los resultados se
desagregan por sexo, grupo de edad y, para Azuay, Guayas y Pichincha, por provincia.

## Requisitos

- R 4.5.2 (versión con la que se verificó la corrida).
- Paquetes de R: foreign, grid, gridExtra (2.3), haven (2.5.5), patchwork
  (1.3.2), purrr (1.2.1), radiant.data, readr, srvyr, survey (4.5), tidyverse
  (2.0.0).
- No hay pasos manuales: todos los insumos están en `data/raw/`.

## Fuentes de datos

| Fuente | Institución | Periodo | Acceso | Script |
|---|---|---|---|---|
| Encuesta Específica de Uso del Tiempo (EUT) | INEC | 2012 | Versionada en `data/raw/Base EUT 2012.zip`; si falta, se baja del GitHub del autor | `code/cleaning/00_download_eut2012.R` |
| Encuesta Nacional Multipropósito de Hogares, personas | INEC | Diciembre 2019 | Versionada en `data/raw/`; si falta, se baja del GitHub del autor | `code/cleaning/01_clean_uso_tiempo.R` |
| Encuesta Nacional Multipropósito de Hogares, personas y educación, actividad física y TIC | INEC | Diciembre 2020 | Versionadas en `data/raw/`; si faltan, se bajan del GitHub del autor | `code/cleaning/01_clean_uso_tiempo.R` |

Enlaces oficiales citados en el artículo: EUT 2012,
https://www.ecuadorencifras.gob.ec/uso-del-tiempo-2/; Multipropósito 2019,
https://www.ecuadorencifras.gob.ec/encuesta-nacional-multiproposito-de-hogares-2019/;
Multipropósito 2020,
https://www.ecuadorencifras.gob.ec/encuesta-nacional-multiproposito-de-hogares/.
Los cuatro archivos siguen versionados en `data/raw/` (el `.gitignore` los
exceptúa), porque los scripts los leen de ahí y el autor los preparó a partir
de las descargas del INEC (los CSV de 2019 y 2020 son exportaciones del autor).
La URL del repositorio `christianjaviersalasmarquez/ut-ec-semanal-deportes`
(rama `main`) es solo respaldo y tiene el mismo contenido.

## Salidas

- `outputs/graphs/grafico1-articulo-deporte.png`: horas semanales promedio de
  ejercicio o deporte por sexo, para 2012, 2019 y 2020 (gráfico 1 del
  artículo).
- `outputs/graphs/grafico2-articulo-deporte.png`: horas semanales promedio por
  sexo y grupo de edad en los tres años (gráfico 2).
- `outputs/graphs/grafico3-articulo-deporte.png`: horas semanales promedio por
  sexo en Azuay, Guayas y Pichincha, en los tres años (gráfico 3).
- `outputs/tables/session_info.txt`: registro de la corrida.

## Organización del código

`MASTER.R` corre `code/analysis/01_describe_deporte.R`, que llama con
`source()`, en el orden original, a `code/cleaning/00_download_eut2012.R`
(descomprime la EUT 2012 en una carpeta temporal y deja su ruta en memoria) y
a `code/cleaning/01_clean_uso_tiempo.R` (lee las tres bases y construye las
variables). Por eso esos dos scripts no se repiten en `MASTER.R`.

Cambios hechos a los scripts del autor al adaptar el repositorio: rutas a
`data/raw/`, `outputs/graphs/` y `code/cleaning/`, y `library()` en lugar de
las instalaciones automáticas. Los cálculos no cambiaron. El `.Rmd` del
artículo, sus versiones `.docx` y `.html` y sus archivos de citas están en
`documentation/archive/report/`.

## README anterior

Texto del README de este repositorio antes de adoptar el README estándar,
conservado sin cambios de contenido para no perder información.

### Artículo de "El Quantificador" sobre el uso del tiempo

El presente repositorio contiene todos los archivos necesarios para reproducir el análisis del artículo sobre la temática del uso del tiempo.

Existen dos formas para replicar el análisis: 

1. Clonar el repositorio utilizando Git y ejecutar los scripts.

2. Descargar un archivo comprimido desde la página web del repositorio y ejecutar los scripts. 

En ambos casos, es necesario tener instalado el software correspondiente.
