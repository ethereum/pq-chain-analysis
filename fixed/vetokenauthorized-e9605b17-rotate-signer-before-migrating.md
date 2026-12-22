---
id: vetokenauthorized-e9605b17-rotate-signer-before-migrating
format: 2
title: Lock validators must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the admin can then replace that validator or lower the
  threshold.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  name: VeTokenAuthorized
  code: verified
  code_url: https://etherscan.io/address/0xe9605b179259c73eb7f09d74c166d34b5934d66f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4105fe9e6fb0b63c939b395c712713f34b783130'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator with removeValidator and addValidator before that validator's account moves to real
  code.
evidence_level: source
checks:
- id: recover1
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  lines:
  - 325
  - 340
  has: ) == validator;
  says: the ECDSA-recovered address must equal the stored validator, after deadline and reuse checks
  for:
  - evidence-1
  - what
- id: recover2
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  lines:
  - 351
  - 365
  has: ECDSA.recover(
  says: the second variant recovers with ECDSA too
  for:
  - what
- id: recover3
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  lines:
  - 375
  - 388
  has: ECDSA.recover(
  says: the withdraw variant recovers with ECDSA too
  for:
  - justification
  - what
- id: quorum
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  line: 84
  has: require(validSignaturesCount >= validationTreshold, "not enough valid signatures");
  says: the number of valid validator signatures must reach the threshold
  for:
  - evidence-1
  - what
- id: wd-guard
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  lines:
  - 258
  - 295
  has: revert("restricted");
  says: withdraw goes through onlyAuthorized and the unsigned versions revert
  for:
  - what
- id: add
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  lines:
  - 153
  - 157
  has: function addValidator(address _account) external onlyAdmin {
  says: the admin adds a validator
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  lines:
  - 163
  - 167
  has: validators.remove(_account);
  says: the admin removes a validator
  for:
  - action
  - evidence-2
  - justification
- id: thresh-set
  source: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  file: contracts/VeTokenAuthorized.sol
  lines:
  - 143
  - 147
  has: function setTreshold(uint256 _newTreshold) external onlyAdmin {
  says: the admin sets the threshold, down to zero
  for:
  - evidence-2
  - justification
- id: validators
  call: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  fn: getValidatorsCount()(uint256)
  is: 3
  says: three validators are stored
  for:
  - what
- id: thresh
  call: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  fn: validationTreshold()(uint256)
  is: 2
  says: two valid signatures are required
  for:
  - what
- id: paused
  call: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: admin
  call: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  fn: admin()(address)
  is: '0x4105fe9e6fb0b63c939b395c712713f34b783130'
  says: the admin
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0x4105fe9e6fb0b63c939b395c712713f34b783130'
  fn: getOwners()(address[])
  is:
  - '0x7016b2b23e19cd19baa7d4350740bad7cd3b5100'
  - '0xdeac342c0cec401acffe6dac061e2e2132adbd2b'
  - '0x33b1a4a2b6bed633127455df71a9df38e81e051e'
  says: the admin is a Safe with three owners
  for:
  - evidence-2
- id: safe-thr
  call: '0x4105fe9e6fb0b63c939b395c712713f34b783130'
  fn: getThreshold()(uint256)
  is: 2
  says: two of the Safe's owners must sign
  for:
  - evidence-2
- id: bal
  call: '0x6690e28e0b415902444e9d2abb2d48dbfd03b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  is: '600004784620000000000000000'
  says: the contract holds 600,004,784.62 tokens (18 decimals)
  for:
  - what
- id: symbol
  call: '0x6690e28e0b415902444e9d2abb2d48dbfd03b376'
  fn: symbol()(string)
  is: UF
  says: the locked token's symbol is UF
  for:
  - what
- id: locked
  call: '0xe9605b179259c73eb7f09d74c166d34b5934d66f'
  fn: lockedSupply()(uint256)
  is: '600004784620000000000000000'
  says: the sum of the locks equals the balance
  for:
  - what
- id: decimals
  call: '0x6690e28e0b415902444e9d2abb2d48dbfd03b376'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e9605b17, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: veToken lock actions need 2 of 3 stored validators'' signatures; the admin Safe
    can replace validators or lower the threshold. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d79c2eb2333d077c9859cec23f92894590cd414cbe98507f2feb5e287ab94e54"
related: []
---

## What happens

This token lock lets users create, add to, extend and withdraw locks only with ECDSA signatures from 2 of its 3 stored validators. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds 600 million UF tokens, the sum of its locks, and is not paused.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xe9605b179259c73eb7f09d74c166d34b5934d66f#code) compares the ECDSA-recovered address with each stored validator and counts matches against the threshold.
- [addValidator, removeValidator and setTreshold](https://etherscan.io/address/0xe9605b179259c73eb7f09d74c166d34b5934d66f#code) let the admin, a 2-of-3 Safe, change the validators and the threshold.

## Reviewer notes

### Mechanism

createLock, increaseAmount, increaseUnlockTime and withdraw (VeTokenAuthorized.sol 177-275) are whenNotPaused and onlyAuthorized; the plain VeToken versions revert 'restricted' (278-295). onlyAuthorized (24-86) requires one signature slot per stored validator, skips empty slots, and for each signature calls _verifySignature, which returns false past the deadline or for a used signature, else compares ECDSA.recover of a hash over type, values, deadline, nonce, msg.sender and chainid with validators.at(i) (316-389). At least validationTreshold matches are required (84). At the block there are 3 validators, threshold 2, not paused. addValidator/removeValidator (153-167) and setTreshold (143-147) are onlyAdmin; admin is a Safe 1.3.0 with 3 owners and threshold 2 that has executed 4 transactions. setTreshold(0) would let every authorized call pass with empty signatures. VeToken.withdraw returns the caller's own lock after it expires (VeToken.sol 569-594).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for validators with code: _verifySignature uses only ECDSA.recover (lines 316-389).
- Ruled out: A direct path: createLockFor, increaseAmountFor and increaseUnlockTimeFor exist for addresses the admin allows, but withdraw has no such path; the unsigned versions revert.
- Ruled out: A rated issue: no fixed gas amount; ECDSA.recover forwards all gas. Signatures are fresh authorisations with deadlines that the validators issue, not ones another party already acted on.
- Ruled out: Validators with code today: all three have no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
