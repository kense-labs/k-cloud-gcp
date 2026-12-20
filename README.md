# k-cloud-gcp

K0988 · 服务账户适配 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

GCP 服务账户 OAuth2 令牌签发与缓存刷新决策器，校验服务账户邮箱域名、作用域非空与生命周期（<=3600s），在过期窗内自动触发刷新。

## 架构与安装

根门面 [`cloud_gcp.k`](cloud_gcp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cloud_gcp;`：

```sh
k add kense-labs/k-cloud-gcp --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cloud_gcp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：服务账户格式、作用域、当前时间与令牌过期时间共 32 组令牌签发决策。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
