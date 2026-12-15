# DSH Plugins

[DSH（DeepSeek Harness）](https://github.com/deepseek-ai/deepseek-harness) 的自用插件合集：
把当前 Desktop profile 中**已启用**的七个第三方插件整理成可独立安装、可复用、可修改的
MIT 开源仓库，并提供一个换电脑时的一条命令安装入口。

测试环境：DSH `0.3.0-rc.2` · Windows · Node `24.12.0` · Python `3.11.3` ·
OCP `8.0.1.1` · NumPy `2.4.4` · SciPy `1.17.1`。

> 这里只收录当时实际启用的第三方插件。仅安装但处于停用状态的预设、实验包和主题资源不在本次开源范围内，也没有发布到这些仓库。

## 插件

| 仓库 | 工具 | 能做什么 | 额外环境 |
| --- | --- | --- | --- |
| [dsh-ops-surface](https://github.com/PAGITYNEMO/dsh-ops-surface) | `ops_read` / `ops_write` / `ops_edit` / `ops_glob` / `ops_grep` | 替换 DSH 官方文件工具的精简文件工具面；约束按需在错误中出现 | 无 |
| [dsh-pdf-reader](https://github.com/PAGITYNEMO/dsh-pdf-reader) | `pdf_read` | 逐页读取 PDF 文本、目录和元数据，页码范围、输出上限、扫描件中英文 OCR | Node 依赖由包管理器自动安装 |
| [dsh-brep](https://github.com/PAGITYNEMO/dsh-brep) | `brep` | OpenCASCADE 精确 B-rep：拓扑与几何检查、质量属性、布尔、圆角、倒角、截面、变换、清理、距离、导出 | Python + OCP |
| [dsh-rigid](https://github.com/PAGITYNEMO/dsh-rigid) | `rigid` | 3D 杆系/点云等式约束的一阶 Jacobian 秩、DOF、无穷小模态、数值求解与候选冲突核 | Python + NumPy + SciPy |
| [dsh-topopt](https://github.com/PAGITYNEMO/dsh-topopt) | `topopt` | 2D SIMP 拓扑优化：从支撑、载荷、体积分数求材料布局，输出密度图、NPZ、STL、manifest 与独立复核 | Python + NumPy + SciPy（matplotlib 可选） |
| [dsh-fit](https://github.com/PAGITYNEMO/dsh-fit) | `fit` | 精确 B-rep 装配量测：平面/圆柱特征、最小间隙、干涉体积、点 IN/OUT/ON 分类 | Python + OCP |
| [dsh-mech](https://github.com/PAGITYNEMO/dsh-mech) | `mech` | SE(3) 刚体-关节机构：screw/wrench Jacobian 秩、DOF、模态、四元数装配求解、数值冲突核 | Python + NumPy + SciPy |

每个仓库都有独立的 README、`LICENSE`（MIT）、`requirements.txt`（若需要 Python 包）和
版本号；`dsh-brep`、`dsh-rigid`、`dsh-topopt`、`dsh-fit`、`dsh-mech` 互不依赖，可单独安装。
PDF 阅读器内含第三方组件，归属与许可证见它自己的 `THIRD-PARTY-NOTICES.md`；
surface 上游 `dsh-ops` 的 MIT 归属见 `THIRD-PARTY-NOTICES.md`。

## 换电脑：一条命令安装（Windows PowerShell）

前提：新电脑已安装并至少打开过一次 DSH Desktop；有 `dsh` 命令（DSH Desktop 自带命令运行时）；
建议安装 64 位 Python 3.11 并加入 PATH，且 `python` 命令指向它。

```powershell
git clone https://github.com/PAGITYNEMO/dsh-plugins.git
cd dsh-plugins
.\install.ps1
```

脚本做两件事：

1. `python -m pip install -r requirements.txt`，安装并锁定
   `cadquery-ocp-novtk==8.0.1.1.0`、`numpy==2.4.4`、`scipy==1.17.1`、`matplotlib==3.11.2`；
2. `dsh plugin --profile desktop add --ignore-scripts ...`，从 GitHub 安装七个插件并启用它们。
   `--ignore-scripts` 只跳过依赖的生命周期脚本；这里被 pnpm 拦下的唯一脚本是
   `tesseract.js` 可选的 opencollective 捐赠提示，OCR 功能不依赖它。

装完重启 DSH Desktop。打开**插件**页应能看到七个自定义插件均已启用；新会话的
模型工具应包含上表的七个工具名。若你的 profile 不叫 `desktop`，传 `-Profile <名字>`；
若 Python 不在默认位置，传 `-Python "C:\路径\python.exe"`；已经自己装好 Python 依赖时可加
`-SkipPythonDependencies`。如果某个插件使用的 Python 不是上述解释器，在启动 DSH 前设置
对应仓库 README 列出的 `DSH_*_PYTHON` 环境变量。

> Python 版本与 OCP wheel 的平台有关。上述锁定版本在 Windows x64 + Python 3.11.3 上验证；
> 其他平台/版本请先确认 `cadquery-ocp-novtk==8.0.1.1.0` 有对应 wheel，再按各仓库 README 手动安装。

## 不用脚本：在 DSH 界面安装

1. 先安装 Python 依赖（可跳过没有 Python 工具的插件）：

   ```powershell
   git clone https://github.com/PAGITYNEMO/dsh-plugins.git
   cd dsh-plugins
   python -m pip install -r requirements.txt
   ```

2. 在 DSH 侧栏打开 **插件 → 添加插件**，逐个输入下表的 GitHub 地址；安装完成后点**立即启用**。
   如果安装 PDF 阅读器时 DSH 提示 pnpm 拦截了 `tesseract.js@7.0.0` 的构建脚本，可选择
   **允许这些脚本并重试**（它只是 opencollective 捐赠提示）；也可以改用下方带
   `--ignore-scripts` 的命令行方式。

   | 插件 | 填入“添加插件”的地址 |
   | --- | --- |
   | 文件工具面 | `https://github.com/PAGITYNEMO/dsh-ops-surface` |
   | PDF 阅读器 | `https://github.com/PAGITYNEMO/dsh-pdf-reader` |
   | B-rep 内核 | `https://github.com/PAGITYNEMO/dsh-brep` |
   | 约束秩核 | `https://github.com/PAGITYNEMO/dsh-rigid` |
   | 拓扑优化 | `https://github.com/PAGITYNEMO/dsh-topopt` |
   | 装配量测 | `https://github.com/PAGITYNEMO/dsh-fit` |
   | 机构核 | `https://github.com/PAGITYNEMO/dsh-mech` |

3. 重启 DSH Desktop。`dsh-ops-surface` 会替换默认文件工具并隐藏官方读写/搜索工具，
   这是该插件的设计；如不需要，停用它即可。

## 不用脚本：命令行安装

```powershell
python -m pip install -r requirements.txt
dsh plugin --profile desktop add --ignore-scripts `
  github:PAGITYNEMO/dsh-ops-surface `
  github:PAGITYNEMO/dsh-pdf-reader `
  github:PAGITYNEMO/dsh-brep `
  github:PAGITYNEMO/dsh-rigid `
  github:PAGITYNEMO/dsh-topopt `
  github:PAGITYNEMO/dsh-fit `
  github:PAGITYNEMO/dsh-mech
```

通过 GitHub 安装 PDF 阅读器时，DSH 的 pnpm 会自动安装它唯一的 Node 运行依赖
`tesseract.js@7.0.0`。若改为克隆后从本地目录安装，请先在该仓库里执行
`npm install --omit=dev --ignore-scripts`。

## 许可

本合集和各插件自己的代码使用 MIT License，版权归 PAGITYNEMO；第三方组件保留各自
许可证。许可证全文与第三方归属见每个仓库的 `LICENSE`、`THIRD-PARTY-NOTICES.md`
及其随附的许可证文件。
