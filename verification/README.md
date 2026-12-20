# 有限域契约验证

- 实现提交 `34a92725a3fc5a3086399ab7bbf0c73f91fa192c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为GCP 服务账户 OAuth2 令牌签发与缓存刷新决策器，校验服务账户邮箱域名、作用域非空与生命周期（<=3600s），在过期窗内自动触发刷新。
- [独立判据及枚举](model.k) 生成 18 个观察值，期望为真的有 3 个，为假的有 15 个。
- 输入边界为服务账户格式、作用域、当前时间与令牌过期时间共 32 组令牌签发决策。
- 契约文件 SHA-256 为 `0c4b3dbbe4745afa4865c712104051f8b2aa3154ff78378d63f8defb25d13e92`。

## 结果

```text
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
states: 37 generated, 19 distinct, 0 left on queue, depth 2
actions (times enabled): Done=18 Evaluate=18
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let needs_refresh = now_ts + skew >= cached_exp;` 改为 `    let needs_refresh = now_ts > cached_exp;` 后，第 12 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
