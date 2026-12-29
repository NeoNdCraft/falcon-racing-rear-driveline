# Rear Driveline Package & Differential — Falcon Racing Formula Student

**Final-year mechanical engineering design project**  
Tshwane University of Technology · BEng Tech (Mechanical Engineering) · October 2026

**Author:** Neo Thuputlela ([@NeoNdCraft](https://github.com/NeoNdCraft))  
**Supervisor:** Dr T. B. Radebe  
**Vehicle:** Falcon Racing 2026 Formula Student car

[**Final report (PDF, 108 pages)**](The%20Design%20of%20a%20Rear%20Driveline%20Package%20and%20Differential%20for%20Falcon%20Racing%20Formula%20Student%20Car%20FINAL.pdf) · [Manufacturing Data Pack](DATA%20PACK%20DRIVELINE%20PACKAGE/) · [Manufacturing drawings](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/) · [Costing (BOQ)](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D2%3B%20BILL%20OF%20QUANTITIES%20%28BOQ%29/Costing%202.xlsx) · [FMEA](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C2%3B%20FAILURE%20MODE%20EFFECT%20ANALYSIS%20%28FMEA%29/Design%20Failure%20Mode%20and%20Effect%20Analysis.xlsx) · [MATLAB/Simscape model](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B2%3B%20MATLAP%20SCRIPTS%20%26%20PERFORMANCE/Cat06_Simscape/README.md)

> **Project status — design stage.** This repository documents concept selection, detailed design, finite-element analysis, traction modelling, manufacturing planning and costing. A prototype was not built or tested. The splined and welded half-shaft joints fall below the report's structural criteria and require redesign before manufacture.

---

## Overview

This project develops a complete rear driveline package for the Falcon Racing 2026 Formula Student car. The system transmits engine torque through a chain drive to a custom-housed, gear-type limited-slip differential and hollow half-shafts with tripod constant-velocity (CV) joints, while meeting the vehicle's packaging, mass, cost and Formula Student safety constraints.

The design was developed from a product design specification (PDS) through concept generation, a weighted Pugh trade-off, engineering calculations, SolidWorks CAD, ANSYS Mechanical FEA, MATLAB/Simscape traction modelling, design FMEA, manufacturing drawings and a bill of quantities. The selected concept was an **indexable-pivot Torsen-type limited-slip differential with hollow half-shafts**, which scored **2.75** in the weighted Pugh matrix.

### System architecture

```mermaid
flowchart LR
    E["Engine output"] --> CH["Chain drive<br/>front sprocket to driven sprocket"]
    CH --> DIFF["Custom-housed gear-type LSD<br/>(Torsen-style)"]
    DIFF --> LHS["LHS hollow half-shaft<br/>+ tripod CV joints"]
    DIFF --> RHS["RHS hollow half-shaft<br/>+ tripod CV joints"]
    LHS --> LW["LHS rear wheel"]
    RHS --> RW["RHS rear wheel"]
    PIV["Pivot and turnbuckle<br/>chain tensioner"] -.-> DIFF
```

---

## Results at a glance

Values are as reported in the final report. Requirements and design targets are those stated in the report and PDS.

| Metric | Reported result | Requirement / benchmark | Assessment |
|---|---:|---:|---|
| Modelled package mass | 13.861 kg | ≤ 15 kg | Within limit (CAD mass model) |
| Estimated cost | R23,006.33 | ≤ R25,000 | Within budget (estimate, not quotations) |
| Torque available per wheel | 421.5 N·m | ≥ 248.68 N·m required | Sufficient for the modelled case (1.69× the required torque) |
| Tyre-grip torque limit per wheel | 308.0 N·m | — | 27% below available torque; traction-limited |
| CV-joint angle | 7.6° | ≤ 12° | Within limit (calculated) |
| Differential case fatigue FOS | 3.609 | ≥ 1.5 | Passes |
| Mount bracket fatigue FOS | 3.418 | ≥ 1.5 | Passes; lightening opportunity |
| Hollow half-shaft FOS | 2.145 | 2.5 design factor | Below design factor; tube is adequate, joint detail governs |
| Splined joint fatigue / static FOS | 0.990 / 0.875 | 1.5 / 2.5 | **Does not meet — redesign required** |
| Welded joint fatigue / static FOS | 0.996 / 0.987 | 1.5 / 2.5 | **Does not meet — redesign required** |

*FOS = factor of safety. The PDS also quotes 2.5 for fatigue in its performance table, while the report assesses fatigue against 1.5; the report identifies this ambiguity as an item to resolve at sign-off. The report also quotes a separate shaft fatigue value of 2.427 in one check; the 2.145 and 2.427 results need reconciliation.*

### Key engineering findings

- **The car is traction-limited, not torque-limited.** Available torque (421.5 N·m per wheel) exceeds the 248.68 N·m demand, but the tyres can only transmit about 308.0 N·m. Additional engine torque would mainly cause wheel spin; grip development is the higher-value next step.
- **Two local joints govern structural risk.** The spline tooth roots (fatigue FOS 0.990, static FOS 0.875) and weld toe (fatigue FOS 0.996, static FOS 0.987) fall below unity. The report recommends local geometry and heat-treatment changes rather than a whole-system redesign.
- **The differential case and mounting bracket are comfortably strong.** Their fatigue FOS values of 3.609 and 3.418 exceed the target, and the bracket can be lightened.
- **Several claims remain unverified.** The PDS uses Yamaha YZF-R6 torque data while the final calculations use a Honda CBR600RR basis; the torque-basis deviation and the measured torque bias ratio (TBR) still need reconciliation. Mass, cost, articulation, leak, endurance and commissioning checks are design-stage estimates or plans, not physical test results.

---

## Repository guide

The report and the Manufacturing Data Pack are kept at the repository root with their **original folder names, file names and nested structure** (the report file carries the team name `Falcon` in place of the university abbreviation) (one oversized FEA archive is omitted; see [Large-file note](#large-file-note)). The report appears at the root and also as a copy inside the Data Pack, exactly as in the original submission package. Some original names contain spaces, semicolons and the spelling `MATLAP`; these are preserved so that the repository matches the submitted project.

```text
.
├── README.md
├── CITATION.cff
├── .gitattributes
├── The Design of a Rear Driveline Package and Differential for Falcon Racing Formula Student Car FINAL.pdf
└── DATA PACK DRIVELINE PACKAGE
    ├── The Design of a Rear Driveline Package and Differential for Falcon Racing Formula Student Car FINAL.pdf
    ├── Appendix A; Project Definition & Specifications
    │   ├── APPENDIX A1; PRODUCT DESIGN SPECIFICATIONS
    │   └── APPENDIX A2; PROJECT PLAN
    ├── Appendix B; Design Calculations & Geometry
    │   ├── APPENDIX B1; COMPUTER AIDED DESIGN (CAD) PROJECT
    │   └── APPENDIX B2; MATLAP SCRIPTS & PERFORMANCE
    │       └── Cat06_Simscape
    │           ├── +cat06
    │           └── results
    ├── Appendix C; Analysis & Verification
    │   ├── APPENDIX C1; FINITE ELEMENT ANALYSIS (FEA) PROJECTS
    │   └── APPENDIX C2; FAILURE MODE EFFECT ANALYSIS (FMEA)
    ├── Appendix D; Manufacturing & Costing
    │   ├── APPENDIX D1; MANUFACTURING DRAWINGS
    │   └── APPENDIX D2; BILL OF QUANTITIES (BOQ)
    └── Appendix E; Supporting References
        └── REFERENCE CATALOGUE
```

### Data Pack index

| Appendix | Subfolder | Contents | Files | Browse |
|---|---|---|---:|---|
| **A** — Project definition & specifications | A1 | Product design specification (PDS rev 1) | 1 PDF | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20A%3B%20Project%20Definition%20%26%20Specifications/APPENDIX%20A1%3B%20PRODUCT%20DESIGN%20SPECIFICATIONS/) |
| | A2 | Project plan | 1 PDF | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20A%3B%20Project%20Definition%20%26%20Specifications/APPENDIX%20A2%3B%20PROJECT%20PLAN/) |
| **B** — Design calculations & geometry | B1 | SolidWorks parts and assemblies, final driveline assembly, STEP file | 37 | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B1%3B%20COMPUTER%20AIDED%20DESIGN%20%28CAD%29%20PROJECT/) |
| | B2 | MATLAB calculation PDFs (Cat01–Cat10) and the Cat06 Simscape traction model | 24 | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B2%3B%20MATLAP%20SCRIPTS%20%26%20PERFORMANCE/) · [Model README](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B2%3B%20MATLAP%20SCRIPTS%20%26%20PERFORMANCE/Cat06_Simscape/README.md) |
| **C** — Analysis & verification | C1 | ANSYS Mechanical FEA archives (3 included) and log | 4* | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C1%3B%20FINITE%20ELEMENT%20ANALYSIS%20%28FEA%29%20PROJECTS/) |
| | C2 | Design failure mode and effect analysis (FMEA) | 1 XLSX | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C2%3B%20FAILURE%20MODE%20EFFECT%20ANALYSIS%20%28FMEA%29/) |
| **D** — Manufacturing & costing | D1 | General arrangement, assembly drawing and component detail drawings | 9 PDFs | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/) |
| | D2 | Bill of quantities and costing | 1 XLSX | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D2%3B%20BILL%20OF%20QUANTITIES%20%28BOQ%29/) |
| **E** — Supporting references | Catalogue | FSAE 2026 rules, supplier catalogues and Torsen drawing | 4 PDFs | [Open folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20E%3B%20Supporting%20References/REFERENCE%20CATALOGUE/) |

\* The 1.31 GB `Inboard Tripod Cup (RHS) FEA.mechpz` archive is **not included** because GitHub rejects individual files larger than 100 MB. The other three FEA archives are included. See [Large-file note](#large-file-note).

### Manufacturing and verification quick links

| Package | Direct links |
|---|---|
| **Final report** | [Full report (108 pages)](The%20Design%20of%20a%20Rear%20Driveline%20Package%20and%20Differential%20for%20Falcon%20Racing%20Formula%20Student%20Car%20FINAL.pdf) |
| **Product design specification** | [PDS rev 1](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20A%3B%20Project%20Definition%20%26%20Specifications/APPENDIX%20A1%3B%20PRODUCT%20DESIGN%20SPECIFICATIONS/N%20Thuputlela%20223148891%20PDS%20rev%201.PDF) |
| **Project plan** | [Project plan](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20A%3B%20Project%20Definition%20%26%20Specifications/APPENDIX%20A2%3B%20PROJECT%20PLAN/PROJECT%20PLAN.pdf) |
| **Manufacturing drawings (D1)** | [General arrangement](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/DRIVELINE%20PACKAGE%20GENERAL%20ARRANGEMENT.pdf) · [Assembly drawing](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Assembly%20Drawing.PDF) · [Differential case](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Differential%20Case%20Details.pdf) · [Differential cap](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Differential%20Cap%20Details.pdf) · [Half-shaft assembly](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Half-Shaft%20Assembly%20Details.pdf) · [Inboard tripod cup](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Inboard%20Tripod%20Cup%20Details.pdf) · [Mount bracket LHS](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Mount%20Bracket%20%28LHS%29%20Details.pdf) · [Mount bracket RHS](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Mount%20Bracket%20%28RHS%29%20Details.pdf) · [Scatter shield](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D1%3B%20MANUFACTURING%20DRAWINGS/Scatter%20Shield%20Details.pdf) |
| **Costing (D2)** | [Costing 2.xlsx](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20D%3B%20Manufacturing%20%26%20Costing/APPENDIX%20D2%3B%20BILL%20OF%20QUANTITIES%20%28BOQ%29/Costing%202.xlsx) |
| **FMEA (C2)** | [Design Failure Mode and Effect Analysis.xlsx](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C2%3B%20FAILURE%20MODE%20EFFECT%20ANALYSIS%20%28FMEA%29/Design%20Failure%20Mode%20and%20Effect%20Analysis.xlsx) |
| **CAD (B1)** | [Final driveline package assembly](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B1%3B%20COMPUTER%20AIDED%20DESIGN%20%28CAD%29%20PROJECT/FINAL%20DRIVELINE%20PACKAGE%20ASSEMBLY.SLDASM) · [All CAD files](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B1%3B%20COMPUTER%20AIDED%20DESIGN%20%28CAD%29%20PROJECT/) |
| **MATLAB/Simscape (B2)** | [Cat06 Simscape README](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B2%3B%20MATLAP%20SCRIPTS%20%26%20PERFORMANCE/Cat06_Simscape/README.md) · [Cat06 folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B2%3B%20MATLAP%20SCRIPTS%20%26%20PERFORMANCE/Cat06_Simscape/) · [All calculation files](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20B%3B%20Design%20Calculations%20%26%20Geometry/APPENDIX%20B2%3B%20MATLAP%20SCRIPTS%20%26%20PERFORMANCE/) |
| **FEA (C1)** | [Differential case](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C1%3B%20FINITE%20ELEMENT%20ANALYSIS%20%28FEA%29%20PROJECTS/Differential%20Case%20FEA.mechpz) · [Mount bracket (LHS)](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C1%3B%20FINITE%20ELEMENT%20ANALYSIS%20%28FEA%29%20PROJECTS/Mount%20Bracket%20%28LHS%29%20FEA.mechpz) · [RHS shaft](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C1%3B%20FINITE%20ELEMENT%20ANALYSIS%20%28FEA%29%20PROJECTS/RHS%20Shaft%20FEA.mechpz) · [Folder](DATA%20PACK%20DRIVELINE%20PACKAGE/Appendix%20C%3B%20Analysis%20%26%20Verification/APPENDIX%20C1%3B%20FINITE%20ELEMENT%20ANALYSIS%20%28FEA%29%20PROJECTS/) |

---

## Working with the files

- **Read first:** the [final report](The%20Design%20of%20a%20Rear%20Driveline%20Package%20and%20Differential%20for%20Falcon%20Racing%20Formula%20Student%20Car%20FINAL.pdf) is the authoritative narrative. The appendices in the Data Pack contain the supporting evidence referenced by the report.
- **CAD:** open `FINAL DRIVELINE PACKAGE ASSEMBLY.SLDASM` in SolidWorks. The folder contains the part and subassembly files used by the assembly; keep them together.
- **FEA:** open the `.mechpz` archives in ANSYS Mechanical. The three included archives cover the differential case, the LHS mount bracket and the RHS half-shaft.
- **Traction model:** open the `Cat06_Simscape` folder as the MATLAB Current Folder. The model README lists the inputs, equations, assumptions and run commands (`test_cat06_static`, `run_cat06`). It requires MATLAB, Simulink and Simscape.
- **Manufacturing:** the D1 drawings are the controlled geometry for the package; D2 contains the bill of quantities and cost estimate.
- **Verification:** C2 contains the design FMEA. The report's Chapter 6 defines the staged commissioning plan, which has not yet been executed.

### Large-file note

GitHub enforces a **100 MB limit per file**. The original Data Pack contains a 1.31 GB file:

```text
DATA PACK DRIVELINE PACKAGE/Appendix C; Analysis & Verification/
APPENDIX C1; FINITE ELEMENT ANALYSIS (FEA) PROJECTS/
Inboard Tripod Cup (RHS) FEA.mechpz
```

That file is not stored in this repository. The remaining FEA archives, the report and all other Data Pack files are included. The original archive is retained separately from the repository; the local copy also lacks a valid ZIP end-of-central-directory record and could not be opened as a complete archive, so it should be re-exported from ANSYS before being added to any data repository. A re-exported file would need Git LFS or an external data repository because of GitHub's 100 MB per-file limit.

---

## Methods and tools

| Area | Tools / methods |
|---|---|
| Concept selection | Literature and technology benchmarking; weighted Pugh matrix against nine KPIs |
| Detailed design | Engineering sizing calculations; SolidWorks CAD |
| Structural analysis | ANSYS Mechanical static structural FEA; mesh convergence studies; analytical cross-checks |
| Performance modelling | MATLAB / Simulink / Simscape traction model; torque demand, available torque and tyre-grip comparison |
| Reliability and manufacture | Design FMEA; DFMA review; manufacturing drawings; bill of quantities and cost estimate; staged commissioning plan |

---

## Academic context and use

This work was submitted as a final-year report in partial fulfilment of the requirements for the **Bachelor of Engineering Technology: Mechanical Engineering** at the **Tshwane University of Technology**, October 2026.

- The report, CAD models, drawings, calculations and analysis files are academic project work. No open-source licence is granted; please contact the author before reusing them.
- Third-party documents in Appendix E (including the FSAE rules and supplier catalogues) remain the property of their respective owners and are included for academic reference only.
- The `Cat06_Simscape` model README records that its MATLAB and Simscape files were not executed in the delivery environment; the analytical values were independently checked. Treat the model as part of the documented design basis, not as a validated production tool.

**Citation:** see [`CITATION.cff`](CITATION.cff) or use the repository URL: <https://github.com/NeoNdCraft/falcon-racing-rear-driveline>.
