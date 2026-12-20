# 有限域契约验证

- 实现提交 `7ced02d724bcfa21b7e23ac82b3a40740fcf2e2a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为AF_VSOCK 宿主机至虚机通信通道拨号校验器，强制访客 CID >= 3（拒绝保留 CID 0/1/2）、有效端口与通道并发配额。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 4 个，为假的有 26 个。
- 输入边界为CID（0..5）、端口与活跃连接数共 36 组 vsock 拨号校验。
- 契约文件 SHA-256 为 `c8a26b95c56caa82e12c45c42caa7fb48aeeef21cfd786aa51057351ea5cf04e`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if cid < 3 {` 改为 `    if cid < 1 {` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
