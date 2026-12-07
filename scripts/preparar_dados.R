# Gera os arquivos de dados/ a partir dos pacotes Bioconductor airway e pasilla.
# Roda no GitHub Actions (aba Actions > Preparar dados) ou localmente com R e internet.
# Os participantes recebem os CSVs prontos e não precisam instalar airway nem pasilla.
#
# Uso: Rscript scripts/preparar_dados.R

repos <- getOption("repos")
if (is.null(repos) || !"CRAN" %in% names(repos) || repos[["CRAN"]] %in% c("@CRAN@", "")) {
  options(repos = c(CRAN = "https://cloud.r-project.org"))
}
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
for (p in c("airway", "pasilla", "SummarizedExperiment")) {
  if (!requireNamespace(p, quietly = TRUE)) BiocManager::install(p, update = FALSE, ask = FALSE)
}

suppressPackageStartupMessages({
  library(SummarizedExperiment)
  library(airway)
})

dir.create("dados/airway", recursive = TRUE, showWarnings = FALSE)
dir.create("dados/pasilla", recursive = TRUE, showWarnings = FALSE)

# airway: matriz de contagens e metadados em CSV
data("airway", package = "airway")
contagens <- assay(airway, "counts")
metadados <- as.data.frame(colData(airway))
metadados <- metadados[, c("SampleName", "cell", "dex", "Run")]

write.csv(contagens, "dados/airway/airway_counts.csv", quote = FALSE)
write.csv(metadados, "dados/airway/airway_coldata.csv", quote = FALSE)

# pasilla: copia os arquivos originais SEM corrigir nada.
# (Os nomes de amostra da anotação não batem com os da matriz: isso faz parte do desafio.)
arq_cts  <- system.file("extdata", "pasilla_gene_counts.tsv", package = "pasilla", mustWork = TRUE)
arq_anno <- system.file("extdata", "pasilla_sample_annotation.csv", package = "pasilla", mustWork = TRUE)
file.copy(arq_cts,  "dados/pasilla/pasilla_gene_counts.tsv", overwrite = TRUE)
file.copy(arq_anno, "dados/pasilla/pasilla_sample_annotation.csv", overwrite = TRUE)

message("airway: ", nrow(contagens), " genes x ", ncol(contagens), " amostras")
message("Arquivos gerados em dados/. Faça commit deles.")
