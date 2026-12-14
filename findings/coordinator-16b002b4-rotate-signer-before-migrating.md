---
id: coordinator-16b002b4-rotate-signer-before-migrating
format: 2
title: Coordinator signing keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer's account takes real code; the owner can then replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  name: Coordinator
  code: verified
  code_url: https://etherscan.io/address/0x16b002b4de6998caa28419a89d350624ac74a6ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6454cf0127a153295435160768c85225cd19bf15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Add a new executor or publisher with the owner functions, then remove the old one, before that key's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  file: lib/blockchainManager/evm/contracts/2.04/Coordinator.sol
  line: 2353
  has: address recoveredAddress = digest.recover(_signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: lists
  source: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  file: lib/blockchainManager/evm/contracts/2.04/Coordinator.sol
  lines:
  - 2354
  - 2357
  has: if (!isExecutor && !isPublisher) {
  says: the recovered address must be in the stored executors or publishers or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  file: lib/blockchainManager/evm/contracts/2.04/Coordinator.sol
  line: 1813
  has: _verifySignature(_collateralProxy, messageHash, _salt, _signature);
  says: the payment function calls that signature check
  for:
  - what
- id: addexec
  source: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  file: lib/blockchainManager/evm/contracts/2.04/Coordinator.sol
  line: 604
  has: function addExecutor(address _executor) external onlyOwner {
  says: only the owner adds an executor
  for:
  - action
  - evidence-2
  - justification
- id: rmexec
  source: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  file: lib/blockchainManager/evm/contracts/2.04/Coordinator.sol
  line: 626
  has: function removeExecutor(address _executor) external onlyOwner {
  says: only the owner removes an executor
  for:
  - action
- id: owner
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  fn: owner()(address)
  is: '0x6454cf0127a153295435160768C85225Cd19Bf15'
  says: the owner address
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x6454cf0127a153295435160768c85225cd19bf15'
  is: contract
  says: the owner is an account with code
  for:
  - evidence-2
- id: exec0
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  fn: executors(uint256)(address)
  args:
  - '0'
  is: '0xB92949bdF09F4193599Ae7700211751ab5F74aCd'
  says: the first stored executor
  for:
  - what
- id: pub0
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  fn: publishers(uint256)(address)
  args:
  - '0'
  is: '0xcBD8eaE56e5D51c82E9b901ff535906077c5ab32'
  says: the first stored publisher
  for:
  - what
- id: exec1
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  fn: executors(uint256)(address)
  args:
  - '1'
  reverts: true
  says: there is no second executor
  for:
  - what
- id: pub1
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  fn: publishers(uint256)(address)
  args:
  - '1'
  reverts: true
  says: there is no second publisher
  for:
  - what
- id: execcode
  code: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  is: empty
  says: the executor has no code
  for:
  - what
- id: pubcode
  code: '0xcbd8eae56e5d51c82e9b901ff535906077c5ab32'
  is: empty
  says: the publisher has no code
  for:
  - what
- id: execnonce
  nonce: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  min: 1
  says: the executor has sent transactions
  for:
  - what
- id: pubnonce
  nonce: '0xcbd8eae56e5d51c82e9b901ff535906077c5ab32'
  min: 1
  says: the publisher has sent transactions
  for:
  - what
- id: supported
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  fn: isSupportedAsset(address)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: true
  says: a token is supported for payments
  for:
  - what
- id: withdraw
  source: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  file: lib/blockchainManager/evm/contracts/2.04/Coordinator.sol
  line: 1545
  has: _verifySignature(
  says: the withdrawal function calls that signature check
  for:
  - what
- id: ownercall
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  data: '0x1f5a0bbe00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x6454cf0127a153295435160768C85225Cd19Bf15'
  is: 0x
  says: the owner can call addExecutor
  for:
  - action
  - evidence-2
  - justification
- id: othercall
  call: '0x16b002b4de6998caa28419a89d350624ac74a6ce'
  data: '0x1f5a0bbe00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot call addExecutor
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16b002b4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved from PQ-19 (signed-shortcut-lost) to PQ-17 (rotate-signer-before-migrating), INFORMATIONAL:
    the signed path recovers with ECDSA and accepts only the stored executor and publisher, code-less accounts with
    sent transactions, replaced only by the owner; no pause guard read.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (Coordinator.sol:2353-2357) recovers via ECDSA and accepts only stored executor/publisher; both are code-less EOAs, owner-only add/remove exists, no pause guard found."
  claims: "68b9060f8d1e1f200e71c03aeb92890096de91e753cdc284addae48905185563"
related: []
---

## What happens

Coordinator pays or withdraws from a collateral contract when a stored executor or publisher signs. The one executor and one publisher are plain accounts that have sent transactions. A signer whose account takes real code stops being recovered. A token is supported, so the path can run.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x16b002b4de6998caa28419a89d350624ac74a6ce#code) recovers the signer with ECDSA and refuses it unless it is a stored executor or publisher.
- [addExecutor](https://etherscan.io/address/0x16b002b4de6998caa28419a89d350624ac74a6ce#code) is restricted to the owner, which is an account with code.

## Reviewer notes

### Mechanism

recover: each signed payment or withdrawal ends in the signature check that recovers with ECDSA and compares against the stored lists (checks recover, lists). The owner-only setters replace entries (addexec, rmexec). The owner can call addExecutor and another address cannot (ownercall, othercall). The withdrawal path also calls the check (withdraw).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the check recovers with ECDSA and compares the result to the lists, with no other path (recover, lists).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
