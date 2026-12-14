# Heat-Integrated Water & Heat Exchanger Network Synthesis (GAMS Models)

Official open-source GAMS code repository accompanying six peer-reviewed publications on **Heat-Integrated Water Allocation Networks (HIWAN / HIWN)**, **Intra-Plant Heat Exchanger Networks (HEN)**, and **Intra- and Inter-Plant Heat Exchanger Networks (IHEN)** using mathematical programming (MILP / NLP / MINLP) and transshipment-type superstructures.

> **中文简介**：本仓库开源了博士期间发表的 6 篇过程系统工程优化论文对应的 **GAMS** 数学规划模型、算例输入数据（`.gdx` / `.xls`）及求解器配置文件（`.opt`），涵盖热集成水网络（HIWAN/HIWN）、基于转运模型的通用换热网络（HEN）以及间接/直接厂际换热网络（IHEN）。所有代码均按论文算例逐一核对并整理为独立可运行目录。

---

## Publications Covered

| # | Directory | Publication | Model Type | Solvers |
| :-: | :--- | :--- | :--- | :--- |
| 01 | [`01_2016_AppliedEnergy_HIWAN_Parallel`](./01_2016_AppliedEnergy_HIWAN_Parallel) | Hong et al., *Simultaneous optimization of heat-integrated water allocation networks*, **Applied Energy**, 2016, 169, 395–407. [DOI](https://doi.org/10.1016/j.apenergy.2016.01.059) | MINLP (parallel superstructure) | DICOPT, CPLEX, SNOPT / CONOPT / IPOPT |
| 02 | [`02_2017_AppliedEnergy_HIWAN_MILP`](./02_2017_AppliedEnergy_HIWAN_MILP) | Hong et al., *Targeting of heat integrated water allocation networks by one-step MILP formulation*, **Applied Energy**, 2017, 197, 254–269. [DOI](https://doi.org/10.1016/j.apenergy.2017.04.003) | One-step MILP (transshipment) | CPLEX |
| 03 | [`03_2017_CES_HEN_Transshipment`](./03_2017_CES_HEN_Transshipment) | Hong et al., *New transshipment type MINLP model for heat exchanger network synthesis*, **Chemical Engineering Science**, 2017, 173, 537–559. [DOI](https://doi.org/10.1016/j.ces.2017.08.013) | MINLP (linear constraints, transshipment) | DICOPT, CPLEX, IPOPT |
| 04 | [`04_2018_ACSSCE_LargeScale_HIWN`](./04_2018_ACSSCE_LargeScale_HIWN) | Hong et al., *Energy and Water Management for Industrial Large-Scale Water Networks: A Systematic Simultaneous Optimization Approach*, **ACS Sustainable Chemistry & Engineering**, 2018, 6, 2269–2282. [DOI](https://doi.org/10.1021/acssuschemeng.7b03740) | 3-step NLP / MINLP (large-scale HIWN) | IPOPT, DICOPT, CONOPT, CPLEX |
| 05 | [`05_2019_IECR_Indirect_IHEN`](./05_2019_IECR_Indirect_IHEN) | Hong et al., *Indirect Heat Integration across Plants: Novel Representation of Intermediate Fluid Circles*, **Industrial & Engineering Chemistry Research**, 2019, 58, 7233–7246. [DOI](https://doi.org/10.1021/acs.iecr.9b00440) | MINLP (transshipment, intermediate fluid circles) | DICOPT, CONOPT, GUROBI / CPLEX |
| 06 | [`06_2019_Energy_Direct_IHEN`](./06_2019_Energy_Direct_IHEN) | Hong et al., *Transshipment type heat exchanger network model for intra- and inter-plant heat integration using process streams*, **Energy**, 2019, 178, 853–866. [DOI](https://doi.org/10.1016/j.energy.2019.04.112) | MINLP (transshipment, direct process streams) | DICOPT, CONOPT, CPLEX |

> **Note on Copyrighted PDFs**: Publisher-typeset PDF articles are intentionally excluded from this open-source repository to respect publisher copyrights. Please access the articles via the official DOI links above.

---

## Prerequisites & Compatibility Notes

1. **GAMS**: Models were originally developed and solved in **GAMS 23.3** (Papers 01–04) and **GAMS 24.9** (Papers 05–06).
2. **Solvers**: Depending on the paper, licensed GAMS solvers **CPLEX**, **GUROBI**, **DICOPT**, **CONOPT**, **SNOPT**, and **IPOPT** (`coinipopt`) are required.
3. **Modern GAMS (`coinipopt` → `ipopt`)**: Older scripts specify `option nlp=coinipopt;`. In newer GAMS distributions (GAMS 30+), replace `coinipopt` with `ipopt` if GAMS reports an unknown solver name.
4. **Solver Option Files (`.opt`)**: All required `.opt` files (`dicopt.opt`, `cplex.opt`, `conopt.opt`, `gurobi.opt`) are included inside each case directory so `optfile=1` works out of the box. Always run `gams <model>.gms` **from within the case's directory** so GAMS picks up the local `.opt` and `.gdx` files.
5. **Cross-Platform Execution (Papers 05–06)**: Case folders contain pre-generated `.gdx` data files and GDX-reading `.gms` scripts that run on **both Linux and Windows without Microsoft Excel**. Windows users wishing to edit input tables in Excel can use the accompanying `.xls` files and the `windows_excel_masters/` scripts (`GDXXRW`).
6. **Reproducibility & Post-Hoc Exact LMTD**:
   - Because MINLP problems are nonconvex and solver versions / thread scheduling differ across machines, DICOPT/CPLEX/GUROBI may follow slightly different search paths or reach nearby local optima on newer versions.
   - Where a paper's tables report exact-LMTD recalculated TACs (while GAMS optimizes Chen's/Paterson's LMTD approximation or a linearized MILP area), both the exact GAMS objective value and the published table value are documented side-by-side in each paper's `README.md`.
   - Independent verification results obtained on **GAMS 36.2.0 + CPLEX** are logged in [`REPRODUCTION_GAMS36.md`](./REPRODUCTION_GAMS36.md).

---

## Quick Start

Navigate into any paper or case directory and run GAMS directly:

```bash
# Example: Paper 03 (2017 CES), Example 3 (Yee & Grossmann 1990 Ex. 1)
cd 03_2017_CES_HEN_Transshipment
gams ex3_yg1990_ex1_emat02.gms

# Example: Paper 05 (2019 IECR), Example 1 Case 1 (cross-platform GDX input)
cd 05_2019_IECR_Indirect_IHEN/example1_case1_tnit1_epoif0
gams ihen_ex1_case1.gms
```

See each subfolder's `README.md` for detailed case descriptions, solver requirements, expected objective values, and any multi-step execution order.

---

## Citation

If you use any of these models or benchmark data in your research, please cite the corresponding publication(s) listed in [`CITATION.cff`](./CITATION.cff) or each subfolder's `README.md`.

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

@article{Hong2017AE,
  author  = {Hong, Xiaodong and Liao, Zuwei and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Targeting of heat integrated water allocation networks by one-step {MILP} formulation},
  journal = {Applied Energy},
  year    = {2017},
  volume  = {197},
  pages   = {254--269},
  doi     = {10.1016/j.apenergy.2017.04.003}
}

@article{Hong2017CES,
  author  = {Hong, Xiaodong and Liao, Zuwei and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {New transshipment type {MINLP} model for heat exchanger network synthesis},
  journal = {Chemical Engineering Science},
  year    = {2017},
  volume  = {173},
  pages   = {537--559},
  doi     = {10.1016/j.ces.2017.08.013}
}

@article{Hong2018ACSSCE,
  author  = {Hong, Xiaodong and Liao, Zuwei and Sun, Jingyuan and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Energy and Water Management for Industrial Large-Scale Water Networks: A Systematic Simultaneous Optimization Approach},
  journal = {ACS Sustainable Chemistry \& Engineering},
  year    = {2018},
  volume  = {6},
  pages   = {2269--2282},
  doi     = {10.1021/acssuschemeng.7b03740}
}

@article{Hong2019IECR,
  author  = {Hong, Xiaodong and Liao, Zuwei and Sun, Jingyuan and Jiang, Binbo and Wang, Jingdai and Yang, Yongrong},
  title   = {Indirect Heat Integration across Plants: Novel Representation of Intermediate Fluid Circles},
  journal = {Industrial \& Engineering Chemistry Research},
  year    = {2019},
  volume  = {58},
  pages   = {7233--7246},
  doi     = {10.1021/acs.iecr.9b00440}
}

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

## License

This repository is released under the [MIT License](./LICENSE).
