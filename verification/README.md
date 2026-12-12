# 有限域契约验证

- 实现提交 `3472759a90b2537f4ad79be7abb1612a306c68e5`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为从 $ 开始按点字段、双引号括号字段、非负数组下标与通配符查询，按文档顺序追加原始节点范围。无匹配返回空集。解析深度 0–128，文档错误返回路径，查询语法错误返回步骤起点。不支持过滤器、切片或递归下降。
- [独立判据及枚举](model.k) 生成 168 个观察值，期望为真的有 84 个，为假的有 84 个。
- 输入边界为数组长度 0–5、下标 0–6 和四个深度限制，核对匹配数量、精确范围、缺项与失败路径。端到端补测 Unicode 键、通配顺序、错误后重放和空值。
- 契约文件 SHA-256 为 `c419f8cf8f3b3fddbd79dcecd3af42c778b5f8b0e48575e518f224257a2879a4`。

## 结果

```text
states: 335 generated, 168 distinct, 0 left on queue, depth 2
actions (times enabled): Done=167 Evaluate=167
VERDICT: PASS
states: 337 generated, 169 distinct, 0 left on queue, depth 2
actions (times enabled): Done=168 Evaluate=168
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `index != (parent.kind == 91)` 改为 `index == (parent.kind == 91)` 后，第 30 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
