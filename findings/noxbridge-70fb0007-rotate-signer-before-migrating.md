---
id: noxbridge-70fb0007-rotate-signer-before-migrating
format: 2
title: Validator accounts must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Validators are replaced by a function that needs the admin role, so this is a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70fb00075879e7d9d87ea5536c6c374cc2d14435'
  name: NOXBridge
  code: verified
  code_url: https://etherscan.io/address/0x5825e681ab48c7f56d7c4f1cd1590000dbb16956#code
  proxy_of: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  line: 343
  has: return ecrecover(ethSignedHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  line: 259
  has: if (!hasRole(VALIDATOR_ROLE, signer)) continue;
  says: a recovered account counts only if it holds the validator role
  for:
  - evidence-1
  - what
- id: min
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  line: 27
  has: MIN_CONFIRMATIONS = 3;
  says: the confirmation count needed is 3
  for:
  - what
- id: release
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  lines:
  - 267
  - 272
  has: tx_.status = BridgeStatus.COMPLETED;
  says: at the confirmation count the transfer is completed
  for:
  - what
- id: fn
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  line: 226
  has: function bridgeFromCell(
  says: the function named bridgeFromCell is declared here
  for:
  - evidence-1
- id: guard
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  line: 232
  has: ) external nonReentrant whenNotPaused {
  says: the function carries the pause guard
  for:
  - what
- id: paused
  call: '0x70fb00075879e7d9d87ea5536c6c374cc2d14435'
  fn: paused()(bool)
  is: false
  says: the pause flag reads false
  for:
  - what
- id: add
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  line: 434
  has: function addValidator(address validator) external onlyRole(ADMIN_ROLE) {
  says: addValidator needs the admin role
  for:
  - evidence-2
  - justification
- id: remove
  source: '0x5825e681ab48c7f56d7c4f1cd1590000dbb16956'
  file: contracts/launchpad/multichain/NOXBridge.sol
  line: 439
  has: function removeValidator(address validator) external onlyRole(ADMIN_ROLE) {
  says: removeValidator needs the admin role
  for:
  - evidence-2
  - justification
- id: grant
  logs: '0x70fb00075879e7d9d87ea5536c6c374cc2d14435'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  from: 24837115
  to: 24837115
  has: a12ecf0cdfc9d53ffafbdef43696ce615e662b33
  says: the validator role was granted to the account in block 24837115
  for:
  - what
- id: role
  call: '0x70fb00075879e7d9d87ea5536c6c374cc2d14435'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xa12ecf0cdfc9d53ffafbdef43696ce615e662b33'
  is: true
  says: that account still holds the validator role at the block
  for:
  - what
- id: holdcode
  code: '0xa12ecf0cdfc9d53ffafbdef43696ce615e662b33'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: that account holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x70fb0007, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Validators are replaced by a function that needs the admin role, so this
    is a notice. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover (NOXBridge.sol:343), hasRole filter (259), MIN_CONFIRMATIONS 3 (27, 267-272), admin-only add/remove (434, 439), paused() false, delegated validator read."
  claims: "81e9c54426f9dbbeed89cbc5473d196da1cbcc8bccf9dd2cdd84c39d6113e54b"
related: []
---

## What happens

Validators are accounts holding a role, and each signature is recovered with ecrecover. Three counted confirmations complete a transfer while the pause flag reads false. One account holding the validator role at the block holds an EIP-7702 delegation.

## Evidence

- [bridgeFromCell](https://etherscan.io/address/0x5825e681ab48c7f56d7c4f1cd1590000dbb16956#code) counts a recovered signer only if it holds the validator role.
- [addValidator](https://etherscan.io/address/0x5825e681ab48c7f56d7c4f1cd1590000dbb16956#code) and removeValidator need the admin role.

## Reviewer notes

### Mechanism

recover: the signature is recovered with ecrecover. count: a recovered account counts only if it holds the validator role. min and release: three counted confirmations complete a transfer. add and remove: the admin role changes validators. grant, role, holdcode: the account that holds the validator role at the block has an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: paused and guard: the pause flag reads false and the function has the pause guard; the validator list is not read in full here.

### Questions

- Who holds ADMIN_ROLE, and so who can call addValidator/removeValidator, is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
