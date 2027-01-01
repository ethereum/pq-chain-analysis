---
id: nodeoperatorsregistry-55032650-stored-bls-key
format: 2
title: Lido curated module cannot deposit validators after the post-quantum fork
status: confirmed
severity: LOW
justification: Deposits of the module's unused keys stop at the fork; operators can replace them and Lido's DAO sets the limit.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x55032650b14df07b85bf18a3a3ec8e0af2e028d5"
  name: "NodeOperatorsRegistry"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55032650b14df07b85bf18a3a3ec8e0af2e028d5#code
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
action: Before the fork, remove the module's unused BLS keys and add each validator's new key; Lido's DAO sets the staking limit.
evidence_level: source
checks:
- id: impl-name
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 30
  has: 'contract NodeOperatorsRegistry is AragonApp, Versioned {'
  says: the implementation is the NodeOperatorsRegistry contract
  for:
  - name
- id: proxy-impl
  call: '0x55032650b14df07b85bf18a3a3ec8e0af2e028d5'
  fn: implementation()(address)
  is: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  says: the proxy delegates to this NodeOperatorsRegistry implementation
  for:
  - proxy_of
  - what
- id: copy-ae7b191a
  call: '0xae7b191a31f627b4eb1d4dac64eab9976995b433'
  fn: implementation()(address)
  is: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  says: the second proxy delegates to the same NodeOperatorsRegistry implementation at the block
  for:
  - notes
- id: copy-ae7b191a-code
  code: '0xae7b191a31f627b4eb1d4dac64eab9976995b433'
  is: contract
  bytes: 1035
  says: the second proxy runs the same 1,035-byte AppProxyUpgradeable code at the block
  for:
  - notes
- id: proxy-kernel
  call: '0x55032650b14df07b85bf18a3a3ec8e0af2e028d5'
  fn: kernel()(address)
  is: '0xb8ffc3cd6e7cf5a098a1c92f48009765b24088dc'
  says: the proxy reads its implementation from Lido's Aragon kernel
  for:
  - upgradeable
  - justification
- id: proxy-upgrade
  source: '0x55032650b14df07b85bf18a3a3ec8e0af2e028d5'
  file: AppProxyUpgradeable.sol
  lines:
  - 974
  - 975
  has: 'function implementation() public view returns (address) { return getAppBase(appId());'
  says: the proxy's implementation is the app base its kernel returns
  for:
  - upgradeable
  - justification
  - action
- id: deposit-path
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 697
  has: 'function obtainDepositData('
  says: the staking router takes the module's stored keys for each deposit
  for:
  - what
  - evidence-1
- id: load-stored
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 850
  has: 'SIGNING_KEYS_MAPPING_NAME.loadKeysSigs('
  says: each deposit loads the next unused keys from storage
  for:
  - what
  - evidence-1
- id: key-48
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/lib/SigningKeys.sol
  line: 17
  has: 'uint64 internal constant PUBKEY_LENGTH = 48;'
  says: stored signing keys are 48 bytes, the BLS key field
  for:
  - what
- id: add-keys
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 964
  has: 'function addSigningKeys(uint256 _nodeOperatorId, uint256 _keysCount, bytes _publicKeys, bytes _signatures) external {'
  says: a node operator manager adds new signing keys
  for:
  - action
  - justification
  - evidence-1
- id: remove-unused
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 1018
  has: 'function removeSigningKeys(uint256 _nodeOperatorId, uint256 _fromIndex, uint256 _keysCount) external {'
  says: a node operator manager removes unused keys
  for:
  - action
  - justification
  - evidence-1
- id: only-unused
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  lines:
  - 1171
  - 1174
  has: '_fromIndex >= signingKeysStats.get(TOTAL_DEPOSITED_KEYS_COUNT_OFFSET) && _fromIndex.add(_keysCount) <= totalSigningKeysCount'
  says: only keys not yet deposited can be removed
  for:
  - action
  - justification
- id: staking-limit
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 384
  has: 'function setNodeOperatorStakingLimit(uint256 _nodeOperatorId, uint64 _vettedSigningKeysCount) external {'
  says: a role holder vets the number of keys the module may deposit
  for:
  - action
  - justification
  - notes
- id: summary
  call: '0x55032650b14df07b85bf18a3a3ec8e0af2e028d5'
  fn: getStakingModuleSummary()(uint256,uint256,uint256)
  is:
  - 345888
  - 459720
  - 15917
  says: 15,917 vetted keys are waiting to be deposited by the module
  for:
  - what
  - evidence-2
  - notes
- id: spec-fork
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md
  says: at the fork each validator takes its registered XMSS key, and one without a registration is exited
  for:
  - what
  - evidence-3
- id: spec-deposit
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit
  says: a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once
  for:
  - what
  - evidence-3
- id: project
  source: '0x6828b023e737f96b168acd0b5c6351971a4f81ae'
  file: contracts/0.4.24/nos/NodeOperatorsRegistry.sol
  line: 1
  has: 'SPDX-FileCopyrightText: 2025 Lido'
  says: the verified source names Lido as its author
  for:
  - project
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
  claims: "9aeba14031c9b977d152bc8c1d73f99babea5e3050dec2f33e864cbddca1fa9d"
related: []
---

## What happens

This Lido staking module deposits only the 48-byte keys node operators stored in it, taking the next unused ones. At EIP-8530's fork every validator takes a new XMSS key or exits, so a deposit of a stored BLS key creates a validator that exits at once.

## Evidence

- The [module](https://etherscan.io/address/0x55032650b14df07b85bf18a3a3ec8e0af2e028d5#code) deposits only the 48-byte keys its operators stored, taking the next unused ones; operators can remove unused keys and add new ones.
- The [module](https://etherscan.io/address/0x55032650b14df07b85bf18a3a3ec8e0af2e028d5) reports 15,917 vetted keys waiting to be deposited.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

obtainDepositData (NodeOperatorsRegistry.sol 697) allocates deposits across node operators and _loadAllocatedSigningKeys (821) loads the keys at depositedSigningKeysCount from storage with SigningKeys.loadKeysSigs (line 850), which returns the 48-byte pubkeys and their 96-byte deposit signatures to the staking router. A deposit request naming a BLS key resolves under the pq spec to compute_legacy_xmss_pubkey(key): the existing unregistered validator (exited at the fork) or a new validator exited at once, so the deposit funds no live validator; the ETH returns to the module's withdrawal credentials after the exit delay. Operators add keys with addSigningKeys (964) and remove only keys not yet deposited with removeSigningKeys (1018, 1171-1174); setNodeOperatorStakingLimit (384) vets the count, so replacing the unused keys and vetting them resumes deposits. The module sits behind Lido's Aragon AppProxyUpgradeable, whose implementation is the app base in Lido's kernel (kernel() 0xb8FFC3Cd6e7Cf5a098A1c92F48009765B24088Dc); Lido's DAO controls that base and can also upgrade the module. The module reports 15,917 vetted keys waiting to be deposited at the block; keys stored before the fork are BLS keys.

### Checks

- eth_getCode at block 26,670,009: 1,035 bytes
- implementation() at block 26,670,009: 0x6828b023e737f96b168acd0b5c6351971a4f81ae; kernel() 0xb8ffc3cd6e7cf5a098a1c92f48009765b24088dc
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,670,009: no answer
- Sourcify/Blockscout/Routescan for 0x55032650b14df07b85bf18a3a3ec8e0af2e028d5: verified, name AppProxyUpgradeable
- Sourcify/Blockscout/Routescan for 0x6828b023e737f96b168acd0b5c6351971a4f81ae: verified, name NodeOperatorsRegistry
- value at block 26,670,009: 0.00 ETH + 1 priced token = $0
- getStakingModuleSummary() at block 26,670,009: 345,888 exited, 459,720 deposited, 15,917 depositable validators
- copies: 2 proxies, 0x55032650b14df07b85bf18a3a3ec8e0af2e028d5 and 0xae7b191a31f627b4eb1d4dac64eab9976995b433, both run the 1,035-byte AppProxyUpgradeable code and read implementation 0x6828b023e737f96b168acd0b5c6351971a4f81ae from Lido's kernel at block 26,670,009
- Read the verified source on Etherscan and the pq specs at consensus-specs 901d0903.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
- 2026-12-20: copies settled to 2: the second proxy 0xae7b191a31f627b4eb1d4dac64eab9976995b433 reads implementation 0x6828b023e737f96b168acd0b5c6351971a4f81ae and runs the same 1,035-byte proxy code at the block, backed by its checks.
