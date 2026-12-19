---
id: verifier-69b4c32a-bls-validator-format
format: 2
title: Second CSM verifier rejects every validator proof once keys turn post-quantum
status: confirmed
severity: LOW
justification: 'Withdrawal and slashing reports stop at the fork; Lido''s Agent can grant the role to a fixed verifier.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x69b4c32a43565e768794d41b4a265f86de61b861"
  name: "Verifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69b4c32a43565e768794d41b4a265f86de61b861#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a verifier for the nine-field validator record that matches validators by their new keys, and grant it VERIFIER_ROLE.
evidence_level: source
checks:
- id: eight-leaves
  source: '0x69b4c32a43565e768794d41b4a265f86de61b861'
  file: src/lib/SSZ.sol
  line: 83
  has: bytes32[8] memory nodes = [
  says: the validator record is rebuilt from eight leaves
  for:
  - what
  - evidence-1
- id: bls-key
  source: '0x69b4c32a43565e768794d41b4a265f86de61b861'
  file: src/lib/SSZ.sol
  line: 73
  has: mcopy(0x00, add(offset, 32), 48)
  says: the public key leaf is hashed from a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: stored-key
  source: '0x69b4c32a43565e768794d41b4a265f86de61b861'
  file: src/Verifier.sol
  line: 181
  has: if (keccak256(pubkey) != keccak256(data.validator.object.pubkey)) revert InvalidPublicKey();
  says: the proven key must equal the signing key the module stored
  for:
  - what
  - evidence-2
- id: beacon-roots
  source: '0x69b4c32a43565e768794d41b4a265f86de61b861'
  file: src/Verifier.sol
  line: 37
  has: address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: proofs are checked against EIP-4788 beacon block roots
  for:
  - what
- id: module
  call: '0x69b4c32a43565e768794d41b4a265f86de61b861'
  fn: MODULE()(address)
  is: '0x792cd25e4ae3578375031fb55e048e163a804f7b'
  says: the verifier reports to this staking module
  for:
  - what
- id: module-type
  call: '0x792cd25e4ae3578375031fb55e048e163a804f7b'
  fn: getType()(bytes32)
  is: '0x636f6d6d756e6974792d6f6e636861696e2d7631000000000000000000000000'
  says: the module is a Lido community staking module (community-onchain-v1)
  for:
  - what
- id: role
  call: '0x792cd25e4ae3578375031fb55e048e163a804f7b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09'
  - '0x69b4c32a43565e768794d41b4a265f86de61b861'
  is: true
  says: the module trusts this verifier today
  for:
  - what
  - justification
- id: admin
  call: '0x792cd25e4ae3578375031fb55e048e163a804f7b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: 'Lido''s Agent holds the module''s admin role, which grants VERIFIER_ROLE'
  for:
  - justification
  - action
- id: regular-withdrawals-role
  call: '0x792cd25e4ae3578375031fb55e048e163a804f7b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb169cb0459e6d91326174ff566a2fcc3c7bb31ef3d4d83bec1d5679c611ab094'
  - '0x69b4c32a43565e768794d41b4a265f86de61b861'
  is: true
  says: the verifier holds REPORT_REGULAR_WITHDRAWN_VALIDATORS_ROLE
  for:
  - notes
- id: regular-withdrawals-only
  call: '0x792cd25e4ae3578375031fb55e048e163a804f7b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb169cb0459e6d91326174ff566a2fcc3c7bb31ef3d4d83bec1d5679c611ab094'
  is: 1
  says: and nobody else does
  for:
  - notes
- id: operators
  call: '0x792cd25e4ae3578375031fb55e048e163a804f7b'
  fn: getNodeOperatorsCount()(uint256)
  is: 33
  says: the module has 33 node operators at the block
  for:
  - notes
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e7b-2be0-72dd-9716-1233215a3dcb, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the verified source rebuilds the validator as eight leaves with a 48-byte key copy and refuses a proven key that differs from the module's stored signing key; the module reads as community-onchain-v1 with this verifier holding its VERIFIER_ROLE and its sole REPORT_REGULAR_WITHDRAWN_VALIDATORS_ROLE; the pinned pq spec gives the Validator a 32-byte XMSS pubkey, a vrf_root second field and nine fields, so both the leaf and the stored-key comparison fail after the fork. No other card covers this address."
  claims: "d002b2f6c1ce00d0ab16f878469ee9d863c8f6a16a73d3091a5218ec4cee8586"
related: []
---

## What happens

This contract proves validator withdrawals, slashings and balances for a second Lido community staking module. It rebuilds each validator as eight fields with a 48-byte BLS key and requires the key the module stored. After EIP-8530 each validator has nine fields and a new key, so every proof fails.

## Evidence

- The [verifier](https://etherscan.io/address/0x69b4c32a43565e768794d41b4a265f86de61b861#code) rebuilds a validator from eight leaves, the first hashed from a 48-byte BLS key.
- The [verifier](https://etherscan.io/address/0x69b4c32a43565e768794d41b4a265f86de61b861#code) rejects a proof whose key differs from the signing key the module stored.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, and every validator takes a new key at the fork.

## Reviewer notes

### Mechanism

The same verifier code as the first community module's verifier, wired to module 0x792cd25e (type community-onchain-v1, 33 node operators at the block). Every process function reads the parent block root from EIP-4788 (BEACON_ROOTS, line 37), compares the proven key with MODULE.getSigningKeys (lines 152-154, 179-181, 217-219), and verifies the validator leaf from SSZ.hashTreeRoot(Validator), which copies a 48-byte key (line 73) and merkleises eight nodes (line 83). The pq feature's Validator container has pubkey: XMSSPubkey (Bytes32) and vrf_root second, nine fields, and every validator takes its registered XMSS key or a hash of its BLS key at the fork. Both the leaf and the key comparison then fail for every validator the module stored. The gindex of validators[0] is a constructor value (PREV/CURR with a pivot slot), which covers a state layout change but not the record format. This verifier is the only holder of the module's REPORT_REGULAR_WITHDRAWN_VALIDATORS_ROLE, so regular withdrawals go unreported until Lido's Agent, the module's admin, grants the roles to a fixed verifier.

### Checks

- eth_getCode at block 26,660,000: 13,508 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x69b4c32a43565e768794d41b4a265f86de61b861: verified, name Verifier
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Etherscan. The module's roles, type and admin read at block 26,660,000. The four older CSVerifier deployments of the first module (0x0c345dfa, 0x3dfc50f2, 0xec6cc185, 0xdc5fe178) no longer hold its VERIFIER_ROLE; 0xc392f457 (same code) no longer holds it on its module 0xda5f930c.
- Found from the scan for code that pushes the beacon-roots address and from XATU traces: this address called it until block 26,651,045. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3678.
- 2026-12-19: confirmed for issue #3699; every check re-read at block 26,660,000, the proof paths re-read in the verified source. The same verifier code as the confirmed first-module card 0xfce7ab83, with fresh state.
