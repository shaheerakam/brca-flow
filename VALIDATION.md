# Validation Log

Every check I ran to test whether my results are trustworthy.

Scope: 60 primary tumors from TCGA-BRCA, drawn at random with seed 42 (`max_samples: 60` in `config.yaml`). 56 of them have an ER status (40 ER-positive, 16 ER-negative). Every result below comes from this 60-tumor run.

| Date | Check | What I compared | Result | Notes |
| --- | --- | --- | --- | --- |
| 2026-12-08 | Positive controls | ESR1, GATA3, FOXA1 up and KRT5, KRT17 down in ER+ vs ER- | 5 of 5 moved in the expected direction (PASS) | log2FC: ESR1 5.13, GATA3 2.94, FOXA1 2.16, KRT5 -3.10, KRT17 -1.26. Four are significant (adjusted p < 0.001). KRT17 is a direction match only (adjusted p = 0.085). ER status was approximated from PAM50 subtype, so this check is partly circular. See results/tables/positive_controls.tsv |
| 2026-12-08 | Unit tests | pytest on barcode, status, and expression helpers | 20 passed in 0.32 s | Run with `pytest -q`. The tests cover the helper functions in brca_flow/, not the five scripts end to end. |
| 2026-12-08 | Workflow dry run | `snakemake -n --cores 2` after setting max_samples to 60 | Nothing to be done: all outputs present and up to date | Snakemake notes that the download rule has no provenance metadata, so changing max_samples does not automatically re-run the download step. |
|  | UALCAN | My ESR1 and GATA3 direction vs UALCAN breast cancer plots | Not done yet |  |
|  | GEPIA2 | My top genes vs GEPIA2 tumor comparison | Not done yet |  |
|  | Kaplan-Meier Plotter | My GATA3 survival curve direction vs KM Plotter for the same gene | Not done yet |  |
|  | Published paper | My findings vs the TCGA breast cancer paper (Nature, 2012) | Not done yet |  |

## Known limitations and failure modes

- Small sample: 60 tumors, 16 ER-negative, and 6 deaths among the 59 patients with survival data. The survival result (log-rank p = 0.58) is exploratory and has very little power.
- ER status is approximated from PAM50 subtype, which is itself defined from gene expression. The PCA separation and the positive controls are therefore partly expected and are not fully independent evidence.
- The positive-control check passes on the direction of the fold change alone. KRT17 passes even though it is not significant (adjusted p = 0.085).
- The differential expression model uses ER status only. It does not adjust for age, stage, tumor purity, or sequencing batch.
- Four of the 60 tumors have no ER status (no usable PAM50 subtype), so the comparison uses 56.
- Expression counts come from the GDC and clinical data come from cBioPortal (PanCancer Atlas 2018). They are two different sources joined on patient ID.
- No independent comparison against UALCAN, GEPIA2, Kaplan-Meier Plotter, or the published TCGA paper has been recorded yet (rows above).
