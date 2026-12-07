# AI_training: dados do minicurso de agentes de IA em bioinformática

Datasets públicos de RNA-seq bulk usados no minicurso, já em CSV/TSV, para quem não quer instalar
pacotes de dados do Bioconductor.

## Conteúdo

```
dados/
├── airway/
│   ├── airway_counts.csv       # contagens brutas: genes (Ensembl) x 8 amostras
│   └── airway_coldata.csv      # metadados das amostras
└── pasilla/
    ├── pasilla_gene_counts.tsv          # contagens brutas: genes (FlyBase) x 7 amostras
    └── pasilla_sample_annotation.csv    # metadados das amostras (arquivo original)
scripts/
└── preparar_dados.R            # gera os arquivos acima a partir do Bioconductor
```

## Datasets

| Dataset | Organismo | Desenho | Amostras | Fonte |
|---|---|---|---|---|
| airway | *Homo sapiens*, células de músculo liso de via aérea | dexametasona (`trt`) x controle (`untrt`), 4 linhagens celulares (doadores) | 8 | Himes et al. (2014), *PLoS One* 9(6):e99625; pacote Bioconductor `airway` |
| pasilla | *Drosophila melanogaster*, células S2 | knockdown de *pasilla* por RNAi (`treated`) x controle (`untreated`), bibliotecas single-read e paired-end | 7 | Brooks et al. (2011), *Genome Research* 21:193–202; pacote Bioconductor `pasilla` |

## Tabelas de metadados

**airway** (`airway_coldata.csv`), uma linha por amostra:

| Coluna | Significado |
|---|---|
| (primeira coluna) | ID da amostra, igual ao nome da coluna na matriz de contagens |
| `SampleName` | ID da amostra no GEO |
| `cell` | linhagem celular (doador): fator de bloco |
| `dex` | tratamento: `trt` (dexametasona) ou `untrt` (controle) |
| `Run` | ID da corrida no SRA |

**pasilla** (`pasilla_sample_annotation.csv`), arquivo original do pacote, **sem correções**:

| Coluna | Significado |
|---|---|
| `file` | nome da amostra, com sufixo `fb` que **não** existe na matriz de contagens |
| `condition` | `treated` (knockdown) ou `untreated` (controle) |
| `type` | `single-read` ou `paired-end`: fator de lote |
| `number of lanes`, `total number of reads`, `exon counts` | informações de sequenciamento |

As inconsistências do pasilla (sufixo `fb`, ordem diferente das colunas, arquivo separado por TAB)
foram mantidas de propósito: fazem parte do exercício de reuso.

## Como gerar ou atualizar os arquivos

**No GitHub:** aba **Actions** > **Preparar dados** > **Run workflow**. O workflow instala os pacotes,
roda o script e faz commit dos arquivos em `dados/`.

**No seu computador** (R ≥ 4.3 e internet):

```bash
Rscript scripts/preparar_dados.R
```

## Licença dos dados

Os dados vêm dos pacotes Bioconductor `airway` e `pasilla`. Cite os artigos originais acima ao
usá-los.
