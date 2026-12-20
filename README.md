# k-locale-screenreader

K1316 · 读屏事件桥 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读屏器 ARIA Live 播报队列桥，按 polite/assertive 优先级决定是否打断当前朗读并过滤静音/空消息。

## 架构与安装

根门面 [`locale_screenreader.k`](locale_screenreader.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import locale_screenreader;`：

```sh
k add kense-labs/k-locale-screenreader --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](locale_screenreader.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：礼貌/强打断优先级、正在朗读态与消息长度共 48 组读屏播报验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
