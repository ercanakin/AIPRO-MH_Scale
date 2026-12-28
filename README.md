# AIPRO-MH Scale

Data and analysis code for *Development and Validation of the Artificial Intelligence Perception Scale for Mental Health Professionals (AIPRO-MH)*.

## Files

```
data/
  sample1_efa_N393.csv Sample 1 (exploratory factor analysis), N = 393
  sample2_cfa_N241.csv Sample 2 (confirmatory factor analysis and validity), N = 241
  sample2_cfa_N241.sav Sample 2, SPSS format with variable and value labels
mplus/
  aipromh_241.dat Sample 2 data file read by the Mplus inputs
  01_cfa3_wlsmv.inp Three correlated factors, WLSMV (main model)
  02_cfa1_wlsmv.inp Single factor, WLSMV
  03_cfa3_orthogonal_wlsmv.inp Three uncorrelated factors, WLSMV
  04_cfa3_mlr.inp Three correlated factors, MLR (sensitivity analysis)
  05_cfa2_wlsmv.inp Two correlated factors, WLSMV
spss/
  01_descriptives_reliability.sps
  02_correlations_regression.sps
  03_known_groups.sps
R/
  01_sample1_efa.R Sample 1, principal axis factoring of the Pearson matrix
  02_sample2_supplementary_tests.R Sample 2, Breusch-Pagan test, HC3 regression, VIF
  03_sample2_cr_ave_htmt.R Sample 2, CR, AVE and HTMT from the Mplus output
  04_sample1_polychoric_efa.R Sample 1, polychoric re-analysis of the 21 retained items (KMO, Bartlett, Velicer MAP, 2-, 3- and 4-factor solutions, congruence, ordinal alpha and omega)
  05_parallel_analysis_polychoric.R Sample 1, permutation-based parallel analysis on the polychoric matrix
  06_sample2_incremental_validity.R Sample 2, hierarchical logistic regression of AI use on AIAS-4 and the three subscales (incremental validity)
```

Run `mplus/01_cfa3_wlsmv.inp` first; it writes the DIFFTEST file used by the other Mplus inputs and the output read by `R/03_sample2_cr_ave_htmt.R`. SPSS and R scripts use paths relative to their own folder.

Software: Mplus 8.3, IBM SPSS Statistics 27, R 4.3.3 (psych 2.4.1, GPArotation 2024.2-1, lmtest, sandwich, car, pROC).

Demographic variables (age, gender, profession, professional experience, work setting) are not shared, to protect participant confidentiality. None of the analyses in this repository use them; sample characteristics are reported in Table 1 of the article.

## Codebook

### sample1_efa_N393.csv

| Variable | Coding |
|---|---|
| AI_Use | 0 = no, 1 = yes |
| m6, m7, m10, m11, m12, m13, m14, m17 | Artificial Intelligence Benefit items (pilot-form numbering); 1–5 |
| m21, m22, m25, m27, m29, m33, m35 | Security Concern items; 1–5 |
| m50, m51, m52, m54, m57, m59 | Professional Development Expectation items; 1–5 |
| AIB_sum, SA_sum, PDE_sum | subscale totals |

Final-form order: AIB1–AIB8 = m12, m14, m11, m13, m10, m7, m17, m6; SA1–SA7 = m22, m25, m21, m29, m35, m27, m33; PDE1–PDE6 = m52, m51, m57, m50, m54, m59.

### sample2_cfa_N241.csv / .sav

| Variable | Coding |
|---|---|
| ID | response number |
| ai_use | 0 = no, 1 = yes |
| AIB1–AIB8, SA1–SA7, PDE1–PDE6 | AIPRO-MH items; 1–5 |
| AIEAS1–AIEAS9 | AI Ethical Awareness Scale items; 1–5 |
| AIAS1–AIAS4 | AI Attitude Scale items; 1–10 (6 missing) |
| AIB_sum, SA_sum, PDE_sum | subscale totals |
| AIB_mean, SA_mean, PDE_mean | subscale item means |
| AIAS_mean | AIAS-4 item mean |
| AIEAS_raw, AIEAS_std | AIEAS total (9–45) and standardized total (0–100) |
| AIEAS_transparency, AIEAS_integrity, AIEAS_awareness | AIEAS subscale item means (items 1–3, 4–6, 7–9) |

`mplus/aipromh_241.dat` holds, in order: ID, AIB1–AIB8, SA1–SA7, PDE1–PDE6, AIB_M, SA_M, PDE_M, AIAS_M, AIEAS; missing = -999.

## License

Data and code are released under the Creative Commons Attribution 4.0 International License (CC BY 4.0). See `LICENSE`.
