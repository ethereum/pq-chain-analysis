---
id: gateway-fafcfcec-signer-key
format: 2
title: "Task gateway accepts results on one fixed key's forgeable signature"
status: candidate
severity: LOW
justification: "A forged result only reaches the callback the requester chose; the proxy admin's owner can upgrade."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2"
  name: "Gateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2#code
  proxy_of: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xddc6d94d9f9fbb0524f069882d7c98241040472e"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the gateway to check a post-quantum signature on results."
evidence_level: source
checks:
- id: "recover"
  source: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  file: "src/Gateway.sol"
  line: 122
  has: "return ecrecover(_signedMessageHash, v, r, s);"
  says: "recoverSigner calls the ecrecover precompile"
  for: [what, evidence-1, action]
- id: "match"
  source: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  file: "src/Gateway.sol"
  line: 437
  has: "recoverSigner(packetHash, _info.packet_signature) != secret_gateway_signer_address"
  says: "postExecution reverts unless the packet signature recovers to secret_gateway_signer_address"
  for: [what, evidence-1]
- id: "constant"
  source: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  file: "src/Gateway.sol"
  line: 20
  has: "address constant secret_gateway_signer_address = 0x88e43F4016f8282Ea6235aC069D02BA1cE5417aB;"
  says: "the trusted signer is a compiled constant"
  for: [what, evidence-1]
- id: "anyone"
  source: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  file: "src/Gateway.sol"
  line: 408
  has: "function postExecution(uint256 _taskId, string calldata _sourceNetwork, PostExecutionInfo calldata _info) external {"
  says: "postExecution is external with no caller check"
  for: [notes]
- id: "callback"
  source: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  file: "src/Gateway.sol"
  lines: [442, 456]
  has: "address(_info.callback_address).call("
  says: "a passing result marks the task completed and calls the callback address"
  for: [what, justification]
- id: "payout"
  source: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  file: "src/Gateway.sol"
  lines: [265, 266]
  has: "payable(owner()).transfer(address(this).balance);"
  says: "the owner takes the whole ETH balance"
  for: [what, whose]
- id: "taskid"
  call: "0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2"
  fn: "taskId()(uint256)"
  is: "2"
  says: "taskId is 2; it starts at 1, so one task was created"
  for: [what]
- id: "task1"
  call: "0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2"
  fn: "tasks(uint256)(bytes31,bool)"
  args: [1]
  is: ["0x00973638cabd19daf76e8f3143844da1a6a0fea1ea8df5126cf193ce1aae88", false]
  says: "task 1 is stored and not completed"
  for: [what]
- id: "proxy-admin"
  storage: "0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000ddc6d94d9f9fbb0524f069882d7c98241040472e"
  says: "the proxy's admin contract is 0xddc6…472e"
  for: [evidence-2, justification, action, notes]
- id: "upgrader"
  call: "0xddc6d94d9f9fbb0524f069882d7c98241040472e"
  fn: "owner()(address)"
  is: "0xf80acfec31073b08966b5b4e3968cca498f62075"
  says: "the admin contract's owner is 0xf80a…2075"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade"
  call: "0xddc6d94d9f9fbb0524f069882d7c98241040472e"
  data: "0x9623609d000000000000000000000000fafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2000000000000000000000000f50c73581d6def7f911ac1d6d0d5e928691aaa9e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf80acfec31073b08966b5b4e3968cca498f62075"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xf80a…2075 calls the admin contract"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade-other"
  call: "0xddc6d94d9f9fbb0524f069882d7c98241040472e"
  data: "0x9623609d000000000000000000000000fafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2000000000000000000000000f50c73581d6def7f911ac1d6d0d5e928691aaa9e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
- id: "fee"
  source: "0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e"
  file: "src/Gateway.sol"
  line: 299
  has: "if (estimateRequestPrice(_info.callback_gas_limit) > msg.value) {"
  says: "requests pay a fee in ETH to the gateway"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- gateway-fafcfcec-signer-upgrade-only
---

## What happens

This gateway passes a task's result to the contract that asked for it, if one key fixed in its code signed the result with ECDSA. A quantum attacker who derives that key can feed a false result to an open task. The gateway holds only its operator's fees.

## Evidence

- [postExecution](https://etherscan.io/address/0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e#code) recovers the signer with ecrecover and requires the address written in the code.
- The [proxy admin's owner](https://etherscan.io/address/0xf80acfec31073b08966b5b4e3968cca498f62075) can upgrade the code to replace it.

## Reviewer notes

### Mechanism

postExecution (Gateway, line 408) takes any caller, requires an open task and recoverSigner(packetHash, packet_signature) == secret_gateway_signer_address (437), a compiled constant, marks the task completed and calls its callback (442-456). One task was ever created and is still open. payoutBalance sends the ETH to the owner. Rated LOW (exposure rubric): nothing the gateway holds can be taken through the check; an app that trusts its results is a case of its own.

### Checks

- eth_getCode at block 26,700,000: 1,542 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e
- EIP-1967 admin slot at block 26,700,000: 0xddc6d94d9f9fbb0524f069882d7c98241040472e
- Sourcify for 0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2: verified, name TransparentUpgradeableProxy
- Sourcify for 0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e: verified, name Gateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $1
- Ruled out: taking the fees with a result: only payoutBalance moves them, to the owner.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
