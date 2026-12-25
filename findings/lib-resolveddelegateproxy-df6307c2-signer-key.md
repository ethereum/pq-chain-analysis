---
id: lib-resolveddelegateproxy-df6307c2-signer-key
format: 2
title: "Rollup messenger pays withdrawals on one sequencer key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any withdrawal; the owner Safe can replace the messenger's code."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75"
  name: "Lib_ResolvedDelegateProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75#code
  proxy_of: "0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the messenger to check a post-quantum sequencer signature."
evidence_level: source
checks:
- id: "relay"
  source: "0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7"
  file: "contracts/BL/messaging/BLCrossDomainMessenger.sol"
  line: 205
  has: "require(_verifyXDomainMessage(xDomainCalldata, _transaction, _receipt, _proof));"
  says: "relayMessage requires the message and its receipt to verify before calling the target"
  for: [what, notes]
- id: "verify"
  source: "0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7"
  file: "contracts/BL/messaging/BLCrossDomainMessenger.sol"
  line: 221
  has: "(bool success, ) = _target.call(_message);"
  says: "after verification the messenger calls the message's target"
  for: [what, notes]
- id: "compare"
  source: "0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7"
  file: "contracts/BL/messaging/BLCrossDomainMessenger.sol"
  lines: [339, 343]
  has: "if (resolve(\"NVM_Sequencer\") != Lib_Receipt.recoverOperatorAddress(_receipt)) {"
  says: "the recovered receipt signer must equal the NVM_Sequencer entry, else the call reverts"
  for: [evidence-1, what, justification, action, notes]
- id: "recover"
  source: "0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7"
  file: "contracts/libraries/codec/Lib_Receipt.sol"
  line: 31
  has: "return keccak256(encoded).recover(_receipt.operatorSignature);"
  says: "the receipt signer is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "seq"
  call: "0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75"
  fn: "resolve(string)(address)"
  args: ["NVM_Sequencer"]
  is: "0x3221e133f1014f56814e4ae48bbdcdc6428405df"
  says: "the sequencer the messenger trusts at the block"
  for: [evidence-1, what, notes]
- id: "rotate-guard"
  call: "0x499f69ac5876dce11fcf16a74edfc738dbf7246b"
  fn: "setAddress(string,address)"
  args: ["NVM_Sequencer", "0x0000000000000000000000000000000000000002"]
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "Ownable: caller is not the owner"
  says: "another caller cannot replace the sequencer entry"
  for: [evidence-2, what, justification, notes]
- id: "rotate-ok"
  call: "0x499f69ac5876dce11fcf16a74edfc738dbf7246b"
  data: "0x9b2ea4bd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000d4e564d5f53657175656e63657200000000000000000000000000000000000000"
  from: "0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7"
  is: "0x"
  says: "the owner's setAddress(\"NVM_Sequencer\", …) succeeds at the block"
  for: [evidence-2, what, justification, upgradeable, notes]
- id: "am-owner"
  call: "0x499f69ac5876dce11fcf16a74edfc738dbf7246b"
  fn: "owner()(address)"
  is: "0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7"
  says: "the address manager's owner"
  for: [evidence-2, justification, upgradeable, notes]
- id: "threshold"
  call: "0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a multisig needing 3 signatures"
  for: [evidence-2, notes]
- id: "impl"
  call: "0x499f69ac5876dce11fcf16a74edfc738dbf7246b"
  fn: "getAddress(string)(address)"
  args: ["NVM_BLCrossDomainMessenger"]
  is: "0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7"
  says: "the code the proxy runs at the block"
  for: [notes, proxy_of]
- id: "impl-name"
  storage: "0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75"
  slot: "0x93591206206f94c7c9f976a20beab03048b34c2cfe062da7191901d02a289985"
  is: "0x4e564d5f424c43726f7373446f6d61696e4d657373656e676572000000000034"
  says: "the proxy resolves the name NVM_BLCrossDomainMessenger"
  for: [proxy_of, upgradeable, notes]
- id: "impl-am"
  storage: "0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75"
  slot: "0xe048f61f0f26fd9efbb1ed28f73b2b83dc63b678a6be2dba063a7e88dbc601c0"
  is: "0x000000000000000000000000499f69ac5876dce11fcf16a74edfc738dbf7246b"
  says: "the proxy resolves it through address manager 0x499f…246b"
  for: [proxy_of, upgradeable, notes]
- id: "fallback"
  source: "0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75"
  file: "contracts/libraries/resolver/Lib_ResolvedDelegateProxy.sol"
  line: 51
  has: "target.delegatecall(msg.data)"
  says: "the proxy delegate-calls the resolved implementation"
  for: [proxy_of, upgradeable, notes]
- id: "safe-owners"
  call: "0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7"
  fn: "getOwners()(address[])"
  is: ["0x47aeba9687c4ea807e5096d3ea78921a20272d7e", "0xa4793e13f77bf49dea75423ecc858829d4262a4b", "0x0c4648c4b23bdb62a0436b3d5236c251cbd1c8d6", "0xc9ee434ba2a3e361717fe96cfc45c3c4527b7854", "0x83454e8e99f37856ae645211ae6e77ec11c43d05", "0x5683950935ee541861048f7b5b900b82df021062"]
  says: "the owner Safe has six owners"
  for: [evidence-2, what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: rollup messenger pays withdrawals on one sequencer key's forgeable signature."
  claims: "4c4e84acca7939be4ee4e384118e18d7a705aea68f85573cd96a0a57cf127882"
related:
- lib-resolveddelegateproxy-df6307c2-rotate-signer-before-migrating
---

## What happens

This messenger runs a rollup's withdrawal messages against a receipt that the stored sequencer key signed with ECDSA. A quantum attacker who derives that key can sign a false state root and run any message, such as one that takes the bridge's deposits.

## Evidence

- [relayMessage](https://etherscan.io/address/0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7#code) reverts unless the receipt's signature recovers to the stored sequencer, a key without code at this block.
- [The address manager](https://etherscan.io/address/0x499f69ac5876dce11fcf16a74edfc738dbf7246b#code) lets only its owner, a 3-of-6 multisig, replace that entry.

## Reviewer notes

### Mechanism

relayMessage calls _verifyStateRootProof (321-354): the signer recovered from the receipt (state root, index, operator hash) with OpenZeppelin ECDSA must equal resolve("NVM_Sequencer"). Proofs then run against that signed state root. The address manager's owner, a 3-of-6 Safe, sets both the sequencer and the messenger's implementation. The signed path is live: NVM_Sequencer is set and the messenger resolves the implementation, and its last message ran in block 25,443,602. Rated MEDIUM (exposure rubric, step 3): the fix is new code, set by that Safe.

### Checks

- eth_getCode at block 26,700,000: 840 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7
- Sourcify for 0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75: verified, name Lib_ResolvedDelegateProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the messenger holds no ETH or priced token at the block; the funds a forged message could move are held elsewhere
- Ruled out: a second check of the state root on this path: the signed receipt supplies it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; Safe owners read and signed-path state recorded.
