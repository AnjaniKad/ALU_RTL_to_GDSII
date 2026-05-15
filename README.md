# ALU — RTL to GDSII Physical Design
> Full custom VLSI flow: RTL → Synthesis → Floorplan → Placement → CTS → Routing → Signoff → GDS

---

## 🛠️ Tools Used
| Stage | Tool |
|---|---|
| Simulation | VCS + Verdi (Synopsys) |
| Synthesis | Design Compiler (DC) |
| Physical Design | IC Compiler 2 (ICC2) |
| Timing Signoff | PrimeTime (PT) |
| Formal Verification | Formality |
| Parasitic Extraction | StarRC |
| Technology Node | SAED 32nm (1P9M) |

---

## 📂 Directory Structure
---

## 🔄 Design Flow

### 1. RTL Simulation
```bash
vcs -full64 -sverilog RTL/alu.v Testbench/tb_alu.v -o simv
./simv
verdi -ssf novas.fsdb
```

### 2. Synthesis (Design Compiler)
```bash
dc_shell -f Synthesis/dc_script.tcl | tee dc.log
```

### 3. Physical Design (ICC2)
```bash
icc2_shell -f Floorplan_PowerPlan/data_preparation.tcl
icc2_shell -f Floorplan_PowerPlan/floorplan.tcl
icc2_shell -f Floorplan_PowerPlan/powerplan.tcl
icc2_shell -f Routing/placement.tcl
icc2_shell -f CTS/cts.tcl
icc2_shell -f Routing/route.tcl
```

### 4. Timing Signoff (PrimeTime)
```bash
pt_shell -f Signoff/pt_cbest.tcl
pt_shell -f Signoff/pt_cworst.tcl
```

### 5. GDS Export
Final GDS available in `GDS/alu_final.gds`

---

## 📸 Design Screenshots

| Step | Preview |
|---|---|
| Floorplan | ![Floorplan](Screenshots/04_floorplan.png) |
| Placement | ![Placement](Screenshots/06_placement.png) |
| Routing | ![Routing](Screenshots/08_routing.png) |
| 2D Layout | ![2D Layout](Screenshots/10_layout_2d.png) |
| 3D View | ![3D View](Screenshots/11_layout_3d.png) |

---

## 📊 Key Results
- **Technology:** SAED 32nm
- **Tool Flow:** Synopsys (DC → ICC2 → PT → Formality → StarRC)

---

## 👤 Author
**[Your Name]**  
B.Tech VLSI / ECE — VIT  
[Your LinkedIn URL]
