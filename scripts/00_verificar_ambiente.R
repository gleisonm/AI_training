# Verifica se o ambiente está pronto para o minicurso.
# Uso (a partir da raiz do repositório): Rscript scripts/00_verificar_ambiente.R

ok <- TRUE
linha <- function(status, msg) cat(sprintf("[%s] %s\n", status, msg))

# Versão do R
if (getRversion() >= "4.3.0") {
  linha("OK  ", paste("R", getRversion()))
} else {
  linha("ERRO", paste("R", getRversion(), "- atualize para 4.3 ou superior"))
  ok <- FALSE
}

# Pacotes
pacotes <- c("DESeq2", "apeglm", "ggplot2", "pheatmap", "AnnotationDbi", "org.Hs.eg.db")
for (p in pacotes) {
  if (requireNamespace(p, quietly = TRUE)) {
    linha("OK  ", paste(p, as.character(packageVersion(p))))
  } else {
    linha("ERRO", paste(p, "não instalado"))
    ok <- FALSE
  }
}

# Dados
arquivos <- c("dados/airway/airway_counts.csv", "dados/airway/airway_coldata.csv",
              "dados/pasilla/pasilla_gene_counts.tsv",
              "dados/pasilla/pasilla_sample_annotation.csv")
for (a in arquivos) {
  if (file.exists(a)) {
    linha("OK  ", a)
  } else {
    linha("ERRO", paste(a, "não encontrado (você está na raiz do repositório?)"))
    ok <- FALSE
  }
}

# Git configurado (o agente vai fazer commits)
autor <- suppressWarnings(system("git config --global user.name", intern = TRUE))
if (length(autor) && nzchar(autor[1])) {
  linha("OK  ", paste("git user.name:", autor[1]))
} else {
  linha("ERRO", "git sem autor: veja o passo 2 do SETUP.md")
  ok <- FALSE
}

# Teste rápido do DESeq2
if (ok) {
  suppressPackageStartupMessages(library(DESeq2))
  set.seed(1)
  dds <- makeExampleDESeqDataSet(n = 200, m = 6)
  dds <- suppressMessages(DESeq(dds, quiet = TRUE))
  invisible(results(dds))
  linha("OK  ", "DESeq2 rodou um exemplo")
}

cat("\n")
if (ok) {
  cat("Tudo certo! Ambiente pronto para o minicurso.\n")
} else {
  cat("Há itens com ERRO. Rode: Rscript scripts/instalar_pacotes.R\n")
  quit(status = 1)
}
