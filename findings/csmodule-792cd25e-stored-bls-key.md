---
id: csmodule-792cd25e-stored-bls-key
format: 2
title: Lido's 0x02 Community Staking module cannot top up validators after the fork
status: confirmed
severity: LOW
justification: "Top-ups and deposits of stored keys stop at the fork; Lido's Agent can upgrade the module."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  name: "CSModule"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x792cd25e4ae3578375031fb55e048e163a804f7b#code
  proxy_of: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  copies: 1
  family: 
  upgradeable: "yes"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before the fork, upgrade the module to accept each validator's new key for the queued top-ups."
evidence_level: source
checks:
- id: impl-name
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/CSModule.sol
  line: 25
  has: "contract CSModule is ICSModule, BaseModule {"
  says: "the implementation is the CSModule contract"
  for: [name]
- id: topup-path
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/CSModule.sol
  line: 121
  has: "function allocateDeposits("
  says: "allocateDeposits is the top-up path"
  for: [what, evidence-1]
- id: topup-verify
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/lib/TopUpQueueOps.sol
  line: 74
  has: "SigningKeys.verifySigningKey(item.noId(), item.keyIndex(), pubkeys[i]);"
  says: "a top-up key must equal the stored key at its index"
  for: [what, evidence-1]
- id: verify-key
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/lib/SigningKeys.sol
  line: 194
  has: "function verifySigningKey(uint256 nodeOperatorId, uint256 keyIndex, bytes calldata key) internal view {"
  says: "the check compares the key with the stored one"
  for: [what, evidence-1]
- id: key-48
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/lib/SigningKeys.sol
  line: 16
  has: "uint64 internal constant PUBKEY_LENGTH = 48;"
  says: "stored signing keys are 48 bytes, the BLS key field"
  for: [what]
- id: get-keys
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/CSModule.sol
  line: 252
  has: "function getKeysForTopUp(uint256 maxKeyCount) external view returns (bytes[] memory pubkeys) {"
  says: "getKeysForTopUp returns the stored keys of queued top-ups"
  for: [what]
- id: deposit-path
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/CSModule.sol
  line: 100
  has: "function obtainDepositData("
  says: "the staking router takes the module's stored keys for each deposit"
  for: [what]
- id: topup-queue
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "getTopUpQueue()(bool,uint256,uint256,uint256)"
  says: "the top-up queue is enabled with 32 items"
  for: [what, evidence-2, notes]
  is: [true, 32, 32, 5]
- id: topup-item
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "getTopUpQueueItem(uint256)(uint256,uint256)"
  args:
  - 0
  says: "queue item 0 is operator 1, key index 0"
  for: [notes, what]
  is: [1, 0]
- id: summary
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "getStakingModuleSummary()(uint256,uint256,uint256)"
  says: "the module reports 37 deposited validators and none waiting"
  for: [notes]
  is: [0, 37, 0]
- id: proxy-admin
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "proxy__getAdmin()(address)"
  says: "Lido's Agent is the proxy admin"
  for: [admin, action, justification]
  is: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
- id: proxy-upgrade
  source: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  file: src/lib/proxy/OssifiableProxy.sol
  line: 64
  has: "function proxy__upgradeTo(address newImplementation_) external onlyAdmin {"
  says: "the proxy admin can replace the implementation"
  for: [action, justification, upgradeable]
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: project
  source: "0xf66826cefdd4f163f1e8bfb6c0b6808744264d46"
  file: src/CSModule.sol
  line: 1
  has: "SPDX-FileCopyrightText: 2026 Lido"
  says: "the verified source names Lido as its author"
  for: [project]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the contract gates a deposit or top-up on a stored 48-byte BLS key, which EIP-8530 replaces at its fork; every fact and check re-ran ok on the node; LOW per the protocol-change rubric, since an upgrade or an operator key replacement fixes it; no duplicate card for this address and pattern"
  claims: "fe8d098da52735e87137067d3d93fe5738368f7e235b2ff30fdbd9fafb4a7f87"
related: []
---

## What happens

This Lido Community Staking module deposits and tops up only the 48-byte keys operators stored in it; its top-up queue holds 32 validators. At EIP-8530's fork each takes a new XMSS key or exits, so a top-up with the new key fails the stored-key check and the stored key reaches an exited validator.

## Evidence

- The [module](https://etherscan.io/address/0x792cd25e4ae3578375031fb55e048e163a804f7b#code) requires each top-up key to equal the stored key at its queue item.
- The [module](https://etherscan.io/address/0x792cd25e4ae3578375031fb55e048e163a804f7b) reports 32 items in its top-up queue.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

allocateDeposits (CSModule.sol 121) walks the top-up queue and calls TopUpQueueOps.allocateDeposits (TopUpQueueOps.sol 27), which requires each supplied pubkey to equal the stored key at the item's (operatorId, keyIndex) through SigningKeys.verifySigningKey (TopUpQueueOps.sol 74, SigningKeys.sol 194); getKeysForTopUp (CSModule.sol 252) returns those stored keys. At the block getTopUpQueue returns enabled true, limit 32, length 32, head 5, and item 0 is operator 1, key index 0. Deposits take stored keys the same way through obtainDepositData (CSModule.sol 100). Under the pq fork a deposit naming a BLS key resolves to compute_legacy_xmss_pubkey(key): an unregistered validator (exited at the fork) or a new validator exited at once; a top-up with the validator's new key fails the comparison, and no function replaces a stored key. Lido's Agent (proxy admin 0x3e40d73eb977dc6a537af587d48316fee66e9c8c) can upgrade the proxy (OssifiableProxy.sol 64).

### Checks

- eth_getCode at block 26,670,009: 1,777 bytes
- EIP-1967 implementation slot at block 26,670,009: 0xf66826cefdd4f163f1e8bfb6c0b6808744264d46
- EIP-1967 admin slot at block 26,670,009: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c
- Sourcify/Blockscout/Routescan for 0x792cd25e4ae3578375031fb55e048e163a804f7b: verified, name OssifiableProxy
- Sourcify/Blockscout/Routescan for 0xf66826cefdd4f163f1e8bfb6c0b6808744264d46: verified, name CSModule
- value at block 26,670,009: 0.00 ETH + 0 priced tokens = $0
- getTopUpQueue() at block 26,670,009: enabled true, limit 32, length 32, head 5
- getTopUpQueueItem(0) at block 26,670,009: operator 1, key index 0
- getStakingModuleSummary() at block 26,670,009: 0 exited, 37 deposited, 0 depositable validators
- proxy__getAdmin() at block 26,670,009: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
