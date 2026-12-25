---
id: verifier-2c76710b-bls-validator-format
format: 2
title: "New 0x02 CSM verifier rejects validator proofs once keys turn post-quantum"
status: confirmed
severity: LOW
justification: "Slashing and withdrawal reports stop at the fork; Lido's Agent can grant the role to a fixed verifier."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-24
block: 26703000
contract:
  address: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  name: "Verifier"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2c76710bf900286623e4fca9eae6ca585bd4cf54#code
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
action: "Deploy a verifier for the nine-field validator record that matches validators by their new keys, and grant it VERIFIER_ROLE."
evidence_level: source
checks:
- id: "eight-leaves"
  source: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  file: "src/lib/SSZ.sol"
  line: 45
  has: "bytes32[8] memory nodes = ["
  says: "the validator record is rebuilt from eight leaves"
  for:
  - what
  - evidence-1
- id: "bls-key"
  source: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  file: "src/lib/SSZ.sol"
  line: 35
  has: "mcopy(0x00, add(offset, 32), 48)"
  says: "the public key leaf is hashed from a 48-byte BLS key"
  for:
  - what
  - evidence-1
- id: "stored-key"
  source: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  file: "src/Verifier.sol"
  line: 139
  has: "if (keccak256(pubkey) != keccak256(data.validator.object.pubkey)) revert InvalidPublicKey();"
  says: "the proven key must equal the signing key the module stored"
  for:
  - what
  - evidence-2
- id: "beacon-roots"
  source: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  file: "src/Verifier.sol"
  line: 24
  has: "address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;"
  says: "proofs are checked against EIP-4788 beacon block roots"
  for:
  - what
- id: "project"
  source: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  file: "src/Verifier.sol"
  line: 1
  has: "SPDX-FileCopyrightText: 2026 Lido"
  says: "the source carries Lido's copyright"
  for:
  - project
- id: "module"
  call: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  fn: "MODULE()(address)"
  is: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  says: "the verifier reports to this staking module"
  for:
  - what
- id: "wc"
  call: "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  fn: "WITHDRAWAL_CREDENTIALS()(bytes32)"
  is: "0x020000000000000000000000b9d7934878b5fb9610b3fe8a5e441e8fad7e293f"
  says: "the verifier checks the validator's withdrawal credentials against this value"
  for:
  - notes
- id: "new-role"
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09"
  - "0x2c76710bf900286623e4fca9eae6ca585bd4cf54"
  is: false
  says: "the module has not granted VERIFIER_ROLE to this verifier"
  for:
  - what
  - justification
- id: "old-role"
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09"
  - "0x69b4c32a43565e768794d41b4a265f86de61b861"
  is: true
  says: "the module still trusts the old verifier"
  for:
  - what
  - justification
- id: "role-member"
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args:
  - "0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09"
  - 0
  is: "0x69b4c32a43565e768794d41b4a265f86de61b861"
  says: "the old verifier is the only member of VERIFIER_ROLE"
  for:
  - notes
- id: "role-count"
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args:
  - "0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09"
  is: 1
  says: "only one verifier holds the role"
  for:
  - notes
- id: "report-role"
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0xb169cb0459e6d91326174ff566a2fcc3c7bb31ef3d4d83bec1d5679c611ab094"
  - "0x69b4c32a43565e768794d41b4a265f86de61b861"
  is: true
  says: "the old verifier holds the report role"
  for:
  - notes
- id: "admin"
  call: "0x792cd25e4ae3578375031fb55e048e163a804f7b"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  is: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
  says: "Lido's Agent holds the module's admin role, which grants VERIFIER_ROLE"
  for:
  - justification
  - action
- id: "eip8530"
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator"
  says: "the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields"
  for:
  - evidence-3

sources:
- who: "skylenet:T-01a2aa51-4d14-77f4-b96d-ad6528d6bec9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run on the node and the verified source read here: eight leaves, 48-byte key, stored-key match at 139, 173, 211, 362; role still with the old verifier, Agent grants it."
  claims: "b6a6452dc22fd82970a202e98249ef273975f7b65ceeb5607c11929a21dc0307"
related: []
---

## What happens

This new Lido CSM verifier proves validator slashing, withdrawal and balance reports against beacon block roots. It rebuilds each validator as eight fields with a 48-byte key and compares that key with the module's stored signing key. EIP-8530 changes the record and the key, so every proof fails.

## Evidence

- The [verifier](https://etherscan.io/address/0x2c76710bf900286623e4fca9eae6ca585bd4cf54#code) rebuilds a validator from eight leaves, the first hashed from a 48-byte BLS key.
- The [verifier](https://etherscan.io/address/0x2c76710bf900286623e4fca9eae6ca585bd4cf54#code) requires the proven key to equal the signing key the module stored.
- Under [EIP-8530](https://github.com/ethereum/EIPs/blob/94433ac718cc93de3a0cc1ce674c019ccd4d1d5f/EIPS/eip-8530.md) a validator holds a 32-byte XMSS key and a new second field, and every key changes.

## Reviewer notes

### Mechanism

The v2 verifier for the 0x02 Community Staking module (0x792cd25e) checks slashing, withdrawal and balance reports. Each process function reads the beacon block root from EIP-4788 (Verifier.sol line 24), proves the validator against SSZ.hashTreeRoot(Validator) (SSZ.sol lines 29-58: eight leaves, a 48-byte key copied at line 35 and hashed at line 39), and compares the proven key with MODULE.getSigningKeys at lines 139, 173, 211 and 362. Under the pq feature the Validator container has pubkey: XMSSPubkey (Bytes32) and vrf_root second, nine fields, and every validator takes its registered XMSS key or a hash of its BLS key; both the leaf and the key comparison then fail. The new code understands the Gloas state layout (GIndices.sol), but the record it rebuilds is still eight fields. This verifier is staged: the module still grants VERIFIER_ROLE and REPORT_REGULAR_WITHDRAWN_VALIDATORS_ROLE only to the old verifier (0x69b4c32a); Lido's Agent holds DEFAULT_ADMIN_ROLE and can grant the role to a fixed verifier. XATU traces show only five setup calls around its creation. Value 0.

### Checks

- eth_getCode at block 26,703,000: 13,435 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgrade selector
- owner() and admin() at block 26,703,000: no answer
- Sourcify for 0x2c76710bf900286623e4fca9eae6ca585bd4cf54: verified, name Verifier
- value at block 26,703,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify; module roles read at block 26,703,000. XATU traces show 5 calls, all setup, from block 26,692,974 to 26,692,978.
- Found from the scan of creations in blocks 26,439,000 to 26,703,337 for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26703000.
- 2026-12-25: judgment written for issue #5215.
- 2026-12-25: confirmed for issue #5245; the proof path and the way to replace the contract re-read in the verified source and on chain.
