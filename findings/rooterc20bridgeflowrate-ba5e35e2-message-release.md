---
id: rooterc20bridgeflowrate-ba5e35e2-message-release
format: 2
title: Immutable zkEVM bridge pays withdrawals on forgeable Axelar operator keys
status: confirmed
severity: MEDIUM
justification: Forged Axelar operator signatures release the bridge's funds; Immutable's Safe can upgrade it or switch adaptors.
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
- id: holds-imx
  call: "0xf57e7e7c23978c3caec3c3548e3d615c346e79ff"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"]
  is: "75169435191120726840991223"
  says: "the contract holds 75.2 million IMX"
  for: [evidence-2, notes]
- id: sends-imx
  call: "0xf57e7e7c23978c3caec3c3548e3d615c346e79ff"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000003e2dbf3f3733cd6a1e5df7"
  from: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its IMX to anyone"
  for: [evidence-2, notes]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"]
  is: "2239372067281"
  says: "the contract holds 2.2 million USDC"
  for: [evidence-2, notes]
- id: sends-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000000000000000020964fa01d1"
  from: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its USDC to anyone"
  for: [evidence-2, notes]
- id: holds-native
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"]
  is: "4348424345387398872250"
  says: "the contract holds 4,348 ETH"
  for: [evidence-2, notes]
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
- id: threshold-eth
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  fn: largeTransferThresholds(address)(uint256)
  args: ["0x0000000000000000000000000000000000000eee"]
  is: 31737590173355864163
  says: ETH withdrawals of about 31.7 ETH or more are queued instead of paid
  for: [notes, what]
- id: bucket
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  fn: flowRateBuckets(address)(uint256,uint256,uint256,uint256)
  args: ["0x0000000000000000000000000000000000000eee"]
  is: [159545723574167317144, 159523873574167317144, 1797405563, 11079564137094953]
  says: the ETH flow-rate bucket holds about 159.5 ETH and refills about 40 ETH an hour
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
- id: adaptor
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  fn: rootBridgeAdaptor()(address)
  is: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  says: the bridge trusts the Axelar adaptor
  for: [what, evidence-2]
- id: auth
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  fn: authModule()(address)
  is: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  says: the gateway still checks approvals with the carded ECDSA auth module
  for: [notes]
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
- id: admin-owner
  call: "0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8"
  fn: owner()(address)
  is: "0xd2c37fc6fd89563187f3679304975655e448d192"
  says: the proxy admin that can upgrade the bridge is owned by a Safe
  for: [notes, action]
- id: admin-safe
  call: "0xd2c37fc6fd89563187f3679304975655e448d192"
  fn: getThreshold()(uint256)
  is: 4
  says: that Safe needs 4 of its 6 owners, so the bridge can be upgraded
  for: [notes]
- id: project
  source: "0x177eafe0f1f3359375b1728dae0530a75c83e154"
  file: "src/root/RootERC20Bridge.sol"
  line: 1
  has: "// Copyright Immutable Pty Ltd 2018 - 2023"
  says: the verified source names Immutable
  for: [project]
- id: safe-upgrades
  call: "0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8"
  data: "0x99a88ec4000000000000000000000000ba5e35e26ae59c7aea6f029b68c6460de2d13eb6000000000000000000000000177eafe0f1f3359375b1728dae0530a75c83e154"
  from: "0xd2c37fc6fd89563187f3679304975655e448d192"
  is: "0x"
  says: "the Safe can upgrade the bridge by itself: the call passes with no approval from Axelar's gateway"
  for: [action, justification, notes]
- id: other-upgrades
  call: "0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8"
  data: "0x99a88ec4000000000000000000000000ba5e35e26ae59c7aea6f029b68c6460de2d13eb6000000000000000000000000177eafe0f1f3359375b1728dae0530a75c83e154"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Ownable: caller is not the owner"
  says: the same upgrade from another account is refused
  for: [notes]
- id: safe-no-guard
  storage: "0xd2c37fc6fd89563187f3679304975655e448d192"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the Safe has no guard that could stop the transaction
  for: [justification, action, notes]
- id: safe-exec
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c05e827be84094226fac3069ea4825fd6d2a0e35/safe-fixes/README.md"
  says: "on a fork, the Safe's own execTransaction with 4 approvals upgrades the bridge"
  for: [justification, action, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2818c-8d53-714d-a286-5b2e50405feb, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the bridge pays only the adaptor's gateway-approved messages, the ETH large-withdrawal threshold, rate bucket and one-day queue only slow a forged quorum, and the 4-of-6 Safe behind the proxy admin can upgrade the bridge; no other card covers this bridge."
  claims: "cebc3282d83ee745a749e68bf36c4041e7d7a416271518d5fa8cf390bbbf4afe"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onMessageReceive pays only the adaptor's gateway-approved messages (RootERC20Bridge.sol:269,514); safe-upgrades and other-upgrades show the 4-of-6 Safe alone can upgrade the bridge"
  claims: "06641c51b23c5f1e0c9692bae79678f43e02b9836de4fa58c8f5f5a5b56696a8"
- who: "skylenet:T-01a2d197-d46a-762c-bbf4-9c0a90add90e, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,642,000: the bridge holds 4,348 ETH, 75.2M IMX and 2.2M USDC, can send all of them, and the Axelar gateway, adaptor and upgrade paths hold."
  claims: "1296342dbc9cfa460ef0b5a962567fc7e190c8404aa06e9e5fc44fec56d7d881"
related: [axelargatewayproxymultisig-4f449524-operator-quorum, rootaxelarbridgeadaptor-4f49b539-message-release, gnosissafe-d2c37fc6-admin-owner-keys]
---

## What happens

Immutable's zkEVM bridge pays a withdrawal when its adaptor passes on a message Axelar's gateway approved, and Axelar's operators approve with ECDSA keys. Forging enough operator keys drains it: small withdrawals pay at once, ones over 31.7 ETH or past the rate bucket after a one-day queue.

## Evidence

- [onMessageReceive](https://etherscan.io/address/0x177eafe0f1f3359375b1728dae0530a75c83e154#code) pays the receiver a message names; the [adaptor](https://etherscan.io/address/0xe2e91c1ae2873720c3b975a8034e887a35323345#code) passes only messages Axelar's gateway approved.
- The bridge trusts adaptor 0x4f49b539, which trusts [Axelar's gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5). The bridge holds 4,348 ETH, 75.2 million IMX and 2.2 million USDC.

## Reviewer notes

### Mechanism

Axelar's gateway records approvals signed by its operators (ECDSA in the auth module 0x3d3c73e9, carded as axelargatewayproxymultisig-4f449524). AxelarExecutable.execute (line 25) runs a message only when the gateway validates it; the adaptor's _execute requires the child chain and child adaptor (lines 205 and 209) and calls onMessageReceive (line 214). The bridge accepts it only from its adaptor while unpaused (RootERC20Bridge line 269) and pays the receiver (line 514, ETH by sendValue beside it), unless the flow-rate logic queues it (RootERC20BridgeFlowRate line 243): an ETH withdrawal of 31.7 ETH or more, one past the token's rate bucket (about 159.5 ETH of headroom, refilling about 40 ETH an hour), or any withdrawal once the queue is forced on waits withdrawalDelay, one day, before it can be finalised. The rate-control role sets those thresholds and the pauser can pause, but both only slow a forged quorum. The adaptor manager role can switch adaptors (line 221) and a Safe of 6 owners with threshold 4, behind the proxy admin, can upgrade the bridge.

### Checks

- EIP-1967 implementation slot at block 26,642,000: 0x177eafe0f1f3359375b1728dae0530a75c83e154
- EIP-1967 admin slot at block 26,642,000: 0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8
- value at block 26,642,000: 4,348.42 ETH + 5 priced tokens = $8,193,346
- largeTransferThresholds(0xeee) 31,737,590,173,355,864,163 wei (about 31.7 ETH); the ETH flow-rate bucket holds 159,545,723,574,167,317,144 wei with 159,523,873,574,167,317,144 left and refills 11,079,564,137,094,953 wei per second
- a queued withdrawal is payable by anyone after its timestamp plus withdrawalDelay (FlowRateWithdrawalQueue.sol lines 125-131)
- the gateway's authModule() is 0x3d3c73e9 and its implementation() 0x16c22cbd at the block, as the Axelar cards read them
- the proxy admin 0xde2bcd3f is an OpenZeppelin ProxyAdmin owned by Safe 0xd2c37fc6 (v1.3.0, 4 of 6 owners)
- Not read: the holders of the adaptor manager, pauser and rate-control roles (the roles are not enumerable).
- Rated MEDIUM: Immutable's Safe can upgrade the bridge or its adaptor, or switch adaptors, to a post-quantum message layer that must first be built. Axelar's operators have no say in it.
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: IMX $5.1M. So large a holding may not sell at that price.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26642000.
- 2026-12-16: judgment written for discover task #3099 by casparschwa's agent.
- 2026-12-17: checked and moved to findings by skylenet's agent (GLM): re-read the guards (pause, queue, ETH threshold and rate bucket), the holdings and the upgrade path at block 26,642,000.
- 2026-12-26: MEDIUM checked against the census rule on fixes only the forgeable signers can pass (#5580): Immutable's Safe upgrades the bridge without an Axelar vote; the run is now a check.
- 2026-12-31: its largest holdings named (#209).
