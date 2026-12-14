# 05 — Indirect Heat Integration across Plants: Novel Representation of Intermediate Fluid Circles (*Ind. Eng. Chem. Res.*, 2019)

## Reference

- **Title**: Indirect Heat Integration across Plants: Novel Representation of Intermediate Fluid Circles
- **Authors**: Xiaodong Hong, Zuwei Liao\*, Jingyuan Sun, Binbo Jiang, Jingdai Wang, Yongrong Yang
- **Journal**: *Industrial & Engineering Chemistry Research*, Vol. 58, pp. 7233–7246 (2019)
- **DOI**: https://doi.org/10.1021/acs.iecr.9b00440

```bibtex
@article{Hong2019IECR,
  author  = {Hong, Xiaodong and Liao, Zuwei and Sun, Jingyuan and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Indirect Heat Integration across Plants: Novel Representation of Intermediate Fluid Circles},
  journal = {Industrial \& Engineering Chemistry Research},
  year    = {2019},
  volume  = {58},
  pages   = {7233--7246},
  doi     = {10.1021/acs.iecr.9b00440}
}
```

---

## Model Overview

A transshipment-type **MINLP** model for simultaneous optimization of intra- and inter-plant heat exchanger networks (IHEN) using **intermediate fluid (IF) circles**. Novel mixed-integer linear constraints automatically identify heat-transfer-available temperature intervals for IF circles with unknown inlet/outlet temperatures and heat capacity flowrates, and track inter-plant interconnectivity patterns to account for piping and pumping costs. All constraints remain linear, while the objective function (`TAC = HUC + CUC + EXC + PIC + PMC`) is nonlinear (Chen's LMTD approximation + nonlinear piping/pumping cost correlations).

- **Solvers**: **DICOPT** (MINLP) with **CONOPT** (NLP) and **GUROBI** (Examples 1 Cases 1, 2, 4; Examples 2–3) or **CPLEX** (Example 1 Case 3).
- **Cross-Platform Execution**: Every case subfolder contains a pre-generated `.gdx` input file and a cross-platform `.gms` model that reads `$GDXIN` directly (runs on **both Linux and Windows without Excel**), along with the exact `dicopt.opt`, `conopt.opt`, and `gurobi.opt` / `cplex.opt` files.

---

## Directory & File-to-Paper Mapping

| Directory | Paper Case Study | Parameters & MIP Solver | `dicopt.opt` `optcr` | GAMS Obj. (Chen LMTD, $/yr) | Paper Exact-LMTD TAC ($/yr) | Key Metrics |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| [`example1_case1_tnit1_epoif0/`](./example1_case1_tnit1_epoif0) | **Example 1 — Case 1** (3 plants, 10 streams; Fig. 5, Table S6) | `tnit=1` (19 levels), `epoif=0`, GUROBI | 0.00 | **1,606,245** | **1,606,245** | IF = 102.7 kW/°C, 4 pumps, 14 HEs |
| [`example1_case2_tnit1_epoif1/`](./example1_case2_tnit1_epoif1) | **Example 1 — Case 2** (Fig. 5, Table S6) | `tnit=1` (19 levels), `epoif=1`, GUROBI | 0.00 | **1,630,924** | **1,630,924** | IF = 161.4 kW/°C, 3 pumps, 13 HEs |
| [`example1_case3_tnit0_epoif0/`](./example1_case3_tnit0_epoif0) | **Example 1 — Case 3** (Table S6) | `tnit=0` (14 levels), `epoif=0`, CPLEX | 0.04 | **1,621,355** | **1,621,355** | IF = 118.7 kW/°C, 4 pumps, 16 HEs |
| [`example1_case4_tnit0_epoif1/`](./example1_case4_tnit0_epoif1) | **Example 1 — Case 4** (Table S6) | `tnit=0` (14 levels), `epoif=1`, GUROBI | 0.00 | **1,663,714** | **1,663,714** | IF = 156.6 kW/°C, 3 pumps, 15 HEs |
| [`example2_2plant/`](./example2_2plant) | **Example 2** (2 plants, 19 streams, $\Delta T_{\min}=5.6^\circ\text{C}$; Fig. 6, Table S7) | `ifs=2, exs2=2, tnit=1, cpnk=1, epoif=1`, GUROBI | 0.05 | 13,643,001\* | **13,667,965** | IF = 172.6 kW/°C, 2 pumps, 38 HEs |
| [`example3_5plant/`](./example3_5plant) | **Example 3** (5 plants, 34 streams, $\Delta T_{\min}=10^\circ\text{C}$; Fig. 7, Table 2, Table S8) | `nif=2, ifs=4, tnit=0, mtn=10, mfif=400, cpnk=1, epoif=1`, GUROBI | 0.70 | 4,815,600\* | **4,824,345** | IF = 400 & 108 kW/°C, 7 pumps, 59 HEs |
| [`windows_excel_masters/`](./windows_excel_masters) | Windows `GDXXRW` master scripts | Reads `IHENData.xls` via Excel | — | — | — | Regenerates `.gdx` from edited Excel sheets |

---

## How to Run

### Cross-Platform (Recommended — uses pre-built `.gdx`, no Excel needed)

Run from inside any case folder:

```bash
cd example1_case1_tnit1_epoif0
gams ihen_ex1_case1.gms
```

### Editing Data via Excel (Windows + Microsoft Excel only)

1. Copy the relevant `.xls` file (`IHENData.xls` or `IHENData3.xls`, renamed to `IHENData.xls`) and the corresponding master script from `windows_excel_masters/` into a working folder together with `dicopt.opt`, `conopt.opt`, and `gurobi.opt`/`cplex.opt`.
2. For Example 1 Cases 1–4, start from `example1_case3_tnit0_epoif0/IHENData.xls` (already set to `tnit=0, epoif=0, cpnk=0`) and toggle Excel cells **`AH4` (`tnit`: 0/1)** and **`AO4` (`epoif`: 0/1)**.
3. Run `gams ihen_indirect_master_ex1_ex2.gms` (Examples 1–2) or `gams ihen_indirect_master_ex3.gms` (Example 3).

---

## Reproducibility Notes

1. **\*Exact LMTD Post-Processing (Examples 2 & 3)**: GAMS optimizes Chen's LMTD approximation (`13,643,001 $/yr` in Example 2; `4,815,600 $/yr` in Example 3). The paper's Tables S7–S8 report the exact-LMTD recalculated TACs (`13,667,965 $/yr` and `4,824,345 $/yr`) for the identical optimal network topologies and heat duties.
2. **Thread Setting (`gurobi.opt`)**: The original Xeon server runs used `threads=28`. In this open-source release, `gurobi.opt` is set to `threads=0` (auto-detect available CPU cores) for portability.
3. **Example 3 Runtime**: Example 3 is a large-scale industrial problem (84,052 equations, 6,176 binary variables). The published solution (`4,815,600 $/yr`) was obtained at DICOPT major iteration 2 after ~22.4 h on a 28-thread server (stopped manually via user interrupt).
4. **Literature Crosswalk**: Example 1 corresponds to Bade & Bandyopadhyay (2014) / Chang et al. (2017) Example 2 (hence input filename `IHENData2_0615.gdx`), Example 2 corresponds to Rodera & Bagajewicz (2002) / Chang et al. (2017) Example 1 (`IHENData1_0615.gdx`), and Example 3 corresponds to Chang et al. (2017) Example 3 (`IHENData3_0526V3.gdx`).
