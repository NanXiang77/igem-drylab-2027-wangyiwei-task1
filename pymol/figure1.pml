reinitialize

load docking/receptor.pdb, receptor
load docking/ligand.pdb, ligand

hide everything
bg_color white

show cartoon, receptor
set_color protein_blue, [0.45, 0.60, 0.70]
color protein_blue, receptor
set cartoon_transparency, 0.25

show sticks, ligand
set_color ligand_orange, [0.91, 0.42, 0.22]
color ligand_orange, ligand
set stick_radius, 0.22

orient receptor
zoom receptor, 0
set_view (\
     0.233874589,   -0.645857513,   -0.726753592,\
     0.432431638,    0.738579392,   -0.517207265,\
     0.870807409,   -0.193309605,    0.452024132,\
     0.000000000,    0.000000000, -220.991958618,\
    -2.949596405,  -40.106594086,   30.729156494,\
   174.231750488,  267.752166748,  -20.000000000 )
png figures/figure1_test.png, width=2400, height=1800, dpi=300, ray=1


