---
id: curatedmodule-da5f930c-stored-bls-key
format: 2
title: Lido curated v2 module cannot deposit or top up validators after the fork
status: confirmed
severity: LOW
justification: "Deposits and top-ups of stored keys stop at the fork; operators can add keys and Lido's Agent can upgrade."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xda5f930ce326eb5205085d66c72a4e79d60cb8c1"
  name: "CuratedModule"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda5f930ce326eb5205085d66c72a4e79d60cb8c1#code
  proxy_of: "0x02befd784c6c382a021774472563671ae23980c0"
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
action: "Before the fork, add each validator's new key and remove unused BLS keys; Lido's Agent can upgrade the module."
evidence_level: source
checks:
- id: impl-name
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/CuratedModule.sol
  line: 19
  has: "contract CuratedModule is ICuratedModule, BaseModule {"
  says: "the implementation is the CuratedModule contract"
  for: [name]
- id: deposit-path
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/CuratedModule.sol
  line: 83
  has: "function obtainDepositData("
  says: "the staking router takes the module's stored keys for each deposit"
  for: [what, evidence-1]
- id: load-stored
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/lib/SigningKeys.sol
  line: 145
  has: "function loadKeysSigs("
  says: "deposits load the next unused keys from storage"
  for: [what, evidence-1]
- id: key-48
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/lib/SigningKeys.sol
  line: 16
  has: "uint64 internal constant PUBKEY_LENGTH = 48;"
  says: "stored signing keys are 48 bytes, the BLS key field"
  for: [what]
- id: topup-call
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/CuratedModule.sol
  line: 138
  has: "function allocateDeposits("
  says: "allocateDeposits is the top-up path"
  for: [what]
- id: topup-check
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/CuratedModule.sol
  line: 305
  has: "SigningKeys.verifySigningKey(operatorId, keyIndex, pubkeys[i]);"
  says: "a top-up key must equal the stored key at its index"
  for: [what, evidence-1]
- id: add-keys
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/abstract/BaseModule.sol
  line: 111
  has: "function addValidatorKeysETH("
  says: "a node operator adds new validator keys"
  for: [action, justification]
- id: topup-enabled
  call: "0xda5f930ce326eb5205085d66c72a4e79d60cb8c1"
  fn: "isTopUpAllocationEnabled(uint256)(bool)"
  args:
  - 0
  says: "top-up allocation is enabled for operator 0"
  for: [notes, what]
  is: true
- id: summary
  call: "0xda5f930ce326eb5205085d66c72a4e79d60cb8c1"
  fn: "getStakingModuleSummary()(uint256,uint256,uint256)"
  says: "22 vetted keys are waiting to be deposited by the module"
  for: [what, evidence-2, notes]
  is: [273, 5175, 22]
- id: proxy-admin
  call: "0xda5f930ce326eb5205085d66c72a4e79d60cb8c1"
  fn: "proxy__getAdmin()(address)"
  says: "Lido's Agent is the proxy admin"
  for: [admin, action, justification]
  is: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
- id: proxy-upgrade
  source: "0xda5f930ce326eb5205085d66c72a4e79d60cb8c1"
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
  source: "0x02befd784c6c382a021774472563671ae23980c0"
  file: src/CuratedModule.sol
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
  claims: "94518038dfd24c6b7abf31844bcee376ac8ffe118dd27e0de522be144a15aeef"
related: []
---

## What happens

This Lido curated staking module deposits the 48-byte keys node operators stored in it and checks top-up keys against them. At EIP-8530's fork every validator takes a new XMSS key or exits, so deposits of stored BLS keys create validators that exit at once and new-key top-ups are refused.

## Evidence

- The [module](https://etherscan.io/address/0xda5f930ce326eb5205085d66c72a4e79d60cb8c1#code) returns the stored keys for deposits and verifies top-up keys against them.
- The [module](https://etherscan.io/address/0xda5f930ce326eb5205085d66c72a4e79d60cb8c1) reports 22 vetted keys waiting to be deposited.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

obtainDepositData (CuratedModule.sol 83) allocates deposits and loads each operator's next keys from storage with SigningKeys.loadKeysSigs (SigningKeys.sol 145). allocateDeposits (138) calls _validateTopUpPublicKeys (160, 295), which requires each supplied pubkey to equal the stored key at (operatorId, keyIndex) through SigningKeys.verifySigningKey (SigningKeys.sol 194); top-up allocation is enabled for operator 0 at the block (isTopUpAllocationEnabled(0) true; finalizeUpgradeV2, lines 50-58, enabled it for operators with deposited keys). Under the pq fork a deposit request naming a BLS key resolves to compute_legacy_xmss_pubkey(key): an unregistered validator (exited at the fork) or a new validator exited at once; a top-up with the validator's new XMSS key fails the stored-key comparison. Operators add keys with addValidatorKeysETH (BaseModule.sol 111) and remove unused keys; Lido's Agent (proxy admin 0x3e40d73eb977dc6a537af587d48316fee66e9c8c) can upgrade the proxy (OssifiableProxy.sol 64). The module reports 22 vetted keys waiting to be deposited at the block.

### Checks

- eth_getCode at block 26,670,009: 1,777 bytes
- EIP-1967 implementation slot at block 26,670,009: 0x02befd784c6c382a021774472563671ae23980c0
- EIP-1967 admin slot at block 26,670,009: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c
- Sourcify/Blockscout/Routescan for 0xda5f930ce326eb5205085d66c72a4e79d60cb8c1: verified, name OssifiableProxy
- Sourcify/Blockscout/Routescan for 0x02befd784c6c382a021774472563671ae23980c0: verified, name CuratedModule
- value at block 26,670,009: 0.00 ETH + 0 priced tokens = $0
- getStakingModuleSummary() at block 26,670,009: 273 exited, 5,175 deposited, 22 depositable validators
- isTopUpAllocationEnabled(0) at block 26,670,009: true
- proxy__getAdmin() at block 26,670,009: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
