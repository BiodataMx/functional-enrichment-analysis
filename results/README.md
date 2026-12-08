# Resultados del análisis ORA

Esta carpeta contiene los resultados de ejemplo generados mediante el tutorial de enriquecimiento funcional de genes humanos de **BioDataMX**. Su objetivo es mostrar los archivos que los usuarios pueden obtener al ejecutar el análisis con sus propias listas de genes y proporcionar una guía rápida para su interpretación.

## Datos de ejemplo

| Característica | Descripción |
|---|---|
| Organismo | Homo sapiens |
| Genes de entrada | 25 genes relacionados con reparación del DNA |
| Metodología | Over-Representation Analysis (ORA) |
| Base de conocimiento | Gene Ontology |
| Ontología | Biological Process (BP) |
| Corrección estadística | Benjamini-Hochberg (BH) |
| Umbral de p-value ajustado | 0.05 |
| Umbral de q-value | 0.05 |
| Reducción de redundancia | Similitud semántica de Wang |
| Similitud entre términos | Índice de Jaccard |

[Explorar los resultados de ejemplo](example_DNA_repair/).

## 1. Datos de entrada y anotación

| Archivo | Descripción |
|---|---|
| `input_genes.csv` | Lista de genes utilizados como entrada del análisis. |
| `gene_id_mapping.csv` | Correspondencia entre símbolos génicos y Entrez Gene IDs. |
| `effective_universe.csv` | Genes que constituyen el universo efectivo de referencia. |

Dependiendo de los datos de entrada, también pueden generarse archivos con genes no reconocidos o identificadores ambiguos.

## 2. Resultados estadísticos

| Archivo | Descripción |
|---|---|
| `ora_results.csv` | Resultados significativos del ORA antes de reducir redundancia. |
| `ora_results_redu.csv` | Términos resultantes del análisis de redundancia y utilizados para generar las visualizaciones. |
| `ora_statistics_audit.csv` | Reconstrucción de las principales métricas estadísticas del enriquecimiento. |
| `term_similarity_JC.csv` | Matriz de similitud de Jaccard entre los términos seleccionados. |

### Principales métricas

| Métrica | Interpretación |
|---|---|
| `ID` | Identificador del término GO. |
| `Description` | Nombre del término biológico. |
| `Count` | Número de genes de interés asociados al término. |
| `GeneRatio` | Proporción de genes de interés efectivos asociados al término. |
| `BgRatio` | Proporción de genes del universo efectivo asociados al término. |
| `RichFactor` | Fracción de los genes del término recuperada en la lista de interés. |
| `FoldEnrichment` | Relación entre la cantidad de genes observados y esperados. |
| `zScore` | Desviación estandarizada respecto al valor esperado. |
| `pvalue` | Significancia estadística nominal. |
| `p.adjust` | P-value corregido por pruebas múltiples. |
| `qvalue` | Estimación estadística relacionada con el control de FDR. |
| `geneID` | Genes de interés asociados al término. |

Se recomienda comenzar la exploración con `ora_results.csv` y posteriormente utilizar los resultados simplificados para identificar los principales procesos biológicos.

## 3. Visualizaciones

Cada visualización disponible se exporta en formato PNG y SVG.

| Visualización | Archivo | ¿Qué información proporciona? |
|---|---|---|
| Wordcloud | `wordcloud` | Exploración general de los términos enriquecidos según su número de genes. |
| Dotplot | `dotplot` | Proporción de genes, cantidad de genes y significancia estadística. |
| Barplot | `barplot` | Número de genes asociados a cada término. |
| Gene-concept network | `cnetplot` | Relaciones entre genes y términos funcionales. |
| Heatplot | `heatplot` | Matriz de pertenencia de genes a términos enriquecidos. |
| Treeplot | `treeplot` | Agrupamiento jerárquico de términos funcionalmente similares. |
| Enrichment map | `emapplot` | Red de similitud entre términos enriquecidos. |

- **PNG:** imagen rasterizada de alta resolución, útil para presentaciones y consulta rápida.
- **SVG:** imagen vectorial editable, útil para preparar figuras científicas.

La disponibilidad de algunas visualizaciones depende del número de términos enriquecidos obtenidos.

## 4. Objetos de R

| Archivo | Descripción |
|---|---|
| `ora_object.rds` | Objeto original de enriquecimiento funcional. |
| `ora_object_for_plots.rds` | Objeto utilizado para generar las visualizaciones. |

Estos archivos permiten recuperar los resultados directamente en R sin necesidad de repetir el análisis.

```r
ora <- readRDS("ora_object.rds")

head(as.data.frame(ora))
```

Ejecuta estas instrucciones desde la carpeta que contiene el archivo RDS o indica su ruta correspondiente.

## 5. Reproducibilidad

| Archivo | Descripción |
|---|---|
| `parameters.csv` | Parámetros utilizados durante el análisis. |
| `annotation_metadata.txt` | Información sobre la base de anotaciones biológicas. |
| `sessionInfo.txt` | Versiones de R y las paqueterías utilizadas. |
| `visualization_log.txt` | Registro de ejecución de las visualizaciones y posibles problemas. |

Estos archivos permiten documentar, verificar y reproducir el análisis.

## Consideraciones para la interpretación

- Un término enriquecido no implica necesariamente que un proceso biológico esté activado.
- Un mayor número de genes asociados no implica necesariamente un mayor enriquecimiento.
- La elección del universo de referencia influye directamente en los resultados estadísticos.
- La reducción de redundancia facilita la interpretación, pero no constituye una nueva prueba estadística.
- La ausencia de términos significativos también es un resultado válido.

## Más información

Para comprender los fundamentos estadísticos, el funcionamiento del código y la interpretación detallada de los resultados, consulta:

- [Tutorial en línea](https://biodatamx.github.io/functional-enrichment-analysis/).
- [Guía de estudio en PDF](../docs/ORA_GO_Human_Tutorial.pdf).
- [Tutorial ejecutable en R Markdown](../ORA_GO_Human_Tutorial.Rmd).
- [Repositorio principal](../README.md).

---
