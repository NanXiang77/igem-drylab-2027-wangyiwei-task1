# 4EY7 小分子重对接与可视化

本项目使用 AutoDock Vina 对人乙酰胆碱酯酶晶体结构 4EY7 中的 E20（多奈哌齐）进行重对接，并使用 PyMOL 展示蛋白质、配体及结合口袋。

## 使用的软件

- PyMOL 3.2.0：结构拆分、RMSD 计算及图片渲染。
- Open Babel 3.1.1：将受体和配体转换为 PDBQT 格式。
- AutoDock Vina 1.2.7：分子对接。
- 操作系统：Windows11。

## 文件说明

- `receptor.pdb`：从 4EY7 提取的 A 链蛋白质。
- `ligand.pdb`：从 4EY7 提取的 A 链 E20 晶体配体。
- `receptor.pdbqt`、`ligand.pdbqt`：用于对接的受体和配体。
- `config.txt`：Vina 搜索空间与运行参数。
- `output.pdbqt`：Vina 输出的候选构象。
- `figure1.pml`、`figure2.pml`、`figure3.pml`：生成三张图片的 PyMOL 脚本。
- `figures/`：三张渲染图片及图注；脚本会输出至此目录。
- `AI_USAGE.md`：AI 工具使用说明。
- `prep/README.md`：结构拆分和格式转换笔记。

项目根目录包含 README 和 AI 使用说明；结构与对接文件位于 `docking/`，脚本位于 `pymol/`，图片和图注位于 `figures/`。

## 复现步骤

1. 从 RCSB PDB 下载 4EY7 的 Legacy PDB 格式结构。在 PyMOL 中提取 A 链蛋白质作为受体，提取 A 链 E20 作为配体；水和 NAG、EDO、NO3 等非蛋白组分不包含在受体中。
2. 使用 Open Babel 将受体和配体分别转换为 PDBQT，添加氢原子；受体按刚性分子输出。转换后的文件分别为 `receptor.pdbqt` 和 `ligand.pdbqt`。
3. 使用原始配体的几何中心作为搜索盒中心：x = -14.108、y = -43.833、z = 27.670 Å；盒子三个方向的边长均为 24 Å。配置文件中 exhaustiveness 为 8，num_modes 为 9。
4. 在 `docking/` 目录运行（将 Vina 程序放在该目录或按实际路径调用）：

   ```text
   vina_1.2.7_win.exe --config config.txt --out output.pdbqt
   ```

   若可执行文件名称或位置不同，请相应调整。Vina 运行有随机性，重复运行的构象和评分可能有所差异。
5. 在 PyMOL 中加载 `ligand.pdb` 和 `output.pdbqt`，创建排名第一的构象，并计算重原子 RMSD：

   ```text
   create best_pose, output, 1, 1
   rms_cur best_pose and not hydro, ligand and not hydro, matchmaker=4
   ```

6. 在 PyMOL 中将工作目录切换到项目根目录，分别运行 `@pymol/figure1.pml`、`@pymol/figure2.pml` 和 `@pymol/figure3.pml`。脚本使用光线追踪输出 2400 × 1800 像素的图片；运行会覆盖同名输出文件。


## 问题回答

### 1. 重对接验证什么？

重对接检验的是：对于一个已有实验结构的蛋白质—配体体系，所使用的准备流程、搜索设置和对接方法能否将已知配体放回接近实验观察到的位置。通过比较预测构象和晶体构象，可以评估这一工作流程在该体系中的表现。它不能单独证明方法对其他配体或其他蛋白质也同样准确。

### 2. RMSD 和复现结果

Vina 排名第一的构象与晶体配体之间的重原子 RMSD 为 **0.959 Å**，PyMOL 报告比较了 28 对原子。该数值小于 2 Å，按题目给定的标准，复现成功。本次排名第一构象的 Vina 评分为 -12.2 kcal/mol。

### 3. 哪个步骤耗时最长，如何解决？

研究图片如何复现花费的时间最长。我是计算机专业学生，刚接触 PyMOL、Open Babel 和 AutoDock Vina，对这些化学研究软件及工作流程比较生疏。在整理 PyMOL 脚本时，我遇到了绝对路径导致他人无法直接运行、图片缩放和观察视角不一致、颜色需要调整，以及脚本缺少模型加载步骤等问题。我通过检查报错、将输入文件放在同一目录并使用相对路径、补充加载命令，以及使用 `get_view` 保存视角来逐步解决这些问题；同时用单独的测试图片文件名避免再次覆盖已有结果。



