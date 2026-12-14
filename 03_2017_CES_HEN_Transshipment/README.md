# 03 — New Transshipment Type MINLP Model for Heat Exchanger Network Synthesis (*Chemical Engineering Science*, 2017)

## Reference

- **Title**: New transshipment type MINLP model for heat exchanger network synthesis
- **Authors**: Xiaodong Hong, Zuwei Liao\*, Binbo Jiang, Jingdai Wang, Yongrong Yang
- **Journal**: *Chemical Engineering Science*, Vol. 173, pp. 537–559 (2017)
- **DOI**: https://doi.org/10.1016/j.ces.2017.08.013

```bibtex
@article{Hong2017CES,
  author  = {Hong, Xiaodong and Liao, Zuwei and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {New transshipment type {MINLP} model for heat exchanger network synthesis},
  journal = {Chemical Engineering Science},
  year    = {2017},
  volume  = {173},
  pages   = {537--559},
  doi     = {10.1016/j.ces.2017.08.013}
}
```

---

## Model Overview

A simultaneous transshipment-type **MINLP** model for Heat Exchanger Network (HEN) synthesis that couples heat flow patterns and mass flow patterns via process substreams. It captures stream splitting, stream bypass, isothermal and non-isothermal mixing, recycling flows, exchangers in series, and multiple utilities (including intermediate-interval utilities) while keeping **all constraints strictly linear** (nonlinearity appears only in the objective function via piecewise interval-based Chen or Paterson LMTD area approximations).

- **Solvers**: **DICOPT** (MINLP) with **CPLEX** (MIP) and **COINIPOPT** (NLP).
- **Option Files**: Local `dicopt.opt` and `cplex.opt` are included in this directory (for Examples 1–4, 6 with `stop=2`) and in `ex5_hk2013_ex7_emat05/` (for Example 5 with `stop=0`).
- **Exact LMTD Post-Processing**: As noted in Section 4 of the paper, Tables 6–11 report costs recalculated using exact LMTDs from the GAMS network solutions, whereas the `.gms` models optimize Chen's (Examples 1–5) or Paterson's (Example 6) LMTD approximation.

---

## File-to-Paper Mapping

| File | Paper Example & Benchmark | EMAT | Vars / Disc / Eqs | GAMS Obj. ($/yr) | Paper LMTD TAC ($/yr) | Units |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| [`ex1_4s1_emat20.gms`](./ex1_4s1_emat20.gms) | **Example 1** — Barbaro & Bagajewicz (2005) `4s1` (Table 6, Fig. 10a) | 20 °C | 313 / 140 / 602 | 141,927.35 (Chen) | **141,874.15** | 7 |
| [`ex2_7sp4_emat20.gms`](./ex2_7sp4_emat20.gms) | **Example 2** — Papoulias & Grossmann / Barbaro & Bagajewicz `7sp4` (Table 7, Fig. 11) | 20 °C | 551 / 271 / 1,113 | 437,424.95 (Chen) | **437,121.52** | 10 |
| [`ex3_yg1990_ex1_emat02.gms`](./ex3_yg1990_ex1_emat02.gms) | **Example 3** — Yee & Grossmann (1990) Ex. 1 (Table 8, Fig. 12b) | 2 K | 515 / 232 / 1,245 | 77,233.48 (Chen) | **76,762.71** | 5 |
| [`ex4_yg1990_ex3_emat05.gms`](./ex4_yg1990_ex3_emat05.gms) | **Example 4** — Yee & Grossmann (1990) Ex. 3 (Table 9, Fig. 13) | 5 K | 1,033 / 429 / 2,138 | 571,420.33 (Chen) | **571,323.01** | 7 |
| [`ex5_hk2013_ex7_emat05/ex5_hk2013_ex7_emat05.gms`](./ex5_hk2013_ex7_emat05/ex5_hk2013_ex7_emat05.gms) | **Example 5** — Huang & Karimi (2013) Ex. 7 / multiple utilities (Table 10, Fig. 14) | 5 °C | 431 / 193 / 934 | 1,118,310.62 (Chen) | **1,116,790.05** | 8 |
| [`ex6_na2015_ex3_emat05_paterson.gms`](./ex6_na2015_ex3_emat05_paterson.gms) | **Example 6** — Na et al. (2015) Ex. 3 / multiple utilities (Table 11, Fig. 15) | 5 °C | 96 / 45 / 204 | 1,554,167.93 (Paterson) | **1,557,612.03** | 7 |

---

## How to Run

For Examples 1, 2, 3, 4, and 6 (uses `dicopt.opt` with `stop=2`):

```bash
gams ex1_4s1_emat20.gms
gams ex2_7sp4_emat20.gms
gams ex3_yg1990_ex1_emat02.gms
gams ex4_yg1990_ex3_emat05.gms
gams ex6_na2015_ex3_emat05_paterson.gms
```

For Example 5 (run from inside its subdirectory so it uses `dicopt.opt` with `stop=0` and `reslim=120`):

```bash
cd ex5_hk2013_ex7_emat05
gams ex5_hk2013_ex7_emat05.gms
```

---

## Reproducibility Notes

1. **Modern GAMS (`coinipopt`)**: All scripts declare `option nlp=coinipopt;`. In GAMS 30+, change `coinipopt` to `ipopt` if needed.
2. **Example 5 `dicopt.opt`**: Example 5 is placed in its own subfolder because the published run used `stop=0` (with `reslim=120` s) rather than `stop=2`.
3. **Minor Paper Errata Noted During Verification**:
   - Table 5 reports `3482` nonzeros for Example 5 (actual model has `2,482` nonzeros).
   - Table 11 prints Example 6 EXC as `2662224.36` (extra leading `2`; actual LMTD EXC = `266,224.26 $/yr`, UC = `1,291,387.77 $/yr`, TAC = `1,557,612.03 $/yr`).
