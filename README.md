# k-visual-sankey

K1371 · 流向图 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

桑基流向图流量守恒与带状厚度计算器，校验节点入流与出流非负及流量平衡并按比例计算连线像素厚度。

## 架构与安装

根门面 [`visual_sankey.k`](visual_sankey.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import visual_sankey;`：

```sh
k add kense-labs/k-visual-sankey --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](visual_sankey.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：节点总流量、分流值、画布高度与最大流量共 48 组流向厚度验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
