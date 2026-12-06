reinitialize

load docking/receptor.pdb, receptor
load docking/ligand.pdb, ligand

hide everything
bg_color white

show cartoon, receptor
set_color protein_blue, [0.45, 0.60, 0.70]
color protein_blue, receptor
set cartoon_transparency, 0.7

show sticks, ligand
set_color ligand_orange, [0.91, 0.42, 0.22]
color ligand_orange, ligand
set stick_radius, 0.18

select pocket, byres (receptor within 4 of ligand)
show sticks, pocket
set_color pocket_gray, [0.42, 0.48, 0.53]
color pocket_gray, pocket

label pocket and name CA, "%s %s" % (resn, resi)
set label_color, black
set label_size, 18

distance contacts, ligand, pocket, 3.5, mode=2
set dash_color, gray40
hide labels, contacts

orient ligand
zoom ligand, 7
set_view (\
     0.527778685,   -0.090886347,   -0.844504893,\
    -0.804202259,   -0.373409271,   -0.462401778,\
    -0.273320049,    0.923204362,   -0.270170778,\
     0.000000000,    0.000000000,  -78.215293884,\
   -14.108465195,  -43.832714081,   27.669927597,\
    61.665534973,   94.765052795,  -20.000000000 )
set label_color, black
set label_outline_color, white
set_color pocket_purple, [0.38, 0.24, 0.48]
color pocket_purple, pocket
png figures/figure3_test.png, width=2400, height=1800, dpi=300, ray=1

