---
id: zhartarentingcontract-53ea4448-rotate-signer-before-migrating
format: 2
title: Zharta renting admin must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Rentals need the admin's signature; the admin can hand the role to a new key before its account moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079#code
  copies: 1
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Hand the admin role to a new key with propose_admin and claim_ownership before the admin account moves to
  real code.
evidence_level: source
checks:
- id: adminsig
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  line: 1263
  has: ) == self.protocol_admin
  says: the address recovered from the admin signature is compared with the stored protocol_admin
  for:
  - evidence-1
  - justification
  - what
- id: checklisting
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  line: 1221
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp)
  says: a listing is valid only when the admin signature check passes
  for:
  - evidence-1
  - justification
  - what
- id: start
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(
  says: start_rentals runs the listing check
  for:
  - what
- id: extend
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(
  says: extend_rentals runs the listing check
  for:
  - what
- id: propose
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  lines:
  - 1030
  - 1034
  has: self.proposed_admin = _address
  says: propose_admin, callable by the current admin, names the next admin
  for:
  - action
  - evidence-2
  - justification
- id: claim
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  lines:
  - 1045
  - 1048
  has: self.protocol_admin = self.proposed_admin
  says: claim_ownership, callable by the proposed account, makes it the admin
  for:
  - action
  - evidence-2
  - justification
- id: setpaused
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  lines:
  - 1000
  - 1004
  has: self.paused = paused
  says: set_paused changes the pause state and is admin only
  for:
  - what
- id: adminis
  call: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  fn: protocol_admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored admin at the block
  for:
  - action
  - admin
  - evidence-2
  - what
- id: adminnocode
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: paused
  call: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: adminnonce
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  is: 1442
  says: the admin account has sent 1,442 transactions at the block
  for:
  - notes
- id: pausetx
  tx: '0x6f051fc28b14cdf7a1746530c507a0ab4eaf8cac8a5593d96f161a21b18ea019'
  to: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  ok: true
  says: the one call of the last 90 days to the contract succeeded
  for:
  - notes
- id: team
  source: '0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079'
  file: ZhartaRentingContract.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the source names Zharta as its author
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-53ea4448, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zharta renting admin must rotate its key before moving to real code. Zharta''s NFT renting contract
    starts or extends a rental only when its stored admin has signed the listing with ECDSA. An admin account that
    takes real code stops counting; an EIP-7702 delegation keeps working. The contract is paused now; the admin
    can unpause it. Hand the admin role to a new key with propose_admin and claim_ownership before the admin account
    moves to INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 5 of ZhartaRentingContract.vy in the verified source reads \"@author [Zharta](https://zharta.io/)\"."
  claims: "4d13850d10362a3d7ba2522805a69425a57d627d9984df9e40524d0fcd44f55e"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: zharta: ZhartaRentingContract.vy:5 reads \"@author [Zharta](https://zharta.io/)\"; all 13 checks and the header facts hold on the node"
  claims: "6e87b67930233478e982f9fe1adaef1682e84b90776a5d5ff7a811fe95731ff8"
related: []
---

## What happens

Zharta's NFT renting contract starts or extends a rental only when its stored admin has signed the listing with ECDSA. An admin account that takes real code stops counting; an EIP-7702 delegation keeps working. The contract is paused now; the admin can unpause it.

## Evidence

- [The admin check](https://etherscan.io/address/0x53ea4448df8bf44a5c8285dcca7d4ac2baae0079#code) recovers the signature and compares it with the stored protocol_admin.
- [The admin account](https://etherscan.io/address/0x5723759d679662cf931d686f129e3296d9545190) is a plain account with no code, and the admin can hand the role over.

## Reviewer notes

### Mechanism

start_rentals (line 483) and extend_rentals (line 614) call _check_valid_listing, which requires _is_listing_signed_by_admin (line 1221). That function ecrecovers the admin signature over the listing and compares it with the stored protocol_admin (lines 1250-1263). propose_admin (line 1022, admin only) sets proposed_admin and claim_ownership (line 1038, the proposed account only) copies it into protocol_admin, so the admin can rotate. Under EIP-8151 an admin account with real code recovers nothing, so no new rental starts or extends until the role moves to another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: _is_listing_signed_by_admin has none (lines 1250-1263).
- Ruled out: the admin key is unset or already a contract: protocol_admin is an account with no code and 1,442 transactions at the block.
- Ruled out: PQ-15: the admin signature is checked in the same call that uses it, not later.
- Ruled out: the NFT owner's signature (_is_listing_signed_by_owner, lines 1232-1246) is compared with the owner stored for the token; an owner whose account takes real code cannot list, but withdraw (line 721) accepts the owner's direct call, so nothing is locked. Not carded here.
- Ruled out: the pause: set_paused (line 992) is admin only, so a live admin can restart it; start_rentals and deposit stop while paused (lines 424, 493); extend_rentals has no pause check.
- Ruled out: a fixed gas amount for the recovery: both ecrecover calls (lines 1233, 1251) pass no gas amount.
- Ruled out: use: one transaction called the contract in the 90 days, in block 26,234,066, to the pause function (selector 0x0ff5ce72, argument 1).
- Team: line 5 of ZhartaRentingContract.vy in the verified source reads "@author [Zharta](https://zharta.io/)".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
