---
id: zhartarentingcontract-049dbde4-rotate-signer-before-migrating
format: 2
title: Meebits renting stops if its admin moves to real code without rotating
status: confirmed
severity: INFORMATIONAL
justification: Works until the admin account takes real code; the admin can first hand its role to another account.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0x049dbde43b4c030191a63b70e16eff7fd50ba42c#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before the admin account takes real code, hand the admin role to another account with propose_admin and
  claim_ownership.
evidence_level: source
checks:
- id: admin-sig
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  line: 1263
  has: ) == self.protocol_admin
  says: the address recovered from the admin signature is compared with the stored protocol_admin
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  line: 1221
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp)
  says: a listing is valid only if the admin signature check passes
  for:
  - evidence-1
  - what
- id: start
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(
  says: start_rentals runs the listing check
  for:
  - what
- id: extend
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(
  says: extend_rentals runs the listing check
  for:
  - what
- id: rotate-propose
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  lines:
  - 1030
  - 1034
  has: self.proposed_admin = _address
  says: the admin names a proposed admin
  for:
  - action
  - evidence-2
  - justification
- id: rotate-claim
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  lines:
  - 1045
  - 1048
  has: self.protocol_admin = self.proposed_admin
  says: the proposed account claims the admin role
  for:
  - action
  - evidence-2
  - justification
- id: set-paused
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  lines:
  - 1000
  - 1004
  has: self.paused = paused
  says: the admin sets the paused flag
  for:
  - what
- id: pause-gate
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: start_rentals refuses to run while paused
  for:
  - evidence-3
- id: paused
  call: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: admin-now
  call: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
  fn: protocol_admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored admin is this account
  for:
  - notes
- id: admin-eoa
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code at the block
  for:
  - what
- id: admin-live
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  is: 1442
  says: the admin account has sent 1,442 transactions and is in use
  for:
  - action
  - what
- id: team
  source: '0x049dbde43b4c030191a63b70e16eff7fd50ba42c'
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
- who: r-049dbde4, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Meebits renting stops if its admin moves to real code without rotating. Starting or extending a rental
    here needs a listing signed by the stored protocol admin, checked with ECDSA. If the admin account takes real
    code, its signatures stop counting; an EIP-7702 delegation keeps working. The contract is paused at the block;
    the admin can unpause it. Before the admin account takes real code, hand the admin role to another account with
    propose_admin and INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 5 of ZhartaRentingContract.vy in the verified source reads \"@author [Zharta](https://zharta.io/)\"."
  claims: "80eebe90616b2cc473e9bbe53d3538192f32de36b4d6f262944801c2d5b1a876"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: zharta: ZhartaRentingContract.vy:5 reads \"@author [Zharta](https://zharta.io/)\"; all 13 checks and the header facts hold on the node"
  claims: "6f5d09d1929d665a84978baac06d5a2afd36a5922d9df263672aaef3a9d4d898"
related: []
---

## What happens

Starting or extending a rental here needs a listing signed by the stored protocol admin, checked with ECDSA. If the admin account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The contract is paused at the block; the admin can unpause it.

## Evidence

- [_is_listing_signed_by_admin](https://etherscan.io/address/0x049dbde43b4c030191a63b70e16eff7fd50ba42c#code) recovers the admin's signature and compares it with the stored protocol_admin.
- [propose_admin and claim_ownership](https://etherscan.io/address/0x049dbde43b4c030191a63b70e16eff7fd50ba42c#code) replace the admin in two steps.
- [paused()](https://etherscan.io/address/0x049dbde43b4c030191a63b70e16eff7fd50ba42c#readContract) is true at the block, and start_rentals refuses to run while it is.

## Reviewer notes

### Mechanism

start_rentals (line 483) and extend_rentals (line 614) call _check_valid_listing, which needs two ecrecover matches: the listing owner signature against the token context's nft_owner, and the admin signature against the stored protocol_admin (line 1263). protocol_admin is set in the constructor and replaced by propose_admin (admin only) then claim_ownership (the proposed account). The admin account today is an EOA with nonce 1442. After it takes real code it can no longer send transactions itself, so it must rotate first. No ERC-1271 branch exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: the recovery at line 1251 is a bare ecrecover compared with protocol_admin; no isValidSignature call or code-size branch exists in the source.
- Ruled out: a direct path for the admin's co-signature: listings have no unsigned call; the same admin key also sends the admin-only functions (set_paused, propose_admin).
- Ruled out: a fixed or capped gas amount: the recovery is a STATICCALL that forwards all gas (bytecode PUSH1 1, GAS, STATICCALL), so nothing fails with nobody migrating.
- Ruled out: the admin key unset or dead: protocol_admin is an EOA with nonce 1442, 11 sends after the pause transaction at nonce 1431.
- Ruled out: the owner signature (nft_owner, line 1246) is a separate notice: an NFT owner whose account takes real code cannot sign new listings, but deposit, revoke_listing and withdraw are direct calls. It is not part of this card; the reader links it if filed.
- Ruled out: the contract holds no APE at the block (balanceOf is 0), and the NFTs sit in per-token vaults, not here, so no value is attributed to the contract; whose is left empty.
- Team: line 5 of ZhartaRentingContract.vy in the verified source reads "@author [Zharta](https://zharta.io/)".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
