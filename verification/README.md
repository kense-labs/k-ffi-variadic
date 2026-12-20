# 有限域契约验证

- 实现提交 `0ad519136fa5b22753c94e9ad5c944b884ab4f7d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为C 变参调用适配器，按 C 默认参数提升规则（i8/i16->i32, f32->f64）校验固定参数数、总参数上限与类型提升槽位。
- [独立判据及枚举](model.k) 生成 28 个观察值，期望为真的有 12 个，为假的有 16 个。
- 输入边界为固定参数数、可变参数类型码 0..5 与上限校验共 48 组变参打包校验。
- 契约文件 SHA-256 为 `ea4154ef2d9b6a487a9d04ac440a7f413f6bf47ec66833bb2f4d71ee7da3fd09`。

## 结果

```text
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
states: 57 generated, 29 distinct, 0 left on queue, depth 2
actions (times enabled): Done=28 Evaluate=28
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if fixed_count < 1 || arg_types.len < fixed_count || arg_types.len > 8 {` 改为 `    if fixed_count < 0 || arg_types.len < fixed_count || arg_types.len > 8 {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
