# 前沿检索与跨领域方法迁移

*Frontier Literature Scan · Cross-Domain Method Transfer*

遇到未知、难解或迟迟推不动的问题，先更新已知进展，再围绕具体的数学障碍寻找可能迁移的方法。研究者给出问题、看重的性质和感兴趣的路线，Codex 扩展搜索范围、核对来源并提出可检验的下一步。研究者决定哪条路线值得投入。

## 先确认问题和方法的最新进展

1. **固定检索对象。** 写下当前命题、已有特例和最难的一步。围绕命题、对象及常见等价表述检索，查找近期是否出现更强结论、反例、修订或新证明。
2. **优先查看近期一手材料。** 并行查学术预印本、期刊和作者页面，以及研究机构的公开论文、证明、Lean 源码与可复现的代码。沿新版论文、参考文献和引用它的工作回到所需的经典定理及原始出处。没有找到相关新结果时，记录检索截至日期、领域和检索式。
3. **核对可用证据。** 记下首发日期、所读版本和具体定理、引理或代码位置。公开发布、同行评议和机器验证分别记录。机构公告可以用来定位论文或源码。若只拿到公告或摘要，就标明目前能核实的范围。

### 优先查 GitHub 论文与证明仓库

| 入口 | 查找的公开材料 |
| --- | --- |
| OpenAI | `preprints/` 有论文 PDF 与源文件，`lean/` 有部分论文的形式化材料。先从分类索引筛选。[openai/math](https://github.com/openai/math) · [论文索引](https://github.com/openai/math/blob/main/CONTENTS.md) · [Yamabe 不变量预印本](https://github.com/openai/math/blob/main/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/paper.pdf) |
| Anthropic（Claude） | `formal-math` 有按成果组织的 Lean 工程，部分目录也直接附论文 PDF。费马大定理有单独的形式化仓库。[anthropics/formal-math](https://github.com/anthropics/formal-math) · [不变子空间论文 PDF](https://github.com/anthropics/formal-math/blob/main/isp-hilbert-spaces/paper.pdf) · [费马大定理 Lean](https://github.com/anthropics/fermats-last-theorem) |
| Google DeepMind（Gemini） | `superhuman` 有 Aletheia 论文、研究级数学问题的提示词和模型输出，也有 Cohen–Lenstra 方向的数学论文。[google-deepmind/superhuman](https://github.com/google-deepmind/superhuman) · [Aletheia 论文](https://github.com/google-deepmind/superhuman/blob/main/aletheia/Aletheia.pdf) · [二次域类群的平均 5-挠论文](https://github.com/google-deepmind/superhuman/blob/main/cohen_lenstra/average_5_torsion.pdf) |

在 GitHub 上先读仓库索引和论文原件，再核对对应证明目录、更新记录及具体提交。若仓库链接到外部论文，就继续读取作者版本或 arXiv 版本。研究日志保存论文版本和对应仓库提交，以便复查后续修订。

## 把方法落实到一个可检验的引理

1. **按数学结构搜索。** 把“证明不了这个命题”具体化为“找不到保界的表示”“比不出相邻两阶的增量”或“缺少能达到极值的构造”。再用这些结构检索其他领域的相似障碍。
2. **提取证明机制。** 写出原文哪一步起作用、依赖哪些性质、换到本题后相应的对象和结论是什么。构造问题尤其要检查映射是否保留目标量，界的比较尤其要检查常数和参数范围。
3. **先验证最小的一步。** 选一条桥接引理、一个最小例子或一个边界反例来决定是否值得继续。若某项关键条件缺失，明确记录卡在哪里。若路线接得上，记录原材料已经提供的工具、本题额外需要证明的步骤，以及研究者选择继续的理由。

| 原文中的关键步骤 | 本题的对应对象与目标 | 迁移所需的条件 | 本轮先查什么 |
| --- | --- | --- | --- |
| 用分次代数的维数描述原问题中的计数 | 尝试把当前计数表示成某个分次部分的维数 | 对应关系在现有定义、次数和参数范围下成立 | 先证明所需范围的计数恒等式，再考虑调用增长定理 |

## 公开案例里可以读什么

- **平面单位距离问题。** OpenAI 公开的构造把问题连接到代数数论。配套讲解说明了如何在合适的数域里制造大量模为一的差向量，以及类域塔为什么提供所需的数域。阅读时可以把平面计数、代数表示、保留距离的条件和存在性工具逐一对应。[OpenAI 发布说明](https://openai.com/index/model-disproves-discrete-geometry-conjecture/) · [数学家撰写的配套讲解](https://cdn.openai.com/pdf/74c24085-19b0-4534-9c90-465b8e29ad73/unit-distance-remarks.pdf)
- **球堆积与模自举。** Anthropic 的 2026 年 11 月报告描述了一个跨项目的迁移过程。Claude 在模自举文献中识别出数值模式，借助球堆积项目所用的数学联系发展方法。最终证明的一部分沿用了 OpenAI 球堆积证明的策略。这里可追查的是两道问题在哪个步骤共享数学结构，以及哪些步骤需要单独完成。[Anthropic 的黑洞物理研究报告](https://www.anthropic.com/research/claude-black-hole-physics)
- **用 Gemini 寻找构造和反例。** Google DeepMind 的 AlphaEvolve 公开案例适合学习如何把构造问题写成候选生成、约束检验和目标评分。个人研究可以先挑一项可检查的约束或一个小参数范围来试。得到候选构造后，再按本题的证明要求处理一般情形。[AlphaEvolve 方法](https://deepmind.google/blog/alphaevolve-a-gemini-powered-coding-agent-for-designing-advanced-algorithms/) · [AlphaEvolve 公开数学应用](https://deepmind.google/blog/alphaevolve-impact/)

把有希望的路线、暂时不适用的条件以及你的判断写入[研究记录](../templates/research-log.md)。跨领域得到的桥接引理和主定理，交付时适用同一套 [Lean 验收规则](lean-verification.md)。
