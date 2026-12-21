---
id: mara-3bdca512-rotate-signer-before-migrating
format: 2
title: Dormant Mara claims trust a stored signer the admin can replace
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer the admin sets takes real code; the admin Safe can replace it with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  name: Mara
  project:
  code: verified
  code_url: https://etherscan.io/address/0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67#code
  proxy_of: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  copies: 2
  family: cb9d5c5a7c65c35e43f5e74e0ffd5d04
  upgradeable: 'yes'
  admin: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 2667
impact: liveness
action: Have admin Safe 0xac40822f set a new signer with setSigner before any signer it sets moves its account to
  real code.
evidence_level: source
checks:
- id: claim
  source: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  file: contracts/contracts-upgradeable/Mara.sol
  lines:
  - 84
  - 90
  has: if (!_verify(msg.sender, vesselIds, signature)) {
  says: claimMaras reverts unless the caller's claim carries a valid signature
  for:
  - evidence-1
  - what
- id: verify
  source: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  file: contracts/contracts-upgradeable/Mara.sol
  lines:
  - 207
  - 211
  has: signer ==
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: burnclaim
  source: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  file: contracts/contracts-upgradeable/Mara.sol
  lines:
  - 107
  - 114
  has: vessel.burn(vesselId);
  says: each claim mints a Mara to the Vessel's owner and burns the Vessel
  for:
  - what
- id: zerosig
  source: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a recovery that yields the zero address is an invalid signature
  for:
  - what
- id: throw
  source: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 90
  has: _throwError(error);
  says: recover reverts on an invalid signature instead of returning zero
  for:
  - what
- id: layout
  source: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  file: contracts/contracts-upgradeable/Mara.sol
  lines:
  - 55
  - 58
  has: address private signer;
  says: signer is stored between vessel and kodamaraAddress
  for:
  - evidence-1
  - what
- id: s404
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x194'
  is: '0x0000000000000000000000005b1085136a811e55b2bb2ca1ea456ba82126a376'
  says: slot 404 holds the vessel address that vessel() returns
  for:
  - what
- id: s405
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x195'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer slot 405 is zero at the block
  for:
  - evidence-1
  - what
- id: s405now
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x195'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26538999
  says: the signer slot is still zero at block 26,538,999
  for:
  - evidence-1
  - what
- id: s406
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x196'
  is: '0x00000000000000000000000056e6f1bffde5dccd9a183585ce31f2902fc52707'
  says: slot 406 holds the kodamaraAddress that its getter returns
  for:
  - what
- id: vessel
  call: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  fn: vessel()(address)
  is: '0x5b1085136a811e55b2bb2ca1ea456ba82126a376'
  says: the Vessel contract is 0x5b108513...a376
  for:
  - notes
- id: setsrc
  source: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  file: contracts/contracts-upgradeable/Mara.sol
  lines:
  - 148
  - 150
  has: function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setSigner replaces the stored signer for the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setok
  call: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  is: 0x
  says: setSigner succeeds when the admin Safe calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setno
  call: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: setSigner is refused for an address without the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the admin role has one member
  for:
  - action
  - admin
- id: admin
  call: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  says: the admin role is held by Safe 0xac40822f...ca40
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: safethr
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: getThreshold()(uint256)
  is: '3'
  says: the admin Safe needs three owner signatures
  for:
  - action
  - evidence-2
- id: safeowners
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: getOwners()(address[])
  is:
  - '0xe2d8761a2a87b06413e39d08c31b683cdd4df4a4'
  - '0x14f0830a439a77b9c09f6598bb28679fc7a754de'
  - '0x1282264fdcd0d0e48522a4270758f92f3bd904f0'
  - '0x6cb6589a5d89e58df977814cd40732a3ac467eb3'
  says: the admin Safe has four owners
  for:
  - evidence-2
- id: safever
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin Safe runs version 1.4.1
  for:
  - evidence-2
- id: vsupply
  call: '0x5b1085136a811e55b2bb2ca1ea456ba82126a376'
  fn: totalSupply()(uint256)
  is: '28323'
  says: the Vessel contract counts 28,323 Vessels
  for:
  - evidence-2
- id: vmara
  call: '0x5b1085136a811e55b2bb2ca1ea456ba82126a376'
  fn: maraAddress()(address)
  is: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  says: the Vessel contract lets this Mara address burn Vessels
  for:
  - evidence-2
- id: no1271
  bytecode: '0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - what
- id: signer-before
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x195'
  is: '0x000000000000000000000000155e46665a89f8282dbbea3daf5b4236250bdcdf'
  at: 20863646
  says: the last signer was still set at block 20,863,646
  for:
  - what
- id: zero-after
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x195'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 20863647
  says: the signer was zeroed in block 20,863,647 (30 September 2024)
  for:
  - what
- id: zero-24m7
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x195'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 24700000
  says: still zero at block 24,700,000
  for:
  - what
- id: zero-now
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x195'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: zero at the block
  for:
  - what
- id: zero-later
  storage: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  slot: '0x195'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26538999
  says: still zero at block 26,538,999
  for:
  - what
- id: last-mint
  logs: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 20863280
  to: 20863280
  count: 1
  says: a Mara claim mint in block 20,863,280, the dossier's last recovery
  for:
  - what
- id: no-mint-after
  logs: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 20863281
  to: 20865280
  count: 0
  says: no mint in the 2,000 blocks after, across the zeroing
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bdca512, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 (and the title''s ''Dormant''): date the dormancy. Replace ''no signer is set, so claims
    revert'' with ''the admin set the signer to zero at block 20,863,647 (30 September 2024), and it is still zero
    at 26,538,999, so claims revert; the last claim found is in block 20,863,280 the same day'', backed by slot
    0x195 = 0x155e4666...bdcdf at 20,863,646, zero at 20,863,647, and the Mara mint log at 20,863,280 (tx 0x4ecef6d0...338f)
    with none in the 2,000 blocks after. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mara (Yuga Labs) proxy: claimMaras (burn a Vessel for a Mara) needs an ECDSA signature of the
    stored signer, zeroed since 2024-09-30 (last claim found that day); 28,323 Vessels remain claimable and the
    admin Safe can setSigner, so dormant, not closed. LOW -> INFORMATIONAL PQ-17, liveness. Refuter''s dated dormancy
    applied by the reader with its checks; resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; the team field is empty, as no verified line or call names one"
  claims: "2deb65748b935612f63bab296cee2b1ac3ff862d179c27327fc99db5baa8fc3f"
related: []
---

## What happens

Vessel holders claim Maras, burning Vessels, only with an ECDSA signature of a stored signer; it was zeroed at block 20,863,647 (2024-09-30) and still is, so claims revert; last claim found that day. If a signer the admin sets later takes real code, claims revert until the admin sets another.

## Evidence

- [claimMaras](https://etherscan.io/address/0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67#code) mints only when the signature recovers to the stored signer, which is zero at blocks 26,438,999 and 26,538,999.
- [setSigner](https://etherscan.io/address/0xcfbde7b009aaf5ca7fc53ae791684dffb0d4eb67#code) passes from the admin, a Safe 1.4.1 needing 3 of 4 owners, and is refused for others; the Vessel contract counts 28,323 Vessels.

## Reviewer notes

### Mechanism

The proxy runs Mara 1.2.0. claimMaras(vesselIds, signature) first calls _verify(msg.sender, vesselIds, signature), which hashes the caller and the ids, applies the Ethereum signed-message prefix and requires OpenZeppelin ECDSA.recover to equal the private signer (slot 405, between vessel at 404 and kodamaraAddress at 406). For each id the caller must own the Vessel; the Mara is minted to the caller and the Vessel burned. The signer slot is zero at 26,438,999 and 26,538,999; recover reverts on a zero result, so no claim passes now. setSigner is gated by DEFAULT_ADMIN_ROLE, held by one member, Safe 1.4.1 0xac40822f with threshold 3 of 4 owners; an eth_call of setSigner from it passes and from another address reverts with the AccessControl message. The same role authorises UUPS upgrades.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a path closed for good: the signer is unset, but the admin Safe, a live 3-of-4 Safe, can set one with setSigner (eth_call passes).
- Ruled out: an ERC-1271 route for a signer with code: the implementation holds no 0x1626ba7e selector and _verify compares only the ECDSA result.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the precompile through Solidity's ecrecover with all available gas.
- Ruled out: whose money: the address holds only about 3 dollars of APE sent to the token's own address; the claims mint new Maras, so no holder balance is shown as at stake.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: project yuga-labs emptied: the verified Mara and proxy source names no team (no author, copyright, contact or repository line); no call names one.
