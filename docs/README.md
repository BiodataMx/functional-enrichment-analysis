# Documentación del tutorial ORA

[Volver al repositorio](../README.md)

El tutorial fuente está disponible en [ORA_GO_Human_Tutorial.Rmd](../ORA_GO_Human_Tutorial.Rmd) y lso resultados de la ejecución de prueba son los archivos: [ORA_GO_Human_Tutorial](ORA_GO_Human_Tutorial.pdf) e [index](index.html).

## Generar la documentación

Desde RStudio, abre el Rmd en la raíz del repositorio. Conserva la configuración de ejemplo (`analysis_name <- "example_DNA_repair"`, `gene_file <- "genes.csv"`, `background_file <- ""`). Instala las dependencias descritas en el tutorial.

Para HTML, selecciona **Knit to HTML**. Para PDF, selecciona **Knit to PDF**. El YAML incluye `latex_engine: xelatex` para el soporte de Unicode. Si no tienes LaTeX instalado, puedes usar TinyTeX:

```r
install.packages("tinytex")
tinytex::install_tinytex()
```

Si ya tienes una distribución de LaTeX, verifica primero `Sys.which("xelatex")` y evita instalar otra innecesariamente.

También puedes generar ambos archivos desde la consola de RStudio, estando en la raíz del repositorio:

```r
rmarkdown::render("ORA_GO_Human_Tutorial.Rmd", output_format = "html_document")
rmarkdown::render("ORA_GO_Human_Tutorial.Rmd", output_format = "pdf_document")
```

Cada render ejecuta el ORA y crea su propia carpeta de resultados. Revisa visualmente los documentos, las figuras y los avisos de compilación. Si no deseas el reporte completo pudes ejecutar las celdas de código directamente en RStudio y solo analizar la carpeta de resultados.
