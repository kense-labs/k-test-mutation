# k-test-mutation

K0860 · 变异测试调度 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

变异测试调度与门禁判定器，统计击杀、存活与超时变异体，严格不将超时视为击杀，并按最低击杀率门禁给出通过结论。

## 架构与安装

根门面 [`test_mutation.k`](test_mutation.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import test_mutation;`：

```sh
k add kense-labs/k-test-mutation --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](test_mutation.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：击杀数、存活数、超时数与千分比门禁共 48 组变异门禁校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
