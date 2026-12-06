# 4EY7 结构准备笔记

## 数据来源

从 RCSB PDB 的 4EY7 条目下载 Legacy PDB Format 格式的晶体结构。项目选择 A 链的乙酰胆碱酯酶作为受体，并使用 A 链 E20（多奈哌齐）作为重对接配体。

## PyMOL 拆分

在 PyMOL 中打开下载的结构（以下假设对象名为 `4EY7`），依次执行：

```text
create receptor, 4EY7 and chain A and polymer.protein
create ligand, 4EY7 and chain A and resn E20
count_atoms receptor
count_atoms ligand
save receptor.pdb, receptor
save ligand.pdb, ligand
```

受体选择仅包含 A 链蛋白质，因而排除了水、E20、NAG、EDO、NO3 以及其他非蛋白质组分；配体选择仅包含 A 链 E20。两次原子计数均应大于零。保存路径取决于 PyMOL 当前工作目录，可用 `pwd` 查看。

## Open Babel 转换

使用 Open Babel 3.1.1 图形界面分别将两个 PDB 文件转换为 PDBQT：输入格式选择 PDB，输出格式选择 PDBQT，勾选添加氢原子；受体选择刚性分子输出，配体保留柔性构象设置。转换结果为 `receptor.pdbqt` 和 `ligand.pdbqt`，保存在项目的 `docking/` 目录。转换后应检查原子类型、电荷、质子化状态和配体键级；这些准备选择可能影响对接结果。

## 搜索空间

在 PyMOL 中用原始配体坐标的平均值确定中心，计算结果为 (-14.108465, -43.832714, 27.669928) Å。Vina 配置采用四舍五入后的 (-14.108, -43.833, 27.670) Å，三个方向均为 24 Å。完整配置见 `docking/config.txt`。
