# Lean 验证记录

在 Windows 上使用官方 **Lean 4.26.0** 发布工具链，提交 `d8204c9fd894f91bbb2cdfec5912ec8196fd8562`。将源码和工具链配置复制到无构建缓存的新目录，重新执行 `lake build +TwoStep` 与 `lean TwoStep.lean`，两条命令的退出状态均为 **0**。

```text
Build completed successfully (2 jobs).
'SingularRecurrence.exact_two_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'SingularRecurrence.terminal_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
```

检查覆盖论文第 3 节的 $q=1$ 两步恒等式及 $y_L=\lambda_La_L$ 下的终端比值。两条声明均只依赖 Lean 标准公理。可按 [复跑步骤](README.md) 重新检查 [TwoStep.lean](TwoStep.lean)，再与 [文字推导](proof.md) 对照。
