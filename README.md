# k-json-path

K0228 · 路径查询 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从 $ 开始按点字段、双引号括号字段、非负数组下标与通配符查询，按文档顺序追加原始节点范围。无匹配返回空集。解析深度 0–128，文档错误返回路径，查询语法错误返回步骤起点。不支持过滤器、切片或递归下降。

## 使用与验证

在消费项目运行 `k add kense-labs/k-json-path` 和 `k lock`，然后在源码中使用 `import json_path;`。

[实现](json_path.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

数组长度 0–5、下标 0–6 和四个深度限制，核对匹配数量、精确范围、缺项与失败路径。端到端补测 Unicode 键、通配顺序、错误后重放和空值。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
