reinitialize

load docking/ligand.pdb, ligand
load docking/output.pdbqt, output
create best_pose, output, 1, 1

disable output
hide everything
bg_color white

show sticks, ligand or best_pose

set_color crystal_color, [0.18, 0.38, 0.65]
set_color docked_color, [0.91, 0.42, 0.22]
color crystal_color, ligand
color docked_color, best_pose
set stick_radius, 0.18

set_view (\
     0.718370438,    0.331474453,    0.611603856,\
    -0.160408393,   -0.776556194,    0.609283209,\
     0.676908970,   -0.535796762,   -0.504684150,\
     0.000000000,    0.000000000,  -38.803916931,\
   -14.100176811,  -43.815067291,   27.606319427,\
    30.593303680,   47.014530182,  -20.000000000 )

png figures/figure2_test.png, width=2400, height=1800, dpi=300, ray=1
