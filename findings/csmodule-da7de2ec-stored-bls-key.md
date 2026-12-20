---
id: csmodule-da7de2ec-stored-bls-key
format: 2
title: Lido Community Staking Module cannot deposit validators after the fork
status: confirmed
severity: LOW
justification: "Deposits of stored keys stop at the fork; operators can add keys and Lido's Agent can upgrade the module."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xda7de2ecddfccc6c3af10108db212acbbf9ea83f"
  name: "CSModule"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda7de2ecddfccc6c3af10108db212acbbf9ea83f#code
  proxy_of: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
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
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/CSModule.sol
  line: 25
  has: "contract CSModule is ICSModule, BaseModule {"
  says: "the implementation is the CSModule contract"
  for: [name]
- id: deposit-path
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/CSModule.sol
  line: 100
  has: "function obtainDepositData("
  says: "the staking router takes the module's stored keys for each deposit"
  for: [what, evidence-1]
- id: queue-load
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/lib/DepositQueueOps.sol
  line: 304
  has: "SigningKeys.loadKeysSigs({"
  says: "deposits load the next unused keys from storage"
  for: [what, evidence-1]
- id: key-48
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/lib/SigningKeys.sol
  line: 16
  has: "uint64 internal constant PUBKEY_LENGTH = 48;"
  says: "stored signing keys are 48 bytes, the BLS key field"
  for: [what]
- id: topup-path
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/CSModule.sol
  line: 121
  has: "function allocateDeposits("
  says: "allocateDeposits is the top-up path"
  for: [what, notes]
- id: topup-verify
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/lib/SigningKeys.sol
  line: 194
  has: "function verifySigningKey(uint256 nodeOperatorId, uint256 keyIndex, bytes calldata key) internal view {"
  says: "a top-up key must equal the stored key at its index"
  for: [what, notes]
- id: add-keys
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/abstract/BaseModule.sol
  line: 111
  has: "function addValidatorKeysETH("
  says: "a node operator adds new validator keys"
  for: [action, justification]
- id: remove-keys
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
  file: src/CSModule.sol
  line: 180
  has: "function removeKeys("
  says: "a node operator manager removes unused keys"
  for: [action, justification]
- id: summary
  call: "0xda7de2ecddfccc6c3af10108db212acbbf9ea83f"
  fn: "getStakingModuleSummary()(uint256,uint256,uint256)"
  says: "1 vetted key is waiting to be deposited by the module"
  for: [what, evidence-2, notes]
  is: [3853, 27734, 1]
- id: topup-queue
  call: "0xda7de2ecddfccc6c3af10108db212acbbf9ea83f"
  fn: "getTopUpQueue()(bool,uint256,uint256,uint256)"
  says: "the top-up queue is not enabled at the block"
  for: [notes, what]
  is: [false, 0, 0, 0]
- id: proxy-admin
  call: "0xda7de2ecddfccc6c3af10108db212acbbf9ea83f"
  fn: "proxy__getAdmin()(address)"
  says: "Lido's Agent is the proxy admin"
  for: [admin, action, justification]
  is: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
- id: proxy-upgrade
  source: "0xda7de2ecddfccc6c3af10108db212acbbf9ea83f"
  file: src/lib/proxy/OssifiableProxy.sol
  line: 73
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
  source: "0x63992a86f009fcc796a8369feefb68880aef4e3a"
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
  claims: "e777ef9d44c13a8fa0f3b00e1b8fbe73b1657aa9576808ba1f3a49db2980bbd3"
related: []
---

## What happens

This Lido Community Staking module deposits only the 48-byte keys node operators stored in it, taking the next unused ones. At EIP-8530's fork every validator takes a new XMSS key or exits, so deposits of stored BLS keys create validators that exit at once.

## Evidence

- The [module](https://etherscan.io/address/0xda7de2ecddfccc6c3af10108db212acbbf9ea83f#code) deposits the 48-byte keys operators stored, taking the next unused ones.
- The [module](https://etherscan.io/address/0xda7de2ecddfccc6c3af10108db212acbbf9ea83f) reports 1 vetted key waiting to be deposited.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

obtainDepositData (CSModule.sol 100) calls DepositQueueOps.obtainDepositData (DepositQueueOps.sol 32), which takes the next keys from storage with SigningKeys.loadKeysSigs (DepositQueueOps.sol 304, SigningKeys.sol 145). allocateDeposits (121) and getKeysForTopUp (252) use the same stored keys with SigningKeys.verifySigningKey (194) for top-ups, but the top-up queue is not enabled at the block (getTopUpQueue returns false, 0, 0, 0). Under the pq fork a deposit request naming a BLS key resolves to compute_legacy_xmss_pubkey(key): an unregistered validator (exited at the fork) or a new validator exited at once, so the deposit funds no live validator. Operators add keys with addValidatorKeysETH (BaseModule.sol 111) and remove unused keys with removeKeys (CSModule.sol 180); Lido's Agent (proxy admin 0x3e40d73eb977dc6a537af587d48316fee66e9c8c) can upgrade the proxy (OssifiableProxy.sol 73). The module reports 1 vetted key waiting to be deposited at the block.

### Checks

- eth_getCode at block 26,670,009: 2,087 bytes
- EIP-1967 implementation slot at block 26,670,009: 0x63992a86f009fcc796a8369feefb68880aef4e3a
- EIP-1967 admin slot at block 26,670,009: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c
- Sourcify/Blockscout/Routescan for 0xda7de2ecddfccc6c3af10108db212acbbf9ea83f: verified, name OssifiableProxy
- Sourcify/Blockscout/Routescan for 0x63992a86f009fcc796a8369feefb68880aef4e3a: verified, name CSModule
- value at block 26,670,009: 0.00 ETH + 0 priced tokens = $0
- getStakingModuleSummary() at block 26,670,009: 3,853 exited, 27,734 deposited, 1 depositable validator
- getTopUpQueue() at block 26,670,009: enabled false, limit 0, length 0, head 0
- proxy__getAdmin() at block 26,670,009: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
