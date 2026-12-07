# Instala os pacotes usados no minicurso.
# Uso: Rscript scripts/instalar_pacotes.R

options(repos = c(CRAN = "https://cloud.r-project.org"))

if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}

cran <- c("ggplot2", "pheatmap")
bioc <- c("DESeq2", "apeglm", "AnnotationDbi", "org.Hs.eg.db")

faltando_cran <- cran[!vapply(cran, requireNamespace, logical(1), quietly = TRUE)]
faltando_bioc <- bioc[!vapply(bioc, requireNamespace, logical(1), quietly = TRUE)]

if (length(faltando_cran)) install.packages(faltando_cran)
if (length(faltando_bioc)) BiocManager::install(faltando_bioc, update = FALSE, ask = FALSE)

message("Pronto. Agora rode: Rscript scripts/00_verificar_ambiente.R")
