#---- Datos Generales ----------------------------------------------------------

# Tema: Analisis de enriquecimiento de vias.
# Objetivo: realizar un Analisis de Enriquecimineto de Vias (PEA) mediante ORA.
# Programador: Raul Valderrama.
# Version de R: 4.5
# Fecha: Diciembre, 2026.

# Un análisis de sobrerepresentación determinia un valor estadistico 
# de la presencia de un set definido de genes (GO, KEEG, etc) 
# en un set de genes de interes.


#---- Paqueterias --------------------------------------------------------------

# Instalar paqueterias:

#if (!require("BiocManager", quietly = TRUE))
#  install.packages("BiocManager")

#BiocManager::install("clusterProfiler")
#BiocManager::install("pathview")
#BiocManager::install("biomaRt")
#install.packages("wordcloud")
#install.packages("extrafont")
#install.packages("svglite")
#install.packages('pheatmap')
#install.packages("enrichplot")
#install.packages("ggupset")
# Activar paqueterias:

# Para genererar el objeto PEA..
library(clusterProfiler)
library(AnnotationDbi)
library(org.Hs.eg.db)

# Para los graficos de PEA.
library(ggplot2)
library(enrichplot)
library(ggupset)
library(wordcloud)
library(svglite)
library(pheatmap)
library(enrichplot)
library(ggupset)

# Topologia
library(pathview) 
library(ggnewscale)

# Para convertir los "gen name" en Id de ENSMBLE.
library(biomaRt)

#---- Directorio de salida -----------------------------------------------------

# Nombre del análisis
analysis_name <- "experimento_1"
# Crear directorio de resultados
output_dir <- file.path("results", analysis_name)
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
# Verificar directorio de salida
normalizePath(output_dir)

#---- Importar Base de Datos ---------------------------------------------------

# Establecer directorio de trabajo
setwd("./")
getwd()
list.files()

# La base de datos (db) debe contener los genes de interés y/o ID de ENSEMBLE 
# En caso de no tener el ID, este se puede obtener a traves de BIOMART.
# Leer el archivo CSV con los genes
data <- read.csv("genes.csv")
head(data)

#---- ID ENSEMBLE --------------------------------------------------------------

# Convertir los nombres de genes a Entrez IDs
genes_entrez <- bitr(data$symbol,
                     fromType = "SYMBOL",
                     toType = "ENTREZID",
                     OrgDb = org.Hs.eg.db)

# Extraer los IDs únicos
gene_list <- unique(genes_entrez$ENTREZID)
head(gene_list)

# Guardar cponversión de IDs
write.csv(genes_entrez, file = file.path(output_dir, 
                                         "gene_id_mapping.csv"), row.names = FALSE)

#---- Enriquecimiento: ORA -----------------------------------------------------

pea_ora <- enrichGO(gene = gene_list,
                OrgDb = org.Hs.eg.db,
                keyType = "ENTREZID",
                ont = "BP",               # Biological Process
                pAdjustMethod = "BH",
                pvalueCutoff = 0.05,
                qvalueCutoff = 0.05,
                readable = TRUE)         # convierte ENTREZ a SYMBOL

nrow(pea_ora@result)

# Salvar resultados 
write.csv(as.data.frame(pea_ora), 
          file = file.path(output_dir, "ora_go_bp_results.csv"), row.names = FALSE)

#---- Nube de términos --------------------------------------------------------

# Extraer los resultados significativos
df_go <- as.data.frame(pea_ora)

# Crear data frame con términos y número de genes asociados
wcdf <- data.frame(
  term = df_go$Description,
  freq = df_go$Count
)

# Función para generar la nube de términos
plot_wordcloud <- function() {
  set.seed(123)
  
  wordcloud::wordcloud(
    words = wcdf$term,
    freq = wcdf$freq,
    scale = c(2, 0.01),
    colors = RColorBrewer::brewer.pal(8, "Dark2"),
    max.words = 200
  )
}

# Visualizar
plot_wordcloud()

# Exportar PNG
png(file.path(output_dir, "wordcloud_go_ora.png"),
    width = 3000, height = 3000, res = 300)

plot_wordcloud()
dev.off()

# Exportar SVG
svglite::svglite(
  file.path(output_dir, "wordcloud_go_ora.svg"),
  width = 10, height = 10
)

plot_wordcloud()
dev.off()


#----  Redundancia -------------------------------------------------------------

# Simplificar términos redundantes
nrow(pea_ora@result)
pea_ora <- simplify(pea_ora,
                    cutoff = .5,
                    by = "p.adjust", 
                    select_fun = min, 
                    measure = "Wang")

nrow(pea_ora@result)

# Salvar resultados 
write.csv(as.data.frame(pea_ora), file = 
            file.path(output_dir, "ora_redu_go_bp_results.csv"), row.names = FALSE)

#---- Visualizacón--------------------------------------------------------------
# Opciones para paleta Viridis: magma, inferno, plasma, viridis, cividis, rocket, mako, turbo

# Dotplot
p_dot <- dotplot(pea_ora, showCategory = 15)
p_dot
p_dot <- p_dot +  scale_fill_viridis_c(option = "viridis")
p_dot
p_dot <- p_dot +  scale_fill_viridis_c(option = "viridis",guide = guide_colorbar(reverse = TRUE))
p_dot

ggsave(filename = file.path(output_dir, "dotplot_go_ora.png"), 
       plot = p_dot, width = 9, height = 12, dpi = 300)
ggsave(filename = file.path(output_dir, "dotplot_go_ora.svg"), 
       plot = p_dot, device = svglite::svglite, width = 9, height = 12)

# Barplot
p_bar <- barplot(pea_ora, showCategory = 15)
p_bar
p_bar <- p_bar +  scale_fill_viridis_c(option = "cividis")
p_bar
p_bar <- p_bar + scale_fill_viridis_c(option = "cividis",guide = guide_colorbar(reverse = TRUE))
p_bar

ggsave(filename = file.path(output_dir, "barplot_go_ora.png"),
       plot = p_bar, width = 9, height = 12, dpi = 300)
ggsave(filename = file.path(output_dir, "barplot_go_ora.svg"),
       plot = p_bar, device = svglite::svglite, width = 9, height = 12)

# Cnetplot
p_cnet <- cnetplot(pea_ora, showCategory = 15)
p_cnet

ggsave(filename = file.path(output_dir, "cnetplot_go_ora.png"),
       plot = p_cnet, width = 9, height = 12, dpi = 300)
ggsave(filename = file.path(output_dir, "cnetplot_go_ora.svg"),
       plot = p_cnet, device = svglite::svglite, width = 9, height = 12)

# Heatplot
p_heatplot <- heatplot(pea_ora, showCategory = 10)
p_heatplot

ggsave(filename = file.path(output_dir, "heatplot_go_ora.png"),
       plot = p_heatplot, width = 9, height = 12, dpi = 300)
ggsave(filename = file.path(output_dir, "heatplot_go_ora.svg"),
       plot = p_heatplot, device = svglite::svglite, width = 9, height = 12)

# Treeplot
p_tree <- pairwise_termsim(pea_ora)
p_treeplot <- treeplot(p_tree, showCategory = 20)
p_treeplot
# Personalizar colores
p_treeplot <- p_treeplot + scale_color_viridis_c(option = "viridis")
p_treeplot
p_treeplot <- p_treeplot + scale_color_viridis_c(option = "viridis", direction = -1, guide = guide_colorbar(reverse = TRUE))
p_treeplot

ggsave(filename = file.path(output_dir, "treeplot_go_ora.png"),
       plot = p_treeplot, width = 9, height = 12, dpi = 300)
ggsave(filename = file.path(output_dir, "treeplot_go_ora.svg"),
       plot = p_treeplot, device = svglite::svglite, width = 9, height = 12)

# Enrichment map
p_enrich_sim <- pairwise_termsim(pea_ora)
p_enrichplot <- emapplot(p_enrich_sim, showCategory = 15)
p_enrichplot
p_enrichplot <- p_enrichplot + scale_color_viridis_c(option = "viridis")
p_enrichplot
p_enrichplot <- p_enrichplot + scale_color_viridis_c(option = "viridis", direction = -1, guide = guide_colorbar(reverse = TRUE))
p_enrichplot

ggsave(filename = file.path(output_dir, "enrichplot_go_ora.png"),
       plot = p_enrichplot, width = 9, height = 12, dpi = 300)
ggsave(filename = file.path(output_dir, "enrichplot_go_ora.svg"),
       plot = p_enrichplot, device = svglite::svglite, width = 9, height = 12)


#---- Reproducibilidad --------------------------------------------------------

# Guardar objeto de enriquecimiento simplificado
saveRDS(
  pea_ora,
  file.path(output_dir, "ora_go_bp_simplified.rds")
)

# Guardar información de R y versiones de paqueterías
writeLines(
  capture.output(sessionInfo()),
  file.path(output_dir, "sessionInfo.txt")
)

# Mostrar archivos generados
list.files(output_dir)


#---- Referencias: -------------------------------------------------------------

# https://learn.gencore.bio.nyu.edu/rna-seq-analysis/over-representation-analysis/
# https://biostatsquid.com/pathway-enrichment-analysis-plots/
# https://biostatsquid.com/pathway-enrichment-analysis-explained/
