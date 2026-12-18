---
id: zhartarentingcontract-7c9ba06f-rotate-signer-before-migrating
format: 2
title: Zharta renting needs its admin key rotated before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: New rentals need the admin's signature; the admin can replace that key by direct calls.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  name: ZhartaRentingContract
  code: verified
  code_url: https://etherscan.io/address/0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call propose_admin with a new key and claim_ownership from it before moving the admin account to real code.
evidence_level: source
checks:
- id: adminsig
  source: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  file: ZhartaRentingContract.vy
  line: 1263
  has: ) == self.protocol_admin
  says: the admin's signature is recovered and compared with the stored admin address
  for:
  - evidence-1
  - justification
  - what
- id: start
  source: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(
  says: start_rentals checks the listing, including the admin signature
  for:
  - what
- id: extend
  source: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(
  says: extend_rentals checks the listing, including the admin signature
  for:
  - what
- id: propose
  source: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  file: ZhartaRentingContract.vy
  lines:
  - 1030
  - 1034
  has: assert msg.sender == self.protocol_admin
  says: the admin can name a new admin by a direct call
  for:
  - action
  - justification
- id: claim
  source: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  file: ZhartaRentingContract.vy
  lines:
  - 1045
  - 1048
  has: self.protocol_admin = self.proposed_admin
  says: the proposed address becomes the admin by claiming
  for:
  - action
  - justification
- id: admin
  call: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  fn: protocol_admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored admin at the block
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code at the block
  for:
  - what
- id: paused
  call: '0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c9ba06f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zharta renting needs its admin key rotated before that account takes real code. Zharta''s NFT renting
    contract starts and extends rentals only with the protocol admin''s ECDSA signature on the listing. If the admin''s
    account takes real code, that signature stops counting until a new admin is set; an EIP-7702 delegation keeps
    working. The contract is paused now. Call propose_admin with a new key and claim_ownership from it before moving
    the admin account to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Zharta's NFT renting contract starts and extends rentals only with the protocol admin's ECDSA signature on the listing. If the admin's account takes real code, that signature stops counting until a new admin is set; an EIP-7702 delegation keeps working. The contract is paused now.

## Evidence

- [_is_listing_signed_by_admin](https://etherscan.io/address/0x7c9ba06fced60ae1d6cb550b5d5363563a8c11f8#code) recovers the admin signature and compares it with the stored admin.

## Reviewer notes

### Mechanism

start_rentals (line 483) and extend_rentals (614) call _check_valid_listing, which needs the NFT owner's signature and the admin's. The admin check (1250-1263) is ecrecover compared with protocol_admin, a stored value. propose_admin (1022) and claim_ownership (1038) replace it, called by the admin itself and the proposed address. start_rentals refuses while paused (493); set_paused (992) is admin-only. The admin is an EOA with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: the admin check is a bare ecrecover comparison (lines 1250-1263).
- Ruled out: the NFT owner's listing signature (line 1232) is a separate signer check; the owner keeps deposit, withdraw and revoke_listing by direct call, so it is not a stored key.
- Ruled out: withdraw, close_rentals and revoke_listing need no signature, so owners are not locked by the admin key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
