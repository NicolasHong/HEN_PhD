# 04 — Energy and Water Management for Industrial Large-Scale Water Networks (*ACS Sustainable Chemistry & Engineering*, 2018)

## Reference

- **Title**: Energy and Water Management for Industrial Large-Scale Water Networks: A Systematic Simultaneous Optimization Approach
- **Authors**: Xiaodong Hong, Zuwei Liao\*, Jingyuan Sun, Binbo Jiang, Jingdai Wang, Yongrong Yang
- **Journal**: *ACS Sustainable Chemistry & Engineering*, Vol. 6, pp. 2269–2282 (2018)
- **DOI**: https://doi.org/10.1021/acssuschemeng.7b03740

```bibtex
@article{Hong2018ACSSCE,
  author  = {Hong, Xiaodong and Liao, Zuwei and Sun, Jingyuan and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Energy and Water Management for Industrial Large-Scale Water Networks: A Systematic Simultaneous Optimization Approach},
  journal = {ACS Sustainable Chemistry \& Engineering},
  year    = {2018},
  volume  = {6},
  pages   = {2269--2282},
  doi     = {10.1021/acssuschemeng.7b03740}
}
```

---

## Model Overview

A **three-step simultaneous optimization strategy** for large-scale Heat Integrated Water Networks (HIWN) incorporating water-using units (WUs), wastewater treatment units (WTs), multiple contaminants, and a transshipment-based HEN with linear constraints:
- **Step 1 (NLP, `COINIPOPT`)**: Minimize freshwater consumption (`fresh`) to initialize water-network nonlinearities (omitted in Example 1).
- **Step 2 (MINLP, `DICOPT` = `CONOPT` + `CPLEX`)**: Minimize relaxed TAC (`rTAC`, coded as variable `stac`) with linear overestimated temperature differences and linearized capital costs; also evaluates accurate TAC (`cTAC`, coded as parameter `rtac`).
- **Step 3 (MINLP, `DICOPT` = `CONOPT` + `CPLEX`)**: Minimize rigorous TAC (`tac`) initialized from the Step 2 solution.

Every `.gms` script is self-contained (all problem data hardcoded, and `conopt.opt`, `cplex.opt`, `dicopt.opt` generated dynamically via `$onecho`). For large-scale Examples 1 and 2, Step 1+2 and Step 3 are split into paired scripts connected via a relative `.gdx` checkpoint.

---

## Directory & File-to-Paper Mapping

### 1. `main_strategy/` — Main Results (Tables 1–5, Figs. 4–7, 9–10)

| File(s) | Paper Case Study | Step 2 `rTAC` ($/yr) | Step 3 `TAC` ($/yr) | Key Metrics |
| :--- | :--- | :---: | :---: | :--- |
| `ex1_step2_rtac.gms` → `ex1_step3_tac.gms` | **Example 1** (10 WUs, 4 contaminants, $\Delta T_{\min}=10^\circ\text{C}$; Table 1, Fig. 4, Table 5) | 2,845,362.3 | **3,123,261.8** | FW = 120.128 kg/s, SW = 45.002 kg/s, HU = 6,935.45 kW, CU = 1,890.09 kW, 6 HEs |
| `ex2_step1_2_rtac.gms` → `ex2_step3_tac.gms` | **Example 2** (15 WUs, 1 contaminant, $\Delta T_{\min}=10^\circ\text{C}$; Table 2, Fig. 5, Table 5) | 3,607,524.5 | **3,876,046.5** | FW = 100.000 kg/s, HU = CU = 4,200.00 kW, 6 HEs |
| `ex3_dt10.gms` | **Example 3** (2 non-isothermal WUs, 1 WT, 3 contaminants, $\Delta T_{\min}=10^\circ\text{C}$; Fig. 6, Table 5) | 4,735,135.0 | **5,038,792.2** | FW = 27.778 kg/s, WT = 41.667 kg/s, HU = 1,905.32 kW, CU = 697.67 kW, 4 HEs |
| `ex4_case1_dt10.gms` | **Example 4, Case 1** (3 WUs, 1 WT, 3 contaminants, $\Delta T_{\min}=10^\circ\text{C}$; Table 3, Fig. 7, Table 5) | 1,720,531.1 | **1,812,594.1** | FW = 30.000 kg/s, WT = 73.571 kg/s, HU = 1,260 kW, CU = 3,780 kW, 5 HEs |
| `ex4_case1_dt1.4_best.gms` | **Example 4, Case 1** (optimal $\Delta T_{\min}=1.4^\circ\text{C}$; Table 3, Fig. 9) | 1,098,847.8 | **1,317,391.1** | FW = 30.000 kg/s, WT = 74.301 kg/s, HU = 176.40 kW, CU = 2,696.40 kW, 4 HEs |
| `ex4_case2_dt10.gms` | **Example 4, Case 2** (3 WUs, 3 WTs, 2 FW sources, $\Delta T_{\min}=10^\circ\text{C}$; Table 4, Fig. 10, Table 5) | 1,735,822.9 | **1,915,940.6** | FW(20°C) = 40.000, FW(80°C) = 0.466, WT2 = 71.635, HU = 2,520 kW, CU = 937.87 kW, 5 HEs |

### 2. `ex4_case1_dt_sweep/` — $\Delta T_{\min}$ Sensitivity Study (Fig. 8)

Contains all 10 self-contained scripts (`ex4_case1_dt0.5.gms` through `ex4_case1_dt10.0.gms`) for $\Delta T_{\min} \in \{0.5, 1.0, 1.3, 1.4, 1.5, 2.0, 4.0, 6.0, 8.0, 10.0\}^\circ\text{C}$, reproducing the complete `rTAC` vs. `TAC` curves in Fig. 8.

### 3. `strategy_oc_comparison/` — Operating-Cost Strategy Comparison (Table 6)

Minimizes operating cost (`oc`) instead of `rTAC` in Step 2:

| File(s) | Table 6 Column | Step 2 `OC` ($/yr) | Step 3 `TAC` ($/yr) |
| :--- | :--- | :---: | :---: |
| `ex1_oc_step2.gms` → `ex1_oc_step3.gms` | Example 1 (OC) | 2,739,073.5 | **3,122,869.0** |
| `ex2_oc_step1_2.gms` → `ex2_oc_step3.gms` | Example 2 (OC) | 3,503,400.0 | **3,883,874.4** |
| `ex3_oc_dt10.gms` | Example 3 (OC) | 3,866,418.8 | **5,038,792.2** |
| `ex4_case1_oc_dt10.gms` | Example 4, Case 1 (OC) | 1,592,436.3 | **1,821,853.5** |
| `ex4_case2_oc_dt10.gms` | Example 4, Case 2 (OC) | 1,577,404.9 | **1,938,421.6** |

---

## How to Run

For single-file cases (Examples 3 and 4):
```bash
cd main_strategy
gams ex3_dt10.gms
```

For paired two-stage cases (Examples 1 and 2 — run Step 2 first so it writes the `.gdx` checkpoint for Step 3):
```bash
cd main_strategy
gams ex1_step2_rtac.gms
gams ex1_step3_tac.gms
```

---

## Reproducibility Notes

1. **Variable naming convention in code**: `stac` corresponds to the paper's **`rTAC`** (relaxed TAC), while parameter `rtac` corresponds to the paper's **`cTAC`** (accurate TAC evaluated at the Step 2 point).
2. **Modern GAMS (`coinipopt`)**: Replace `option nlp=coinipopt;` with `option nlp=ipopt;` if running GAMS 30+.
3. **Note on Example 1 & 2 GDX checkpoint names**: The internal `Execute_unload` / `Execute_load` checkpoint strings in the paired Example 1 & 2 scripts were normalized to space-free ASCII names (`ex1_step2_init`, `ex2_step2_init`, `ex1_oc_step2_init`, `ex2_oc_step2_init`) without modifying any mathematical statements.
