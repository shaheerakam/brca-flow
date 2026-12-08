# Analysis Notes

All results below come from the 60-tumor run (`max_samples: 60`, `random_seed: 42` in `config.yaml`). ER status is approximated from PAM50 subtype, so every ER-positive vs ER-negative comparison carries that caveat.

## Quality control

### Library sizes (results/figures/qc_library_sizes.png)
Protein-coding reads per sample ranged from about 28 to 91 million. No sample had very few reads, so I saw no clear low-quality outliers and did not remove any samples. The histogram has several humps, which may reflect samples sequenced in different batches. I did not test for batch effects, so I note it as a limitation.

### PCA (results/figures/pca_er_status.png)
PC1 explains about 20% of the variance and PC2 about 9%. ER-negative tumors fall mostly on the left of PC1 and ER-positive tumors mostly on the right, so the groups partly separate. A few tumors sit in the middle and overlap, so ER status is not a perfect divider in this data.

### Caveat
ER status here was approximated from PAM50 subtype (`--er-from-subtype`), and PAM50 subtypes are defined from gene expression. The separation is therefore partly expected and is not independent confirmation that the pipeline is correct.

### Numbers from qc_summary.txt
- Samples with known ER status: 56
- ER_positive: 40
- ER_negative: 16
- Genes before filtering: 19962
- Genes after filtering: 16509
- Smallest library (millions of reads): 27.4
- Largest library (millions of reads): 91.3

## Validation by positive controls

Check: five genes with a known direction in breast cancer should differ in the expected direction between ER-positive and ER-negative tumors. ESR1, GATA3 and FOXA1 should be higher in ER-positive tumors. KRT5 and KRT17 should be lower.

Result: all five matched the expected direction (5 of 5 PASS), from results/tables/positive_controls.tsv.

| Gene | Expected | log2FC | Adjusted p | Result |
| --- | --- | --- | --- | --- |
| ESR1 | up | 5.13 | 9.6e-34 | PASS |
| GATA3 | up | 2.94 | 4.4e-14 | PASS |
| FOXA1 | up | 2.16 | 1.4e-06 | PASS |
| KRT5 | down | -3.10 | 5.2e-05 | PASS |
| KRT17 | down | -1.26 | 0.085 | PASS (direction only) |

What this supports: the ER-positive vs ER-negative labels and the contrast direction are the right way round, and the counts, filtering and PyDESeq2 steps are behaving sensibly. A flipped comparison or mislabeled groups would have failed most of these.

Caveats:
- ER status was approximated from PAM50 subtype. ESR1, FOXA1, KRT5 and KRT17 are among the 50 genes used to define PAM50 subtypes (Parker et al., Journal of Clinical Oncology, 2009), so the check is partly circular and is weaker than an independent test.
- PASS means only that the direction matched. KRT17 is not significant at adjusted p < 0.05.
- This is a 60-tumor run. I did not repeat the check on a larger dataset.
- A direction match does not show that effect sizes or p-values are accurate. I therefore also compared directions with UALCAN, Kaplan-Meier Plotter and the 2012 TCGA breast cancer paper (GEPIA2 did not load). See VALIDATION.md.

## Differential expression

### Volcano plot (results/figures/volcano_er.png)
Of 16509 genes tested, 1567 were higher in ER-positive tumors and 1736 were higher in ER-negative tumors, using adjusted p below 0.05 and an absolute log2 fold change above 1 (red dots). The plot has the expected two-wing shape, with significant genes on both sides. Gray dots near the center are genes with small changes or weak evidence.

The most significant genes reach a -log10 adjusted p-value of about 46. The largest fold change is on the ER-positive side (CARTPT, log2FC about +12, mean normalized count about 200); the largest on the ER-negative side is A2ML1 (about -7.6).

Caveats: the number of significant genes is large, partly because ER status was approximated from PAM50 subtype, a label defined from expression, so many genes track it. With only 60 tumors the counts would likely change in a larger dataset. The thresholds are common conventions and were not tuned.

### Top genes by adjusted p-value

| Gene | log2FC | Adjusted p |
| --- | --- | --- |
| AGR3 | 6.75 | 4.5e-47 |
| C5AR2 | 4.35 | 2.2e-45 |
| A2ML1 | -7.55 | 2.6e-39 |
| CCDC170 | 4.09 | 4.0e-36 |
| PGR | 6.77 | 9.4e-34 |

## Survival analysis

### Kaplan-Meier curve (results/figures/km_gene.png)
Gene: GATA3, chosen before looking at survival results, not selected from the data. Patients were split at the median GATA3 expression into a high group (n=30) and a low group (n=29). The log-rank test gave p = 0.577, so there is no significant difference in overall survival between the groups in this subset.

The curves cross. The GATA3-high group drops earlier (steps at roughly 5, 10 and 33 months) and then stays flat at about 0.85. The GATA3-low group stays higher until about 56 months and then drops to about 0.69 by roughly 75 months. The low-expression curve ends near 107 months, and the high-expression curve extends to about 170 months. Because the curves cross and the test is not significant, I do not read this as evidence that GATA3 level affects survival.

### Caveats
- Very few deaths: each curve falls in only a handful of steps, so one patient moving changes the curve a lot. The later drop in the low group rests on few patients still at risk.
- 59 of the 60 tumors are analysed. One has no usable survival time or status in the clinical data.
- This is a 60-tumor run. I did not repeat it on a larger dataset.
- ER status was approximated from PAM50 subtype, and I did not adjust for ER status, stage or age, which all relate to survival. GATA3 is itself linked to ER status.
- Exploratory analysis. A non-significant result is still a result, and I did not try other genes to find a significant one.

### Numbers from survival_summary.txt
- Gene: GATA3 (ENSG00000107485.18)
- Patients analysed: 59
- Deaths (events): 6
- Log-rank p-value: 0.5765

## Data release

GDC data release: Data Release 46.0 (August 10, 2026), recorded in `data/raw/gdc_status.json` when the download step ran.
