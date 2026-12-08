# Validation Log

Every check I ran to test whether my results are trustworthy.

Scope: 60 primary tumors from TCGA-BRCA, drawn at random with seed 42 (`max_samples: 60` in `config.yaml`). 56 of them have an ER status (40 ER-positive, 16 ER-negative). Every result below comes from this 60-tumor run.

| Date | Check | What I compared | Result | Notes |
| --- | --- | --- | --- | --- |
| 2026-12-08 | Positive controls | ESR1, GATA3, FOXA1 up and KRT5, KRT17 down in ER+ vs ER- | 5 of 5 moved in the expected direction (PASS) | log2FC: ESR1 5.13, GATA3 2.94, FOXA1 2.16, KRT5 -3.10, KRT17 -1.26. Four are significant (adjusted p < 0.001). KRT17 is a direction match only (adjusted p = 0.085). ER status was approximated from PAM50 subtype, so this check is partly circular. See results/tables/positive_controls.tsv |
| 2026-12-08 | Unit tests | pytest on barcode, status, and expression helpers | 20 passed in 0.32 s | Run with `pytest -q`. The tests cover the helper functions in brca_flow/, not the five scripts end to end. |
| 2026-12-08 | Workflow dry run | `snakemake -n --cores 2` after setting max_samples to 60 | Nothing to be done: all outputs present and up to date | Snakemake notes that the download rule has no provenance metadata, so changing max_samples does not automatically re-run the download step. |
| 2026-12-08 | UALCAN | My ESR1 and GATA3 direction vs UALCAN breast cancer subclass plots (Luminal vs triple-negative, TCGA BRCA) | Same direction for all five genes (also FOXA1, KRT5, KRT17) | Medians read approximately from UALCAN boxplots. UALCAN groups by subtype, not ER status, so Luminal vs triple-negative is the closest match. |
| 2026-12-08 | GEPIA2 (site did not load; UALCAN used instead) | My top gene AGR3 (log2FC +6.75) vs the UALCAN subclass plot | Same direction | AGR3 is about 300 TPM (median, read approximately) in Luminal tumors and near 0 in HER2-positive and triple-negative tumors in UALCAN, matching my result that AGR3 is higher in ER-positive tumors. GEPIA2 itself was not checked because its site failed to load in my browser on 2026-12-08. |
| 2026-12-08 | Kaplan-Meier Plotter | My GATA3 survival curve direction vs KM Plotter for the same gene (overall survival, median cutoff) | Partly consistent | KM Plotter (1,879 patients, probe 209602_s_at) shows high GATA3 with better survival (HR 0.76, 95% CI 0.63 to 0.91, log-rank p = 0.0036). My curve (59 patients, 6 deaths) also ends higher for high GATA3, but the curves cross early and the difference is not significant (p = 0.58). The weaker result is likely due to my small sample and few deaths. |
| 2026-12-08 | Published paper | My findings vs the TCGA breast cancer paper (Nature, 2012) | Consistent for ESR1, GATA3, and FOXA1 | The paper reports that the luminal/ER+ cluster shows high mRNA and protein expression of a luminal signature that includes ESR1, GATA3, and FOXA1, which matches my result that these three genes are higher in ER-positive tumors (log2FC 5.13, 2.94, 2.16). I did not find KRT5 or KRT17 named in the main text, so those two rely on UALCAN. The paper used microarrays, so it supports the direction of change only. |

## Known limitations and failure modes

### 1. Data and Sample Selection
- **Limited sample size:** The analysis includes 60 tumors, including 16 ER-negative cases. Only 6 deaths were recorded among the 59 patients with available survival data, limiting the statistical power of the survival analysis (log-rank p = 0.58).
- **ER status approximation:** ER status is inferred from PAM50 subtype rather than direct clinical testing. Because PAM50 classification is expression-based, this introduces potential circularity when interpreting PCA separation and differential expression results.
- **Missing classifications:** Four tumors lack an assignable PAM50 subtype and are excluded from the ER-positive versus ER-negative comparison, leaving 56 samples.
- **Multiple data sources:** Expression counts are obtained from the Genomic Data Commons (GDC), while clinical annotations come from cBioPortal (PanCancer Atlas 2018). These sources are joined using patient identifiers, and clinical information may be incomplete for some patients.

### 2. Differential Expression
- **Limited covariate adjustment:** The differential expression model uses ER status as its only explanatory variable. Potential confounders, including age, tumor stage, tumor purity, and sequencing batch, are not included.
- **Positive-control interpretation:** Positive controls are evaluated based on fold-change direction rather than statistical significance. For example, KRT17 has the expected direction but does not reach statistical significance (adjusted p = 0.085).
- **Exploratory findings:** Results should be interpreted in the context of the small cohort and approximate ER classification rather than as independently validated associations.

### 3. Survival Analysis
- **Exploratory analysis:** GATA3 was chosen before looking at the survival results, not selected from the data, but the survival comparison is still exploratory. GATA3 is also linked to ER status, so the survival comparison is partly confounded with ER status. Findings should be considered hypothesis-generating.
- **Limited statistical power:** With only six recorded deaths, the analysis has limited ability to detect survival differences.
- **Unadjusted analysis:** Survival comparisons do not account for additional clinical variables or potential confounders.

### 4. Reproducibility and Validation
- **Data release dependency:** The analysis depends on the availability and composition of the GDC dataset at the time of retrieval. Changes in the underlying data may affect sample selection and reproducibility.
- **External validation:** Directions were compared with UALCAN, Kaplan-Meier Plotter, and the 2012 TCGA breast cancer paper (rows above). GEPIA2 did not load, so it was not checked and UALCAN was used for AGR3 instead. These checks compare direction only, not effect sizes, and UALCAN groups tumors by subtype rather than ER status.
- **Download integrity:** Downloaded files are not independently verified against the checksums provided by the GDC.