# k-json-path

K0228 · 路径查询 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从 $ 开始按点字段、双引号括号字段、非负数组下标与通配符查询，按文档顺序追加原始节点范围。无匹配返回空集。解析深度 0–128，文档错误返回路径，查询语法错误返回步骤起点。不支持过滤器、切片或递归下降。

## 架构与安装

根门面 [`json_path.k`](json_path.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import json_path;`：

```sh
k add kense-labs/k-json-path --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](json_path.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：数组长度 0–5、下标 0–6 和四个深度限制，核对匹配数量、精确范围、缺项与失败路径。端到端补测 Unicode 键、通配顺序、错误后重放和空值。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
