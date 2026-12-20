# 有限域契约验证

- 实现提交 `b8a5ac2311aed8563527a74ef32d4c00316feb7a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为多级菜单命令触发与关闭策略器，过滤分隔符与禁用菜单项，触发有效叶子项后自动折叠菜单层级。
- [独立判据及枚举](model.k) 生成 48 个观察值，期望为真的有 2 个，为假的有 46 个。
- 输入边界为菜单打开状态、项目类型（普通/分隔符/子菜单）、禁用标志组合共 48 组菜单调用验证。
- 契约文件 SHA-256 为 `e15a8695e0d867b9d5eb585585253c2b34bd6c7caef461bc2a318d8aa6be48b2`。

## 结果

```text
states: 95 generated, 48 distinct, 0 left on queue, depth 2
actions (times enabled): Done=47 Evaluate=47
VERDICT: PASS
states: 97 generated, 49 distinct, 0 left on queue, depth 2
actions (times enabled): Done=48 Evaluate=48
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if item_disabled || is_separator {` 改为 `    if is_separator {` 后，第 36 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
