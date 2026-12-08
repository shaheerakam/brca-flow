# BRCA-Flow: raw TCGA-BRCA data -> figures and tables.
# Run with:  snakemake --cores 2

configfile: "config.yaml"

# Turn settings from config.yaml into command-line flags for the scripts.
LIMIT_FLAG = f"--limit {config['max_samples']}" if config["max_samples"] else ""

if config["er_from_subtype"]:
    ER_FLAG = "--er-from-subtype"
elif config["er_column"]:
    ER_FLAG = f"--er-column {config['er_column']}"
else:
    ER_FLAG = ""

GENE_FLAG = f"--gene {config['survival_gene']}" if config["survival_gene"] else ""


rule all:
    input:
        "results/figures/pca_er_status.png",
        "results/figures/volcano_er.png",
        "results/figures/km_gene.png",


rule download:
    output:
        "data/raw/manifest.tsv",
    params:
        limit=LIMIT_FLAG,
        seed=config["random_seed"],
    shell:
        "python scripts/01_download_expression.py {params.limit} --seed {params.seed}"


rule sample_sheet:
    input:
        "data/raw/manifest.tsv",
    output:
        "data/processed/counts.tsv.gz",
        "data/processed/genes.tsv",
        "data/processed/sample_sheet.tsv",
    params:
        study=config["study_id"],
        er=ER_FLAG,
    shell:
        "python scripts/02_build_sample_sheet.py --study-id {params.study} {params.er}"


rule qc:
    input:
        "data/processed/counts.tsv.gz",
        "data/processed/sample_sheet.tsv",
    output:
        "results/figures/qc_library_sizes.png",
        "results/figures/pca_er_status.png",
        "results/tables/qc_summary.txt",
    shell:
        "python scripts/03_qc_pca.py"


rule differential_expression:
    input:
        "data/processed/counts.tsv.gz",
        "data/processed/genes.tsv",
        "data/processed/sample_sheet.tsv",
    output:
        "results/tables/de_er_positive_vs_negative.tsv",
        "results/tables/positive_controls.tsv",
        "results/figures/volcano_er.png",
    shell:
        "python scripts/04_differential_expression.py"


rule survival:
    input:
        "data/processed/counts.tsv.gz",
        "data/processed/sample_sheet.tsv",
        "results/tables/de_er_positive_vs_negative.tsv",
    output:
        "results/figures/km_gene.png",
        "results/tables/survival_summary.txt",
    params:
        gene=GENE_FLAG,
    shell:
        "python scripts/05_survival.py {params.gene}"
