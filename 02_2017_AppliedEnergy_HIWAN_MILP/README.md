# 02 — Targeting of Heat Integrated Water Allocation Networks by One-Step MILP Formulation (*Applied Energy*, 2017)

## Reference

- **Title**: Targeting of heat integrated water allocation networks by one-step MILP formulation
- **Authors**: Xiaodong Hong, Zuwei Liao\*, Binbo Jiang, Jingdai Wang, Yongrong Yang
- **Journal**: *Applied Energy*, Vol. 197, pp. 254–269 (2017)
- **DOI**: https://doi.org/10.1016/j.apenergy.2017.04.003

```bibtex
@article{Hong2017AE,
  author  = {Hong, Xiaodong and Liao, Zuwei and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Targeting of heat integrated water allocation networks by one-step {MILP} formulation},
  journal = {Applied Energy},
  year    = {2017},
  volume  = {197},
  pages   = {254--269},
  doi     = {10.1016/j.apenergy.2017.04.003}
}
```

---

## Model Overview

A **one-step MILP** targeting formulation for single-contaminant, fixed-contaminant-load Heat Integrated Water Allocation Networks (HIWAN). Extending the Papoulias–Grossmann transshipment model, it couples **mass flow patterns** (substreams) and **heat flow patterns** to simultaneously account for stream splitting, stream bypass, heat exchangers in series, isothermal mixing, non-isothermal mixing, exact heat-exchanger unit counting across adjacent temperature intervals, and piecewise-linear area costs.

- **Solver**: **CPLEX** (`TRANS.optfile=1` with `cplex.opt`: `parallelmode=1`, `threads=0`).
- **Important — Linearized MILP Objective vs. Published Exact TAC**: Each `.gms` file minimizes the **linearized approximate TAC** (using EMAT for area estimation and linear area cost coefficients). The exact TAC values reported in Tables 3–5 and Figs. 10–15 are recalculated post-hoc from the optimal network using exact LMTD and nonlinear exchanger capital cost ($8000 + 1200 \cdot A^{0.6}$).

---

## File-to-Paper Mapping

### Example 1 — 8 Operations (Threshold Problem, Bagajewicz et al., Fig. 10, Table 3, Fig. 11)

Directory: [`example1_8op/`](./example1_8op) (`reslim = 3600` s)

| File | EMAT (°C) | MILP Approx. Obj. ($/yr) | Paper Exact TAC ($/yr) | Key Metrics |
| :--- | :---: | :---: | :---: | :--- |
| `ex1_8op_emat02.gms` | 2 | 4,075,081 | 3,657,398 | FW = 126.325 kg/s, HU = 5,305.631 kW, 2 HX + 1 H |
| `ex1_8op_emat03.gms` | 3 | 3,888,119 | 3,651,758 | FW = 126.325 kg/s, HU = 5,305.631 kW, 2 HX + 1 H |
| `ex1_8op_emat04.gms` | 4 | 3,795,129 | 3,647,908 | FW = 126.333 kg/s, HU = 5,305.987 kW, 2 HX + 1 H |
| **`ex1_8op_emat05_best.gms`** | **5 (Best, Table 3 & Fig. 11)** | **3,743,789** | **3,641,653** | **FW = 126.426 kg/s, HU = 5,309.9 kW, 2 HX + 1 H** |
| `ex1_8op_emat06.gms` | 6 | 3,737,777 | 3,661,853 | FW = 126.537 kg/s, HU = 5,314.545 kW, 2 HX + 2 H |
| `ex1_8op_emat07.gms` | 7 | 3,725,194 | 3,714,511 | FW = 126.325 kg/s, HU = 5,305.631 kW, 3 HX + 1 H |
| `ex1_8op_emat08.gms` | 8 | 3,708,498 | 3,669,145 | FW = 126.403 kg/s, HU = 5,308.939 kW, 3 HX + 1 H |

### Example 2 — 15 Operations (Pinched Problem, Liu et al., Fig. 12, Table 4, Fig. 13)

Directory: [`example2_15op/`](./example2_15op) (`reslim = 72000` s)

| File | EMAT (°C) | MILP Approx. Obj. ($/yr) | Paper Exact TAC ($/yr) | Key Metrics |
| :--- | :---: | :---: | :---: | :--- |
| `ex2_15op_emat01.gms`\* | 1 | 3,627,208 | 2,817,321 | FW = 100 kg/s, HU = CU = 631.575 kW, 6 HX + 1 H + 1 C |
| **`ex2_15op_emat01.5_best.gms`**\* | **1.5 (Best, Table 4 & Fig. 13)** | **3,112,838** | **2,639,049** | **FW = 100 kg/s, HU = CU = 800.172 kW, 6 HX + 1 H + 1 C** |
| `ex2_15op_emat02.gms` | 2 | 2,891,540 | 2,680,799 | FW = 100 kg/s, HU = CU = 1,050.0 kW, 5 HX + 1 H + 1 C |
| `ex2_15op_emat04.gms` | 4 | 2,864,178 | 2,863,871 | FW = 100 kg/s, HU = CU = 1,698.667 kW, 6 HX + 1 H + 1 C |
| `ex2_15op_emat06.gms` | 6 | 3,147,660 | 3,125,792 | FW = 100 kg/s, HU = CU = 2,592.414 kW, 4 HX + 2 H + 1 C |
| `ex2_15op_emat07.gms` | 7 | 3,337,709 | 3,283,644 | FW = 100 kg/s, HU = CU = 2,990.690 kW, 4 HX + 2 H + 1 C |
| `ex2_15op_emat08.gms` | 8 | — | 3,521,769 | FW = 100 kg/s, HU = CU = 3,388.966 kW, 4 HX + 2 H + 1 C |
| **`ex2_15op_emat10.gms`** | **10 (Table 4)** | **3,971,441** | **3,951,376** | **FW = 100 kg/s, HU = CU = 4,200.0 kW, 4 HX + 2 H + 1 C** |

### Example 3 — 5-Operation Industrial PVC Case (Section 5, Fig. 14, Table 5, Fig. 15)

Directory: [`example3_5op_pvc/`](./example3_5op_pvc) (`reslim = 3600` s)

| File | EMAT (°C) | MILP Approx. Obj. ($/yr) | Paper Exact TAC ($/yr) | Key Metrics |
| :--- | :---: | :---: | :---: | :--- |
| `ex3_5op_pvc_emat05.gms` | 5 | 2,318,134 | 2,272,577 | FW = 22.833 kg/s, HU = 4,739 kW, 3 HX + 1 H |
| `ex3_5op_pvc_emat06.gms`† | 6 | 2,296,676 | 2,260,852† | FW = 22.833 kg/s, HU = 4,739 kW, 3 HX + 1 H |
| `ex3_5op_pvc_emat07.gms` | 7 | 2,281,349 | 2,263,741 | FW = 22.833 kg/s, HU = 4,739 kW, 3 HX + 1 H |
| **`ex3_5op_pvc_emat08_best.gms`** | **8 (Best, Table 5 & Fig. 15)** | **2,274,355** | **2,259,662** | **FW = 22.833 kg/s, HU = 4,739 kW, 3 HX + 1 H** |
| `ex3_5op_pvc_emat09.gms` | 9 | 2,304,503 | 2,285,736 | FW = 22.833 kg/s, HU = 4,739 kW, 5 HX + 1 H |
| `ex3_5op_pvc_emat10.gms` | 10 | — | 2,295,679 | FW = 23.405 kg/s, HU = 4,763 kW, 5 HX + 1 H |

> † `ex3_5op_pvc_emat06.gms` was computed during the original EMAT sweep (exact TAC = 2,260,852 $/yr) and is included for completeness; Fig. 14 plots the five points at EMAT = 5, 7, 8, 9, and 10 °C.

---

## How to Run

Run from inside `example1_8op/`, `example2_15op/`, or `example3_5op_pvc/` so GAMS automatically loads the local `cplex.opt`:

```bash
cd example1_8op
gams ex1_8op_emat05_best.gms
```

---

## Reproducibility Notes

1. **Why separate files per EMAT**: Changing EMAT shifts temperature interval boundaries (`tn(n)`), stream start/end interval indices (`sqsthi`, `sqsthe`, `sqstci`, `sqstce`), and occasionally the total number of temperature intervals `k`.
2. **\*Example 2 Hybrid Formulation**: `ex2_15op_emat01.gms` and `ex2_15op_emat01.5_best.gms` index heaters/coolers by substream (`qh(m,ms)`, `qc(l,ls)`), whereas `ex2_15op_emat02.gms` through `ex2_15op_emat10.gms` index heaters/coolers by stream (`qh(m)`, `qc(l)`), matching Paper Eqs. (13)–(36).
3. **Time-Limited MILP Runs**: Original solves terminated within `reslim = 3600` s (Examples 1 & 3; Example 3 EMAT = 5–8 °C solved to optimality in ~86–120 s) and `reslim = 72000` s (Example 2) with small optimality gaps (~1.3–3% when time-limited). Newer CPLEX versions or faster hardware may find improved incumbents within the same time limit.
