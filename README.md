# Systems Decision Analytics

**Advanced Optimisation | Dynamic Systems | Computational Decision Analytics**

## Overview

Systems Decision Analytics is a research-oriented MATLAB repository exploring advanced mathematical optimisation and computational intelligence methodologies for complex systems modelling, control and decision-making problems.

The repository focuses on the application of advanced niching and global optimisation algorithms to nonlinear and multimodal optimisation problems, with particular emphasis on dynamic systems and industrial applications.

## Research Areas

| Research area | Application |
| --- | --- |
| Mathematical optimisation | Nonlinear and multimodal decision problems |
| Fractional-order control | FOPID controller tuning for linear time-invariant systems |
| Optimal control | Optimal trajectory determination for dynamic systems |
| System identification | Model calibration and parameter estimation |
| Computational intelligence | Advanced niching and metaheuristic algorithms |
| Decision analytics | Evaluation of alternative solutions under system constraints |

## Repository Structure

### 1. Fractional-Order PID Tuning Using Advanced Niching for LTI Systems

Investigates advanced optimisation methodologies for tuning fractional-order proportional-integral-derivative (FOPID) controllers for linear time-invariant (LTI) systems.

| File | Description |
| --- | --- |
| `solvers/FOPID_SOLVER_LIST_CONFIG.m` | Solver configuration |
| `test_problems/LTI_SYS_PROBLEMS.m` | LTI system test problems |
| `FOPID_TUNING_ANALYSIS.m` | FOPID tuning and analysis script |

### 2. Optimal-Trajectory Control Using Advanced Niching Algorithms

Explores the application of advanced niching and metaheuristic optimisation algorithms to optimal trajectory control problems in dynamic systems.

| File | Description |
| --- | --- |
| `solvers/OPT_CONTROL_SOLVERS.m` | Optimal control solver configuration |
| `test_problems/META_HEURISTIC_OPT_CONTROL_TEST_PROBLEMS.m` | Metaheuristic optimal control test problems |
| `OPT_CONTROL_SIMULATION_TEST.m` | Optimal control simulation and testing script |

### 3. System Identification Using Advanced Niching Algorithms

Investigates optimisation-based system identification and parameter estimation, including photovoltaic (PV) system modelling.

| File | Description |
| --- | --- |
| `PV_modelling_and_estimation.m` | PV modelling and parameter estimation script |

## Methodological Foundations

- Nonlinear global optimisation
- Niching-based optimisation algorithms
- Metaheuristic and evolutionary computation
- Dynamic systems modelling and simulation
- Fractional-order control
- Optimal trajectory control
- System identification and parameter estimation
- Comparative computational experimentation

## Potential Applications

The methodologies explored in this repository have potential applications in:

- Industrial process optimisation and control
- Engineering systems design
- Energy systems modelling and parameter estimation
- Operational optimisation
- Computational decision-support systems
- Applied scientific and engineering research

## Requirements and Dependencies

- MATLAB
- Relevant MATLAB toolboxes, depending on the selected experiment
- Supporting MATLAB optimisation libraries and research-specific dependencies

### Availability of MATLAB Libraries

Supporting MATLAB libraries and algorithm implementations are available on request (on demand). Selected reusable computational and optimisation tools are available through the [KANISA repository](https://github.com/YvesMatanga/KANISA).

This repository does not necessarily contain all dependencies required to reproduce every experiment independently. Please contact the author for the relevant libraries, dependency information and research-specific configurations.

## Getting Started

Clone the repository:

```bash
git clone https://github.com/YvesMatanga/Systems-Decision-Analytics.git
```

Open the repository in MATLAB, navigate to the relevant research directory, review the solver configurations and test problems, and ensure that the required libraries are available before running the corresponding analysis or simulation script.

## Related Research

The methodologies and computational experiments presented in this repository are associated with the following research publications on global optimisation, advanced niching algorithms, optimal control and system identification.

- Matanga, Y., Owolawi, P., Du, C., & van Wyk, E. (2024). Niching global optimisation: Systematic literature review. *Algorithms*, 17(10), 448.
- Matanga, Y., Sun, Y., & Wang, Z. (2023). Nonlinear optimal control using sequential niching differential evolution and parallel workers. *Journal of Advances in Information Technology*, 14(2), 257–263.
- Sun, Y., Wang, Z., & Matanga, Y. (2023). Nonlinear system identification using a semi concurrent sequential niching framework. *Proceedings of the 2023 7th International Conference on Computer Science*. ACM.
- Matanga, Y., Sun, Y., & Wang, Z. (2022). Globally convergent fractional order PID tuning for AVR systems using sequentially niching metaheuristics. *2022 7th International Conference on Robotics and Automation*. IEEE.
- Matanga, Y., Sun, Y., & Wang, Z. (2021). Hybrid PSO-alphaBB global optimisation for C2 box-constrained multimodal NLPs. *IEEE Access*.

For additional publications and research contributions, please visit the author's [Google Scholar profile](https://scholar.google.com/citations?user=J-QSVikAAAAJ&hl=en&oi=ao).

## Related Repository

[KANISA — Computational Analytics and Optimisation Library](https://github.com/YvesMatanga/KANISA)

## Author

**Ngoma Yves Matanga, PhD**

Decision Analytics & Optimisation | Quantitative Research | Data Science

- [GitHub](https://github.com/YvesMatanga)
- [Google Scholar](https://scholar.google.com/citations?user=J-QSVikAAAAJ&hl=en&oi=ao)
- Research and collaboration enquiries: yves.matanga@gmail.com

## Research Use

This repository presents research-oriented computational implementations. Users should verify the suitability, assumptions and performance of the methodologies before applying them to operational or industrial systems.

For reuse permissions and access to supporting libraries, contact the author.
