---
id: nodeoperatorsregistry-ae7b191a-stored-bls-key
format: 2
title: Lido SimpleDVT module would deposit stored BLS keys after the fork; none vetted
status: confirmed
severity: LOW
justification: "No vetted key waits, so nothing deposits with nobody acting; unused keys can be replaced before a role holder vets them."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xae7b191a31f627b4eb1d4dac64eab9976995b433"
  name: "NodeOperatorsRegistry"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xae7b191a31f627b4eb1d4dac64eab9976995b433#code
  proxy_of: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  copies: 2
  family: "0x125bca109785e7910597ce9cd368ae9ba26d62b245adaecce6a84a6934df9e4b"
  upgradeable: "yes"
  admin: 
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before vetting keys after the fork, remove the unused BLS keys and add each validator's new key."
evidence_level: source
checks:
- id: impl-name
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 30
  has: "contract NodeOperatorsRegistry is AragonApp, Versioned {"
  says: "the implementation is the NodeOperatorsRegistry contract"
  for: [name]
- id: proxy-impl
  call: "0xae7b191a31f627b4eb1d4dac64eab9976995b433"
  fn: "implementation()(address)"
  says: "the proxy delegates to this NodeOperatorsRegistry implementation"
  for: [proxy_of, what]
  is: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
- id: copy-55032650
  call: "0x55032650b14df07b85bf18a3a3ec8e0af2e028d5"
  fn: "implementation()(address)"
  says: "the other proxy delegates to the same NodeOperatorsRegistry implementation at the block"
  for: [notes]
  is: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
- id: copy-55032650-code
  code: "0x55032650b14df07b85bf18a3a3ec8e0af2e028d5"
  is: contract
  bytes: 1035
  says: "the other proxy runs the same 1,035-byte AppProxyUpgradeable code at the block"
  for: [notes]
- id: proxy-kernel
  call: "0xae7b191a31f627b4eb1d4dac64eab9976995b433"
  fn: "kernel()(address)"
  says: "the proxy reads its implementation from Lido's Aragon kernel"
  for: [upgradeable, justification]
  is: "0xb8ffc3cd6e7cf5a098a1c92f48009765b24088dc"
- id: proxy-upgrade
  source: "0xae7b191a31f627b4eb1d4dac64eab9976995b433"
  file: AppProxyUpgradeable.sol
  lines: [382, 383]
  has: "function implementation() public view returns (address) { return getAppBase(appId());"
  says: "the proxy's implementation is the app base its kernel returns"
  for: [upgradeable, justification, action]
- id: deposit-path
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 697
  has: "function obtainDepositData("
  says: "the staking router takes the module's stored keys for each deposit"
  for: [what, evidence-1]
- id: load-stored
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 850
  has: "SIGNING_KEYS_MAPPING_NAME.loadKeysSigs("
  says: "each deposit loads the next unused keys from storage"
  for: [what, evidence-1]
- id: key-48
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/lib/SigningKeys.sol
  line: 17
  has: "uint64 internal constant PUBKEY_LENGTH = 48;"
  says: "stored signing keys are 48 bytes, the BLS key field"
  for: [what]
- id: add-keys
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 964
  has: "function addSigningKeys(uint256 _nodeOperatorId, uint256 _keysCount, bytes _publicKeys, bytes _signatures) external {"
  says: "a node operator manager adds new signing keys"
  for: [action, justification]
- id: remove-unused
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 1018
  has: "function removeSigningKeys(uint256 _nodeOperatorId, uint256 _fromIndex, uint256 _keysCount) external {"
  says: "a node operator manager removes unused keys"
  for: [action, justification]
- id: only-unused
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  lines: [1171, 1174]
  has: "_fromIndex >= signingKeysStats.get(TOTAL_DEPOSITED_KEYS_COUNT_OFFSET) && _fromIndex.add(_keysCount) <= totalSigningKeysCount"
  says: "only keys not yet deposited can be removed"
  for: [action, justification]
- id: staking-limit
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 384
  has: "function setNodeOperatorStakingLimit(uint256 _nodeOperatorId, uint64 _vettedSigningKeysCount) external {"
  says: "a role holder vets the number of keys the module may deposit"
  for: [action, justification, notes]
- id: summary
  call: "0xae7b191a31f627b4eb1d4dac64eab9976995b433"
  fn: "getStakingModuleSummary()(uint256,uint256,uint256)"
  says: "7,079 exited, 12,079 deposited and no vetted key waits for deposit"
  for: [what, evidence-2, notes]
  is: [7079, 12079, 0]
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: project
  source: "0x6828b023e737f96b168acd0b5c6351971a4f81ae"
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 1
  has: "SPDX-FileCopyrightText: 2025 Lido"
  says: "the verified source names Lido as its author"
  for: [project]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposits load stored keys (697, 821-850); getStakingModuleSummary shows 0 depositable, so dormant until a role holder vets keys (384); unused keys can be replaced: LOW"
  claims: "225b20588250d53272133faf9ab0b92efef54fb80dce467418c7bd75c3946c88"
related: []
---

## What happens

This Lido SimpleDVT module deposits only the 48-byte keys its operators stored. After EIP-8530's fork a deposit of a stored BLS key makes a validator that exits at once. No vetted key waits to be deposited, so the path is dormant until a role holder vets more keys.

## Evidence

- The [module](https://etherscan.io/address/0xae7b191a31f627b4eb1d4dac64eab9976995b433#code) deposits only the 48-byte keys its operators stored, taking the next unused ones.
- The [module](https://etherscan.io/address/0xae7b191a31f627b4eb1d4dac64eab9976995b433) reports 7,079 exited validators and no vetted key waiting to be deposited.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

obtainDepositData (NodeOperatorsRegistry.sol 697) allocates deposits across node operators and _loadAllocatedSigningKeys (821) loads the keys at depositedSigningKeysCount from storage with SigningKeys.loadKeysSigs (line 850), which returns the 48-byte pubkeys and their 96-byte deposit signatures to the staking router. Under the pq fork a deposit request naming a BLS key resolves to compute_legacy_xmss_pubkey(key): an unregistered validator (exited at the fork) or a new validator exited at once, so the deposit funds no live validator. Operators add keys with addSigningKeys (964) and remove only keys not yet deposited with removeSigningKeys (1018, 1171-1174); setNodeOperatorStakingLimit (384) vets the count, so replacing unused keys and vetting them resumes deposits. The module sits behind Lido's Aragon AppProxyUpgradeable, whose implementation is the app base in Lido's kernel (implementation() 0x6828b023e737f96b168acd0b5c6351971a4f81ae); Lido's DAO controls that base. The module reports 7,079 exited, 12,079 deposited and 0 depositable validators at the block, so with nobody acting no deposit happens: the path is dormant. It reopens when a role holder raises a staking limit (line 384); keys stored before the fork are BLS keys, so the unused ones must be replaced first.

### Checks

- eth_getCode at block 26,670,009: 1,035 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,670,009: no answer
- Sourcify/Blockscout/Routescan for 0xae7b191a31f627b4eb1d4dac64eab9976995b433: verified, name AppProxyUpgradeable
- value at block 26,670,009: 0.00 ETH + 1 priced token = $0
- implementation() at block 26,670,009: 0x6828b023e737f96b168acd0b5c6351971a4f81ae; kernel() 0xb8ffc3cd6e7cf5a098a1c92f48009765b24088dc
- getStakingModuleSummary() at block 26,670,009: 7,079 exited, 12,079 deposited, 0 depositable validators
- copies: 2 proxies, 0xae7b191a31f627b4eb1d4dac64eab9976995b433 and 0x55032650b14df07b85bf18a3a3ec8e0af2e028d5, both run the 1,035-byte AppProxyUpgradeable code and read implementation 0x6828b023e737f96b168acd0b5c6351971a4f81ae from Lido's kernel at block 26,670,009

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: #3950: second reader; facts hold, a question added on what stops with no vetted key left.
- 2026-12-20: copies settled to 2: the other proxy 0x55032650b14df07b85bf18a3a3ec8e0af2e028d5 reads implementation 0x6828b023e737f96b168acd0b5c6351971a4f81ae and runs the same 1,035-byte proxy code at the block, backed by its checks.
- 2026-12-21: #3983: the question answered (no vetted key waits; dormant).
