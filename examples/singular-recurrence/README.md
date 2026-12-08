# 从方法寻找问题：奇异非线性递推

这个案例来自 Chengcheng Yao 的单作者论文 *Boundary selection and sharp asymptotics for a singular nonlinear recurrence*, **AIMS Mathematics** 11(12), 40976–41000。作者先给想法和思路，请 Codex 寻找适用的问题，再根据反馈引导分析。下面的提示词和决策点根据作者说明、已发表论文和原题重构，供读者逐轮复跑。[发表版 · DOI 10.3934/math.20261575](https://doi.org/10.3934/math.20261575)

## 第一轮 · 给 Codex 方法，让它找题

从仓库根目录打开 Codex，先粘贴下面的提示词。想练习开放选题时，可以先完成这一轮，再查看下方参考结果。想复跑已知题目时，直接使用第二轮给出的原题。

> 我想研究一类非线性递推：单步可能在大小两种尺度间振荡，把相邻两步合成一个映射后，也许能研究随着截断长度增长的端点极限。我希望先找到有明确来源的具体问题。请查近期论文、GitHub 上公开的数学成果及问题库，也查 MathOverflow。搜索 `alternating nonlinear recurrence`、`reciprocal map`、`singular terminal data` 等词。对每个值得考虑的候选，写清原题、两步合成可能起作用的原因，以及最先应检查的步骤。我先选题，不要预设要证明的结论。

筛选时要看单步主导项是否有可合并的结构，以及两步后的变量能否保留原题关心的端点。Hall 和 Lustri 的离散 logistic 方程展示了倍周期附近如何使用倍步映射和匹配展开，可用来了解方法。本文对应的具体问题来自 Bowen 的 MathOverflow 提问，原题询问带倒数项递推的终点增长阶。原帖的讨论也提出把两次迭代放在一起考虑。该题的奇异初值让两步后的入口控制成为具体的证明障碍。[Hall–Lustri 论文](https://arxiv.org/abs/1601.03137) · [MathOverflow 原题与讨论](https://mathoverflow.net/questions/501497/asymptotic-behavior-of-a-nonlinear-recurrence-with-a-singular-perturbation)

## 第二轮 · 选定问题，要求先处理入口尺度

> 用 MathOverflow #501497。先核对递推方向、初值和端点，再检查把相邻两步合并后，靠近大初值的位置能不能直接做小参数展开。列出第一个需要控制的无量纲量。请先推一个可单独复核的两步恒等式，再判断后续需要哪些估计。

可以将原帖的常数比记作 $c>0$。原题递推为

$$
u_{k+1}=u_k^{-1}+\frac{c}{\sqrt{N-k}}u_k,\qquad
u_1=\frac{N^{1/4}}{2\sqrt c}.
$$

论文改用 $v_m=u_{N-m}$，因此 $v_0=u_N$、$v_{N-1}=u_1$。令 $L=N-1$，$a_m=c/\sqrt m$，这就对应论文里的 $q=1$、$\alpha=1/2$。人工决策点是**先查入口处的比值 $a_m/y_m$**，其中 $y_m=v_m^{-2}$。在论文的终端数据 $y_L=\lambda_L a_L$ 下，它等于 $1/\lambda_L$。即使 $a_L\to 0$，该比值仍处于常数量级。于是先求对整个正值域有效的精确两步映射，再在有控制的区域进行展开。

| 人的输入或判断 | Codex 本轮交付 | 如何验收 |
| --- | --- | --- |
| 希望用两步合成研究振荡递推 | 候选问题和原始出处 | 原题结构能对上，人选定 MathOverflow 题 |
| 指出大初值可能使小参数展开失去控制 | 倒序索引、终端比值以及精确块映射 | 核对 $u_1$、$u_N$ 的对应和终端比值 |
| 要求先检查有限两步的代数结构 | 文字推导、同一陈述的 Lean 文件和运行记录 | 检查声明、适用范围和运行输出 |

## 第三轮 · 复现 Lean 验收

> 把第 3 节的精确块映射固定在原题的 $q=1$。保留两步的系数顺序，先用不同的符号 $a,b$，并说明论文的正值假设如何保证所需的非零条件。交付文字推导前，实际运行 Lean 并核查 `#print axioms`。

安装 Elan 后，在仓库根目录运行以下命令。案例固定 Lean 4.26.0，只依赖 Lean 自带的库，首次运行需要下载工具链。[Lean 安装指南](https://lean-lang.org/install/)

```sh
cd examples/singular-recurrence
lake build +TwoStep
lean TwoStep.lean
```

`lake build` 构建指定模块。`lean TwoStep.lean` 直接检查源码并打印本案例两项结论的公理依赖。读者可以把输出与 [验证记录](verification.md) 对照。文字推导和论文符号对应在 [两步恒等式](proof.md)，形式化声明在 [TwoStep.lean](TwoStep.lean)。

## 从验证结果回到论文

案例覆盖论文第 3 节精确两步映射的 $q=1$ 特例及终端比值。原论文利用精确映射得到统一的入口控制，再在不可和、可和两种情形用各自的匹配论证分析边界轨道及端点误差。Lean 核查是在发表后为本案例新增的，验证范围止于上述两个代数步骤。完整渐近结论见正式发表版。[AIMS Mathematics 发表版](https://doi.org/10.3934/math.20261575)
