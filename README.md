# **Functional Enrichment Analysis**

**Análisis de enriquecimiento funcional de genes humanos con R y Gene Ontology.**

Este proyecto reúne una herramienta reproducible de análisis de sobrerrepresentación (ORA, *Over-Representation Analysis*) y una guía de estudio para comprender sus fundamentos estadísticos, visualizar los resultados e interpretarlos biológicamente. Está dirigido a estudiantes, investigadores y personas que comienzan en bioinformática.

No necesitas valores de expresión ni experiencia previa programando en R para ejecutar el análisis estándar. Solo necesitas una lista de símbolos de genes humanos y las dependencias instaladas.

## Empieza aquí

| Recurso | Descripción |
| --- | --- |
| [Tutorial en línea](https://biodatamx.github.io/functional-enrichment-analysis/) | Consulta la guía HTML desde tu navegador. |
| [Guía de estudio PDF](docs/ORA_GO_Human_Tutorial.pdf) | Estudia los fundamentos y la metodología. |
| [R Markdown](ORA_GO_Human_Tutorial.Rmd) | Realiza tu propio análisis. |
| [Datos de ejemplo](genes.csv) | Prueba el tutorial. |
| [Resultados de ejemplo](results/example_DNA_repair/) | Explora las tablas y figuras generadas. |

## Resultados de ejemplo

El siguiente análisis se realizó utilizando los 25 genes
relacionados con reparación del DNA incluidos en `genes.csv`.

Los resultados permiten explorar los procesos biológicos
sobrerrepresentados, los genes asociados a cada término
y las relaciones funcionales entre términos GO.

### Dotplot

![Dotplot](results/example_DNA_repair/dotplot.png)

### Treeplot

![Treeplot](results/example_DNA_repair/treeplot.png)

Consulta todas las tablas y visualizaciones en la
[carpeta de resultados](results/example_DNA_repair).

## Análisis rápido en tres pasos

### 1. Prepara tu lista

Guarda un CSV en la misma carpeta que el tutorial. Debe contener una columna llamada `gene` con un símbolo oficial de gen humano (HGNC) por fila:

```csv
gene
BRCA1
BRCA2
RAD51
ATM
ATR
```

El archivo `genes.csv` incluido contiene 25 genes de ejemplo relacionados con reparación del DNA. Para tu análisis, crea otro CSV con tus genes de interés. No necesitas valores de log2FC, TPM, FPKM ni p-values. La selección de genes se realiza previamente según tu pregunta biológica.

### 2. Configura el análisis

Abre `ORA_GO_Human_Tutorial.Rmd` en RStudio. En el bloque `configuration-basic`, cambia el nombre de la corrida y el archivo de entrada:

```r
analysis_name <- "my_analysis"
gene_file <- "my_genes.csv"
```

Las opciones básicas permiten elegir una ontología (`BP`, `MF` o `CC`) y proporcionar un universo mediante `background_file`, también un CSV con columna `gene`.

> **Importante:** para resultados experimentales, utiliza como universo los genes que podían ser seleccionados por el experimento. Si dejas `background_file <- ""`, se usa la referencia GO por defecto, apropiada como exploración general pero no necesariamente como referencia experimental. En RNA-seq, WES y paneles dirigidos, esta elección puede cambiar el resultado.

### 3. Ejecuta y consulta tus resultados

Instala las dependencias la primera vez (ver abajo) y pulsa **Knit → Knit to HTML** en RStudio. El documento ejecuta el análisis y genera tablas y figuras. Encontrarás las salidas en `results/`, dentro de una carpeta con el nombre de la corrida y fecha/hora.

Para consultar las explicaciones, continúa con la **Ruta 2 — Guía de estudio** del reporte. El código del HTML se puede desplegar cuando lo necesites.

## Instalación (solo la primera vez)

El flujo parte de R 4.5 y usa paquetes de CRAN y Bioconductor. Instala [R](https://cran.r-project.org/) y [RStudio Desktop](https://posit.co/download/rstudio-desktop/). Usa una versión de Bioconductor compatible con tu instalación de R.

Ejecuta el bloque `install-packages` del tutorial en la consola de RStudio. Alternativamente:

```r
install.packages(c("BiocManager", "rmarkdown", "knitr", "ggplot2",
                   "svglite", "wordcloud", "RColorBrewer", "viridisLite"))
BiocManager::install(c("clusterProfiler", "AnnotationDbi", "org.Hs.eg.db",
                       "enrichplot", "GOSemSim"), ask = FALSE, update = FALSE)
```

Para PDF se requiere además XeLaTeX; consulta las [instrucciones de generación de documentación](docs/README.md). No es necesario instalar LaTeX para ejecutar el HTML.

## ¿Qué hace el análisis?

```mermaid
flowchart TD
    A[CSV: símbolos de genes] --> B[Limpieza y conversión a Entrez ID]
    B --> C[ORA: prueba hipergeométrica y ajuste BH]
    C --> D[Resultados originales]
    D --> E[Reducción de redundancia: Wang]
    E --> F[Visualizaciones]
    D --> G[Tablas y auditoría estadística]
    F --> H[PNG y SVG]
    G --> I[Reporte y reproducibilidad]
    H --> I
```

El tutorial utiliza `clusterProfiler` para el ORA, `org.Hs.eg.db` para las anotaciones humanas y `enrichplot` para explorar los resultados. Conserva los resultados originales y los términos seleccionados tras reducir redundancia.

| Visualización | ¿Qué permite explorar? |
| --- | --- |
| Wordcloud | Términos enriquecidos antes de simplificar |
| Dotplot | GeneRatio, número de genes y significancia |
| Barplot | Número de genes asociados y significancia |
| Cnetplot | Relaciones de pertenencia entre genes y términos |
| Heatplot | Matriz de pertenencia gen–término |
| Treeplot | Agrupamiento jerárquico de términos similares |
| Enrichment map | Red de similitud entre términos mediante Jaccard |

Las figuras se generan cuando existen datos suficientes. La ausencia de términos significativos es un resultado válido; no se modifican automáticamente los umbrales para forzar resultados.

## Resultados y reproducibilidad

- `ora_results.csv`: resultados significativos originales.
- `ora_results_for_plots.csv`: términos utilizados en las visualizaciones.
- `gene_id_mapping.csv`: diagnóstico de conversión de identificadores.
- `ora_statistics_audit.csv`: reconstrucción de las métricas estadísticas, si existen términos.
- `*.png` y `*.svg`: figuras disponibles, listas para consultar o editar.
- `parameters.csv`, `sessionInfo.txt`, `annotation_metadata.txt`: parámetros y versiones de software y anotaciones.
- `visualization_log.txt`: diagnóstico de visualizaciones.

**Interpretación:** ORA detecta sobrerrepresentación de anotaciones en una lista de genes. No demuestra por sí mismo activación de procesos, causalidad ni interacciones físicas entre proteínas.

## Aprende con el tutorial

La segunda ruta explica Gene Ontology, la prueba hipergeométrica, el universo de referencia, FDR, GeneRatio, BgRatio, FoldEnrichment, similitud de Wang y Jaccard. Incluye ilustraciones, ejemplos reproducibles y preguntas de repaso.

## Referencias y recursos

- [clusterProfiler 4.0 — Wu et al., 2021](https://doi.org/10.1016/j.xinn.2021.100141).
- [Gene Ontology — GO enrichment analysis](https://geneontology.org/docs/go-enrichment-analysis/).
- [Biomedical Knowledge Mining Toolkit](https://yulab-smu.top/biomedical-knowledge-mining-book/).
- [BioStatSquid — Pathway enrichment analysis: explained](https://biostatsquid.com/pathway-enrichment-analysis-explained/).
- [BioStatSquid — Pathway enrichment analysis: plots](https://biostatsquid.com/pathway-enrichment-analysis-plots/).

## Autoría y colaboración

**Raúl Valderrama** · [Marval96](https://github.com/Marval96) · BioDataMX.

Si detectas un problema o tienes una propuesta de mejora, puedes abrir un [Issue](https://github.com/BiodataMx/functional-enrichment-analysis/issues). Incluye las versiones de R y los paquetes, el mensaje de error y, cuando sea posible, un ejemplo mínimo con datos que puedan compartirse públicamente. No adjuntes datos clínicos, inéditos o confidenciales.

Consulta [CITATION.cff](CITATION.cff) para citar este trabajo. El repositorio se distribuye bajo la [licencia MIT](LICENSE).

## Agradecimientos y atribuciones

Este proyecto es un recurso educativo de BioDataMX desarrollado con el objetivo de facilitar la ejecución, comprensión e interpretación de análisis de enriquecimiento funcional de genes humanos.

El flujo de trabajo se basa en metodologías previamente publicadas y en herramientas de código abierto, particularmente `clusterProfiler`, `enrichplot`, `AnnotationDbi` y Gene Ontology.

Los siguientes recursos fueron especialmente útiles durante el desarrollo del tutorial:

- [Biomedical Knowledge Mining Toolkit](https://yulab-smu.top/biomedical-knowledge-mining-book/).
- [BioStatSquid — Pathway enrichment analysis explained](https://biostatsquid.com/pathway-enrichment-analysis-explained/).
- [BioStatSquid — Pathway enrichment analysis plots](https://biostatsquid.com/pathway-enrichment-analysis-plots/).

Se utilizó ChatGPT (OpenAI) como herramienta de asistencia para la revisión y adaptación del código, la documentación, la elaboración de ejemplos didácticos y la identificación de posibles errores. La revisión científica y la responsabilidad sobre el contenido final corresponden al autor.

Si este recurso resulta útil para tu investigación o formación, agradecemos que consideres citar el repositorio, además de las herramientas y referencias metodológicas originales.