# k-collections-roaring

K0097 · 压缩位图 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

稀疏数组与稠密位图自适应压缩容器(域 0..63)，在 <=8 元素用有序数组、>8 自动升级位图，支持跨容器精确交集。

## 架构与安装

根门面 [`collections_roaring.k`](collections_roaring.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_roaring;`：

```sh
k add kense-labs/k-collections-roaring --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_roaring.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举数组-数组、数组-位图与位图-位图交集及越界位插入，与 64 位掩码参考模型逐位比对。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
