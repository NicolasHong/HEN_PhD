# 01 — Simultaneous Optimization of Heat-Integrated Water Allocation Networks (*Applied Energy*, 2016)

## Reference

- **Title**: Simultaneous optimization of heat-integrated water allocation networks
- **Authors**: Xiaodong Hong, Zuwei Liao\*, Binbo Jiang, Jingdai Wang, Yongrong Yang
- **Journal**: *Applied Energy*, Vol. 169, pp. 395–407 (2016)
- **DOI**: https://doi.org/10.1016/j.apenergy.2016.01.059

```bibtex
@article{Hong2016AE,
  author  = {Hong, Xiaodong and Liao, Zuwei and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Simultaneous optimization of heat-integrated water allocation networks},
  journal = {Applied Energy},
  year    = {2016},
  volume  = {169},
  pages   = {395--407},
  doi     = {10.1016/j.apenergy.2016.01.059}
}
```

---

## Model Overview

Simultaneous **MINLP** formulation combining a linearized Savelski–Bagajewicz water allocation network (WAN) superstructure with a single-stage **parallel heat exchanger network (HEN)** superstructure for single-contaminant heat-integrated water allocation networks (HIWAN). Supports both:
- **Case A (Uniform wastewater treatment)**: Wastewater streams are collected and heat-integrated via $K = 3$ parallel freshwater–wastewater heat exchangers.
- **Case B (Separate / distributed wastewater treatment)**: Each operation's wastewater stream can be heat-integrated separately ($K = 4, 8, 15$).

Each script performs a 2D grid search over minimum temperature approaches $(d_1, d_2)$ and solves the MINLP via **DICOPT** (MIP subsolver: **CPLEX**; NLP subsolver: **SNOPT**, **CONOPT**, or **COINIPOPT**). All problem data are self-contained inside each `.gms` file.

---

## File-to-Paper Mapping

| File | Paper Case Study | Wastewater Mode | Solvers (MINLP / MIP / NLP) | GAMS Objective ($/yr) | Paper Reported TAC ($/yr) | Key Metrics |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| [`ex1_4op_caseA_uniform_ww.gms`](./ex1_4op_caseA_uniform_ww.gms) | Example 1 — Case A (Table 3, Fig. 3a) | Uniform ($K=3$) | DICOPT / CPLEX / SNOPT | 2,669,659 ($d_1=7, d_2=8$) | 2.670 × 10⁶ | FW = 90 kg/s, HU = 3,780 kW, 2 HX + 1 H |
| [`ex1_4op_caseB_separate_ww.gms`](./ex1_4op_caseB_separate_ww.gms) | Example 1 — Case B (Table 4, Fig. 3b) | Separate ($K=4$) | DICOPT / CPLEX / SNOPT | 2,717,186 ($d_1=7, d_2=7$) | 2.717 × 10⁶ | FW = 90 kg/s, HU = 3,780 kW, 4 HX + 1 H |
| [`ex2_8op_caseA_uniform_ww.gms`](./ex2_8op_caseA_uniform_ww.gms) | Example 2 — Case A (Table 6, Fig. 4a) | Uniform ($K=3$) | DICOPT / CPLEX / SNOPT | 3,651,350 ($d_1=8, d_2=6$) | 3.651 × 10⁶ | FW = 126.788 kg/s, HU = 5,325.108 kW, 2 HX + 1 H |
| [`ex2_8op_caseB_separate_ww.gms`](./ex2_8op_caseB_separate_ww.gms) | Example 2 — Case B (Table 7, Fig. 4b) | Separate ($K=8$) | DICOPT / CPLEX / CONOPT | 3,728,561 ($d_1=7, d_2=8$) | 3.729 × 10⁶ | FW = 126.634 kg/s, HU = 5,318.648 kW, 4 HX + 2 H |
| [`ex3_15op_caseA_uniform_ww.gms`](./ex3_15op_caseA_uniform_ww.gms) | Example 3 — Case A (Table 9, Fig. 5a, Table A1) | Uniform ($K=3$) | DICOPT / CPLEX / COINIPOPT | 3,857,187\* ($d_1=6, d_2=6$) | 3.873 × 10⁶ | FW = 100 kg/s, HU = CU = 4,200 kW, 2 HX + 2 H + 1 C |
| [`ex3_15op_caseB_separate_ww.gms`](./ex3_15op_caseB_separate_ww.gms) | Example 3 — Case B (Table 9, Fig. 5b, Table A2) | Separate ($K=15$) | DICOPT / CPLEX / COINIPOPT | 3,934,082\* ($d_1=8, d_2=7$) | 4.002 × 10⁶ | FW = 100 kg/s, HU = CU = 4,200 kW, 4 HX + 2 H + 4 C |

---

## How to Run

Run any case directly from this directory:

```bash
gams ex1_4op_caseA_uniform_ww.gms
```

Each script writes a temporary initialization checkpoint `SUPER_p.gdx` (`savepoint=1`) and a grid-search summary `xxx.gdx` in the current working directory.

---

## Reproducibility Notes

1. **\*Example 3 (15 Operations) Cooler Capital Cost Post-Processing**:
   - In Example 3 ($T_{\text{fw}} = T_{\text{ww}} = 30\,^\circ\text{C}$), the MINLP solves Part 1 to an intermediate discharge temperature of $40\,^\circ\text{C}$, and Part 2 cools wastewater from $40\,^\circ\text{C}$ to $30\,^\circ\text{C}$ using cooling water.
   - Inside `ex3_15op_caseA_uniform_ww.gms` and `ex3_15op_caseB_separate_ww.gms`, `objectequ` contains a fixed constant `+37683.34 + 793800` for cooler investment + utility cost (computed with a single cooler at $U = 1.0\,\text{kW}/(\text{m}^2\cdot\text{K})$).
   - The published Table 9 TAC values (**3.873 × 10⁶ $/yr** for Case A and **4.002 × 10⁶ $/yr** for Case B) replace that placeholder post-hoc with the exact cooler investment at $U = 0.5\,\text{kW}/(\text{m}^2\cdot\text{K})$: 1 cooler ($420\,\text{m}^2$, $52,992/yr) for Case A, and 4 separate coolers ($105,967/yr total) for Case B.
2. **Modern GAMS (`coinipopt`)**: For `ex3_15op_*`, replace `option nlp=coinipopt;` with `option nlp=ipopt;` if running GAMS 30+.
