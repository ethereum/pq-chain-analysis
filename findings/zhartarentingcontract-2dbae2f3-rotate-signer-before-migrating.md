---
id: zhartarentingcontract-2dbae2f3-rotate-signer-before-migrating
format: 2
title: Rental admin signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the admin's account takes real code; the admin can hand the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  name: ZhartaRentingContract
  code: verified
  code_url: https://etherscan.io/address/0x2dbae2f35030f4c9d0f139bcb426f235a972ea73#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Propose a new admin key with propose_admin and have it claim the role before the current admin's account
  takes real code.
evidence_level: source
checks:
- id: adm-ec
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 1248
  has: return ecrecover(
  says: the admin signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: adm-cmp
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 1260
  has: ) == self.protocol_admin
  says: the recovered address is compared with the stored protocol admin
  for:
  - evidence-1
  - justification
  - what
- id: adm-chk
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 1218
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp), "invalid admin signature"
  says: a listing without a matching admin signature is refused
  for:
  - evidence-1
  - what
- id: start-chk
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(
  says: start_rentals runs the listing check
  for:
  - what
- id: ext-chk
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(
  says: extend_rentals runs the listing check
  for:
  - what
- id: propose-guard
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 1027
  has: assert msg.sender == self.protocol_admin, "not the admin"
  says: only the admin can propose a new admin
  for:
  - action
  - evidence-2
- id: propose
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 1031
  has: self.proposed_admin = _address
  says: propose_admin stores the proposed admin
  for:
  - action
  - evidence-2
  - justification
- id: claim-guard
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 1042
  has: assert msg.sender == self.proposed_admin, "not the proposed"
  says: only the proposed account can claim
  for:
  - action
  - evidence-2
- id: claim
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 1045
  has: self.protocol_admin = self.proposed_admin
  says: claim_ownership installs the proposed account as admin
  for:
  - action
  - evidence-2
  - justification
- id: pause-guard
  source: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: start_rentals refuses while paused
  for:
  - what
- id: paused
  call: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: admin
  call: '0x2dbae2f35030f4c9d0f139bcb426f235a972ea73'
  fn: protocol_admin()(address)
  is: '0x5723759D679662cf931d686f129E3296D9545190'
  says: the stored protocol admin
  for:
  - what
- id: adm-code
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code at the block
  for:
  - justification
  - what
- id: adm-nonce
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2dbae2f3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant/closed state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: _is_listing_signed_by_admin (ZhartaRentingContract.vy:1248-1260) is bare ecrecover == protocol_admin; start/extend call it; handover is two-step; paused true stated."
  claims: "eb0dca416467d4a3541be05a3f7454b49c27c805987f3e45fa509ee814aaca06"
related: []
---

## What happens

Starting or extending a rental needs a listing signature that must recover to the stored protocol admin. If the admin's account takes real code, no signature recovers to it and both calls revert until a new admin is installed. At the block starting rentals is paused.

## Evidence

- [The listing check](https://etherscan.io/address/0x2dbae2f35030f4c9d0f139bcb426f235a972ea73#code) recovers the admin signature and compares it with the stored protocol admin.
- [The admin handover](https://etherscan.io/address/0x2dbae2f35030f4c9d0f139bcb426f235a972ea73#code) is two steps: the admin proposes, the proposed account claims.

## Reviewer notes

### Mechanism

adm-chk requires _is_listing_signed_by_admin; adm-ec and adm-cmp show it recovers with ecrecover and compares with the stored admin (admin shows who). start-chk and ext-chk show start_rentals and extend_rentals call the listing check. propose-guard, propose, claim-guard and claim show the handover. adm-code and adm-nonce show the admin account has no code and has sent transactions. pause-guard and paused show start_rentals refuses while paused is true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for an admin with code: adm-ec and adm-cmp show a bare ecrecover compared with the stored admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
