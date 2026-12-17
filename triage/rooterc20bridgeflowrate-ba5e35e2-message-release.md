---
id: rooterc20bridgeflowrate-ba5e35e2-message-release
format: 2
title: Immutable zkEVM bridge pays withdrawals on forgeable Axelar operator keys
status: candidate
severity: MEDIUM
justification: Forged Axelar operator signatures release the bridge's funds; the fix needs Axelar's signers or a new bridge.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-16
block: 26642000
contract:
  address: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  name: "RootERC20BridgeFlowRate"
  project: immutable
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6#code
  proxy_of: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8"
value:
  usd: 8193346
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the bridge's messages to a post-quantum message layer, then point the bridge at it through the adaptor manager role.
evidence_level: source
checks:
- id: child-check
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "src/root/RootAxelarBridgeAdaptor.sol"
  line: 209
  has: "if (!Strings.equal(_sourceAddress, childBridgeAdaptor)) {"
  says: the adaptor accepts only messages from its child-chain adaptor
  for: [what, notes]
- id: to-bridge
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "src/root/RootAxelarBridgeAdaptor.sol"
  line: 214
  has: "rootBridge.onMessageReceive(_payload);"
  says: it passes the message to the root bridge
  for: [what, evidence-1]
- id: gateway-approval
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "lib/axelar-gmp-sdk-solidity/contracts/executable/AxelarExecutable.sol"
  line: 25
  has: "if (!gateway.validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))"
  says: a message runs only once Axelar's gateway approved it
  for: [what, evidence-1, justification]
- id: gateway
  call: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  fn: gateway()(address)
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: the adaptor trusts Axelar's gateway, whose operators sign with ECDSA
  for: [what, evidence-1, justification]
- id: root
  call: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  fn: rootBridge()(address)
  is: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  says: the adaptor serves the Immutable root bridge
  for: [what]
- id: only-adaptor
  source: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  file: "src/root/RootERC20Bridge.sol"
  line: 269
  has: "function onMessageReceive(bytes calldata data) external override whenNotPaused onlyBridgeAdaptor {"
  says: withdrawals arrive only from the bridge adaptor while unpaused
  for: [what, notes]
- id: pay
  source: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  file: "src/root/RootERC20Bridge.sol"
  line: 514
  has: "IERC20Metadata(rootToken).safeTransfer(receiver, amount);"
  says: a withdrawal pays the receiver from the bridge
  for: [what, evidence-1]
- id: queue
  source: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  file: "src/root/flowrate/RootERC20BridgeFlowRate.sol"
  line: 243
  has: "if (delayWithdrawalLargeAmount || delayWithdrawalUnknownToken || queueActivated) {"
  says: large, unusual-rate or queued withdrawals wait in a delayed queue instead
  for: [notes]
- id: set-adaptor
  source: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  file: "src/root/RootERC20Bridge.sol"
  line: 221
  has: "function updateRootBridgeAdaptor(address newRootBridgeAdaptor) external onlyRole(ADAPTOR_MANAGER_ROLE) {"
  says: the adaptor manager role can point the bridge at another adaptor
  for: [justification, action]
- id: deposit
  source: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  file: "src/root/RootERC20Bridge.sol"
  line: 467
  has: "IERC20Metadata(rootToken).safeTransferFrom(msg.sender, address(this), amount);"
  says: users deposit the tokens the bridge holds for them
  for: [whose]
- id: project
  source: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  file: "src/root/RootERC20Bridge.sol"
  line: 1
  has: "// Copyright Immutable Pty Ltd 2018 - 2023"
  says: the verified source names Immutable
  for: [project]
- id: adaptor
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  fn: rootBridgeAdaptor()(address)
  is: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  says: the bridge trusts the Axelar adaptor
  for: [what, evidence-2]
- id: paused
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for: [notes]
- id: queue-off
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  fn: withdrawalQueueActivated()(bool)
  is: false
  says: the withdrawal queue is not forced on at the block
  for: [notes]
- id: delay
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  fn: withdrawalDelay()(uint256)
  is: 86400
  says: queued withdrawals wait one day
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related:
- axelargatewayproxymultisig-4f449524-operator-quorum
- rootaxelarbridgeadaptor-4f49b539-message-release
---

## What happens

Immutable's zkEVM bridge pays a withdrawal when its adaptor passes on a message that Axelar's gateway approved, and Axelar's operators approve with ECDSA signatures. Forging enough operator keys sends a false withdrawal that is paid, large ones after a one-day queue.

## Evidence

- [onMessageReceive](https://etherscan.io/address/0x177eafe0f1f3359375b1728dae0530a75c83e154#code) pays the receiver a message names; the [adaptor](https://etherscan.io/address/0xe2e91c1ae2873720c3b975a8034e887a35323345#code) passes only messages Axelar's gateway approved.
- The bridge trusts adaptor 0x4f49b539, which trusts [Axelar's gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5), at block 26,642,000.

## Reviewer notes

### Mechanism

Axelar's gateway records approvals signed by its operators (ECDSA; carded as axelargatewayproxymultisig-4f449524). AxelarExecutable.execute (line 25) runs a message only when the gateway validates it; the adaptor's _execute requires the child chain and child adaptor (line 209) and calls onMessageReceive (line 214). The bridge accepts it only from its adaptor while unpaused (RootERC20Bridge line 269) and pays the receiver (line 514), unless the flow-rate logic queues it (RootERC20BridgeFlowRate line 243) for withdrawalDelay, one day. The adaptor manager role can switch adaptors (line 221); there is no post-quantum message layer to switch to, so the fix needs Axelar's signers on post-quantum keys or a new bridge: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,642,000: 2,188 bytes
- EIP-1967 implementation slot at block 26,642,000: 0x177eafe0f1f3359375b1728dae0530a75c83e154
- EIP-1967 admin slot at block 26,642,000: 0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8
- Sourcify/Blockscout/Routescan for 0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x177eafe0f1f3359375b1728dae0530a75c83e154: verified, name RootERC20BridgeFlowRate
- value at block 26,642,000: 4,348.42 ETH + 5 priced tokens = $8,193,346
- Not read: the holders of the adaptor manager, pauser and rate-control roles (the roles are not enumerable).

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26642000.
- 2026-12-16: judgment written for discover task #3099 by casparschwa's agent.
