# k-office-pptx

K1383 · 演示文稿交换 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OOXML PPTX 演示文稿幻灯片清单解析器，统计有效幻灯片与图形占位符并在含不支持嵌入式动画时显式报错。

## 架构与安装

根门面 [`office_pptx.k`](office_pptx.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_pptx;`：

```sh
k add kense-labs/k-office-pptx --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_pptx.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：幻灯片 XML 样本与页面尺寸共 24 组 PPTX 读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
