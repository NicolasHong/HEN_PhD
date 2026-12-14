# 06 — Transshipment Type Heat Exchanger Network Model for Intra- and Inter-Plant Heat Integration Using Process Streams (*Energy*, 2019)

## Reference

- **Title**: Transshipment type heat exchanger network model for intra- and inter-plant heat integration using process streams
- **Authors**: Xiaodong Hong, Zuwei Liao\*, Jingyuan Sun, Binbo Jiang, Jingdai Wang, Yongrong Yang
- **Journal**: *Energy*, Vol. 178, pp. 853–866 (2019)
- **DOI**: https://doi.org/10.1016/j.energy.2019.04.112

```bibtex
@article{Hong2019Energy,
  author  = {Hong, Xiaodong and Liao, Zuwei and Sun, Jingyuan and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Transshipment type heat exchanger network model for intra- and inter-plant heat integration using process streams},
  journal = {Energy},
  year    = {2019},
  volume  = {178},
  pages   = {853--866},
  doi     = {10.1016/j.energy.2019.04.112}
}
```

---

## Model Overview

A transshipment-type **MINLP** model for simultaneous **intra- and direct inter-plant heat integration (IPHI)** using process streams. Minimizes Total Annual Cost (`TAC = HUC + CUC + EXC + PIC + PMC`), simultaneously incorporating multiple utility levels, heat exchanger capital costs, inter-plant piping capital costs (Schedule 80 steel pipes), and pumping capital + operating costs (accounting for both pipeline and heat-exchanger pressure drops), while keeping **all constraints linear**.

Two inter-plant stream transportation assumptions are modeled:
- **`NS` (No Splits, Eqs. 11a–11f)**: Process streams transported across plants cannot be split.
- **`AS` (Allowing Splits, Eqs. 12a–12f)**: Substreams of a process stream may be split and transported independently across plants.

- **Solvers**: **DICOPT** (MINLP) with **CPLEX** (MIP) and **CONOPT** (NLP).
- **Cross-Platform Execution**: Each case directory contains a pre-generated `.gdx` input file and a cross-platform `.gms` script (no Excel required), the corresponding `IHENData.xls` workbook, and the exact `dicopt.opt`, `cplex.opt`, and `conopt.opt` files.

---

## Directory & File-to-Paper Mapping

All four published cases feature 3 plants at 250 m inter-plant distance and $\Delta T_{\min} = 10\,^\circ\text{C}$.

| Directory | Paper Case Study | Key Settings | `dicopt.opt` `optcr` | GAMS Obj. ($/yr) | Paper Reported TAC ($/yr) | Key Metrics |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| [`example1_NS/`](./example1_NS) | **Example 1 — No Splits** (Section 4.1, Fig. 5a, Table 3) | `pnls=(2,2,2)`, `pnms=(2,2,2)`, `nex=0` | 0.00 | **1,819,199**\* | 1,820,098\* | 14 HEs (3 inter-plant), HU = 2,710 kW, CU = 53,560 kW |
| [`example1_AS/`](./example1_AS) | **Example 1 — Allowing Splits** (Section 4.1, Fig. 5b, Table 3) | `pnls=(2,2,1)`, `pnms=(2,1,2)`, `nex=0` | 0.00 | **1,671,023** | **1,671,023** | 14 HEs (5 inter-plant), HU = 2,776 kW, CU = 53,626 kW |
| [`example2_NS/`](./example2_NS) | **Example 2 — No Splits** (Section 4.2, Fig. 6a, Table 4) | `pnls=(2,2,1)`, `pnms=(1,1,2)`, `nex=18` | **0.10** | **3,569,363** | **3,569,363** | 18 HEs (5 inter-plant), HU = 36,500 kW, CU = 35,600 kW |
| [`example2_AS/`](./example2_AS) | **Example 2 — Allowing Splits** (Section 4.2, Fig. 6b, Table 4) | `pnls=(2,2,1)`, `pnms=(1,1,2)`, `nex=20`, `1e-7` obj scale | 0.00 | 3,510,861\*\* | **3,523,252**\*\* | 20 HEs (7 inter-plant), HU = 35,500 kW, CU = 34,600 kW |
| [`windows_excel_masters/`](./windows_excel_masters) | Windows `GDXXRW` master scripts | Reads `IHENData.xls` via Excel | — | — | — | Regenerates `IHENData.gdx` from Excel |

---

## How to Run

### Cross-Platform (Recommended — uses pre-built `.gdx`, no Excel needed)

Run from inside any case directory:

```bash
cd example1_AS
gams ihen_ex1_AS.gms
```

### Editing Data via Excel (Windows + Microsoft Excel only)

Copy the desired master script from `windows_excel_masters/` into a case directory containing `IHENData.xls` and the solver `.opt` files, then run GAMS (for `example2_AS`, adjust the objective scaling factor from `1e-6` to `1e-7` in `tace4` and `truetac1` inside `ihen_direct_AS_excel.gms`).

---

## Reproducibility & Transparency Notes

To preserve exact archival reproducibility of the published paper, the GAMS files in `example1_*` and `example2_*` are kept verbatim from the published runs. Users extending these models should note the following details uncovered during code auditing:

1. **\*Example 1 NS Paper Typo**: In Table 3, cold utility duty was printed as `53,650 kW` (`CUC = 536,500`, `TAC = 1,820,098`) due to a digit transposition; the actual GAMS solution and Fig. 5a cooler sum are `53,560 kW` (`CUC = 535,600`, `TAC = 1,819,199`). EXC, PIC, and PMC match Table 3 to the exact dollar.
2. **\*\*Implementation Typo in `AS` Cold-Stream Pipeline Pressure Drop**: While Eq. (26b) in the published paper is exact, the archival `AS` scripts (`example1_AS/ihen_ex1_AS.gms`, `example2_AS/ihen_ex2_AS.gms`, and `windows_excel_masters/ihen_direct_AS*.gms`) inadvertently used `**` instead of `*` in the cold-stream inter-plant pipeline $\Delta P$ term (`xpmk(pp,m,ms,k,p)**(Ac(pp,m)*dd(pp,p)*...)` and the corresponding post-processing `pmsk` term), which evaluates to `1` Pa instead of the pipeline pressure drop when active. (The `NS` scripts do **not** have this typo, and all hot-stream pipeline $\Delta P$, exchanger $\Delta P$, and piping investment terms in `AS` are unaffected.)
   - **Impact on Example 1 AS (Table 3, Fig. 5b)**: Only one cold stream (`P1 C1`, 500 m) crosses plants. Recalculating with exact cold-stream pipeline $\Delta P$ increases `PMC` from `65,188` to `70,445 $/yr` (`+5,257 $/yr`) and exact-LMTD `TAC` from `1,671,023` to `1,676,537 $/yr` (`+0.33%`), which does not alter any qualitative or quantitative conclusions of the paper.
   - **Impact on Example 2 AS (Table 4, Fig. 6b)**: Table 4 already reports the **exact independently recalculated costs** (`EXC = 1,019,566`, `PIC = 165,363`, `PMC = 92,325`, `TAC = 3,523,252 $/yr`) including all cold-stream pipeline pressure drops for the feasible topology obtained from `example2_AS/ihen_ex2_AS.gms` (which also had a post-processing `sqstci(p,m)` vs. `sqstci(pp,m)` index typo in its printed `pipingcost` summary, fixed in `windows_excel_masters/ihen_direct_AS_cleaned_excel.gms`).
   - **Guidance for reuse**: If building new studies on top of the `AS` formulation, change `**(` to `*(` in the cold-stream `xpmk` / `pmsk` pressure-drop terms.
3. **Example 2 AS DICOPT Termination**: On GAMS 24.9.2, `ihen_ex2_AS.gms` finds the published 20-HX solution at DICOPT major iteration 2 before terminating with a solver status stop; this behavior reproduces the published Fig. 6b network.
