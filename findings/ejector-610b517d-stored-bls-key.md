---
id: ejector-610b517d-stored-bls-key
format: 2
title: Lido community module ejector cannot exit validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: Ejections of the module's validators stop at the fork; the gateway's role admin can let another ejector send them.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x610b517d380f287c239c93f8ef6ffbd567aa4ba5"
  name: "Ejector"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x610b517d380f287c239c93f8ef6ffbd567aa4ba5#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy an ejector that sends each validator's new key, and grant it the gateway's full-withdrawal role before the fork.
evidence_level: source
checks:
- id: voluntary-key
  source: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  file: src/Ejector.sol
  line: 71
  has: 'bytes memory pubkey = MODULE.getSigningKeys(nodeOperatorId, keyIndex, 1);'
  says: a voluntary ejection takes the 48-byte key the module stored
  for:
  - what
  - evidence-1
- id: voluntary-send
  source: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  file: src/Ejector.sol
  line: 81
  has: 'triggerableWithdrawalsGateway().triggerFullWithdrawals{ value: msg.value }('
  says: and sends it to Lido's withdrawals gateway
  for:
  - what
  - evidence-1
- id: bad-key
  source: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  file: src/Ejector.sol
  line: 106
  has: 'bytes memory pubkey = MODULE.getSigningKeys(nodeOperatorId, keyIndex, 1);'
  says: a bad-performer ejection takes the stored key the same way
  for:
  - what
  - evidence-1
- id: bad-send
  source: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  file: src/Ejector.sol
  line: 115
  has: 'triggerableWithdrawalsGateway().triggerFullWithdrawals{ value: msg.value }('
  says: and sends it to the gateway
  for:
  - what
- id: gateway-copies
  source: '0xdc00116a0d3e064427da2600449cfd2566b3037b'
  file: contracts/0.8.9/TriggerableWithdrawalsGateway.sol
  line: 183
  has: 'pubkeys[i] = validatorsData[i].pubkey;'
  says: the gateway passes each key on unchanged
  for:
  - what
  - evidence-2
- id: gateway-vault
  source: '0xdc00116a0d3e064427da2600449cfd2566b3037b'
  file: contracts/0.8.9/TriggerableWithdrawalsGateway.sol
  line: 186
  has: 'withdrawalVault.addWithdrawalRequests{value: totalFee}(pubkeys, new uint64[](requestsCount));'
  says: to the withdrawal vault, which files the EIP-7002 requests
  for:
  - what
  - evidence-2
- id: module
  call: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  fn: MODULE()(address)
  is: '0xda7de2ecddfccc6c3af10108db212acbbf9ea83f'
  says: the ejector serves this staking module
  for:
  - what
- id: module-type
  call: '0xda7de2ecddfccc6c3af10108db212acbbf9ea83f'
  fn: getType()(bytes32)
  is: '0x636f6d6d756e6974792d6f6e636861696e2d7631000000000000000000000000'
  says: the module's type is community-onchain-v1
  for:
  - what
- id: operators
  call: '0xda7de2ecddfccc6c3af10108db212acbbf9ea83f'
  fn: getNodeOperatorsCount()(uint256)
  is: 650
  says: the module has 650 node operators at the block
  for:
  - notes
- id: gateway-role
  call: '0xdc00116a0d3e064427da2600449cfd2566b3037b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x15fac8ba7fe8dd5344b88c1915452ce66976f270d1cd793c3b0ab579cecd33c0'
  - '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  is: true
  says: the gateway accepts full-withdrawal requests from this ejector today
  for:
  - what
  - justification
- id: gateway-admin
  call: '0xdc00116a0d3e064427da2600449cfd2566b3037b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: this address administers the gateway's roles
  for:
  - justification
  - action
- id: spec-withdrawal
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request
  says: under EIP-8530 the consensus layer ignores a withdrawal request that names a BLS key
  for:
  - evidence-3
- id: spec-fork
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md
  says: at the fork each validator takes its registered XMSS key, and each validator without a registration is exited
  for:
  - what
- id: team
  source: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  file: src/Ejector.sol
  line: 1
  has: Lido <info@lido.fi>
  says: the verified source names Lido as its author
  for:
  - project
- id: voluntary-gate
  source: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  file: src/Ejector.sol
  line: 46
  has: _onlyNodeOperatorOwner(nodeOperatorId);
  says: voluntaryEject is open to the node operator's owner
  for:
  - what
  - notes
- id: bad-gate
  source: '0x610b517d380f287c239c93f8ef6ffbd567aa4ba5'
  file: src/Ejector.sol
  line: 93
  has: onlyStrikes
  says: ejectBadPerformer is open to the strikes contract
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: voluntaryEject and ejectBadPerformer send the module's stored 48-byte key (Ejector 71, 106); the pq spec drops legacy-key withdrawal requests; the gateway admin can re-grant the role"
  claims: "e013fc5b855206d2dd67e534adb36ed5149f479bf2b977c88bfe7dca3901a11f"
related: []
---

## What happens

This ejector lets a node operator of a Lido community module exit its validators, and lets the strikes contract eject bad performers. It sends the module's stored 48-byte BLS key to Lido's gateway, which files an EIP-7002 request. After EIP-8530 the chain ignores requests that name a BLS key.

## Evidence

- The [ejector](https://etherscan.io/address/0x610b517d380f287c239c93f8ef6ffbd567aa4ba5#code) reads the key from the module's storage and sends it to Lido's withdrawals gateway.
- The [gateway](https://etherscan.io/address/0xdc00116a0d3e064427da2600449cfd2566b3037b#code) passes each key on unchanged to the withdrawal vault's EIP-7002 requests.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request) a withdrawal request that names a BLS key is dropped by the consensus layer.

## Reviewer notes

### Mechanism

voluntaryEject (line 41, the node operator's owner) and ejectBadPerformer (line 89, the strikes contract) read the validator's key with MODULE.getSigningKeys (lines 71, 106), the 48-byte BLS key stored at upload, and call triggerFullWithdrawals on the gateway the locator names (lines 81, 115, 124). The gateway copies each key (line 183) into withdrawalVault.addWithdrawalRequests (line 186). Under the pq fork every live validator holds its registered XMSS key, and process_withdrawal_request returns at once when the request's first 16 bytes are not zero, so every request built from a stored BLS key is dropped. The module keeps the BLS keys of deposited validators. The gateway's role admin (0x3e40d73eb977dc6a537af587d48316fee66e9c8c) can grant the role to an ejector that sends the new keys.

### Checks

- eth_getCode at block 26,660,000: 9,061 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x610b517d380f287c239c93f8ef6ffbd567aa4ba5: verified, name Ejector
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified sources of this ejector and of the gateway 0xdc00116a on Etherscan; the three module ejectors (0x610b517d, 0xe181a377, 0x2ee50088) share one source and differ in their immutables. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3679.
- 2026-12-19: #3734: confirmed by a second reader.
