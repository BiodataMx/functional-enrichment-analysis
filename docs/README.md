# Documentación del tutorial ORA

[Volver al repositorio](../README.md)

Esta carpeta está reservada para las versiones HTML y PDF generadas con los genes de ejemplo públicos. En esta etapa aún no contiene los reportes compilados. El tutorial fuente está disponible en [ORA_GO_Human_Tutorial.Rmd](../ORA_GO_Human_Tutorial.Rmd).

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

Cada render ejecuta el ORA y crea su propia carpeta de resultados. Revisa visualmente los documentos, las figuras y los avisos de compilación. Antes de publicar, confirma que no muestran datos privados, resultados de investigación inéditos, rutas personales ni credenciales.

Copia las versiones revisadas a esta carpeta con estos nombres:

```text
docs/
├── README.md
├── index.html
└── ORA_GO_Human_Tutorial.pdf
```

El HTML se configura como autocontenido. Si tu render produce recursos externos necesarios, conserva esos archivos con el reporte y verifica los enlaces.

## Publicar la versión web (mantenimiento)

Una vez que el repositorio se haga público y se haya incorporado `docs/index.html`, habilita **Settings → Pages → Deploy from a branch → main → /docs → Save**. GitHub mostrará la URL asignada. El plan gratuito para organizaciones admite Pages en repositorios públicos.

Agrega al README principal los enlaces al HTML publicado y al PDF solo después de verificar que existen y son accesibles. Consulta la [documentación oficial de GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).
