---
id: zhartarentingcontract-65890a22-rotate-signer-before-migrating
format: 2
title: Zharta renting stops if its admin key moves to real code unreplaced
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin key moves to real code, and the admin can hand its role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  name: ZhartaRentingContract
  code: verified
  code_url: https://etherscan.io/address/0x65890a223713895dbe0232daa79947e4ef50b2aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Hand the protocol admin role to a new key with propose_admin and claim_ownership before moving the admin
  account to real code.
evidence_level: source
checks:
- id: admin-sig
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 1247
  - 1260
  has: ) == self.protocol_admin
  says: the admin co-signature is recovered with ecrecover and compared with the stored protocol_admin
  for:
  - evidence-1
  - justification
  - what
- id: valid-listing
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 1218
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp), "invalid admin signature"
  says: a listing without a valid admin co-signature is refused
  for:
  - evidence-1
  - what
- id: listing-start
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(
  says: start_rentals checks the signed listing
  for:
  - what
- id: listing-extend
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(
  says: extend_rentals checks the signed listing
  for:
  - what
- id: pause-start
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: start_rentals refuses while paused
  for:
  - what
- id: paused
  call: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: set-paused
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 997
  - 1001
  has: assert msg.sender == self.protocol_admin, "not protocol admin"
  says: only the protocol admin sets the pause
  for:
  - evidence-3
- id: pause-tx
  tx: '0x2e349fa78da1a44824ac31d332629dc508a0c0ebb901431fa4a5ab5cc97988ce'
  to: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  ok: true
  says: the admin's set_paused(true) transaction succeeded
  for:
  - evidence-3
- id: admin
  call: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  fn: protocol_admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored protocol admin at the block
  for:
  - action
  - evidence-2
- id: admin-code
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the protocol admin is an account without code
  for:
  - evidence-2
- id: propose
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 1027
  - 1031
  has: self.proposed_admin = _address
  says: the admin proposes a new admin
  for:
  - action
  - evidence-2
  - justification
- id: claim-own
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 1042
  - 1046
  has: self.protocol_admin = self.proposed_admin
  says: the proposed admin takes the role by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: fees
  call: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  fn: protocol_fees_amount()(uint256)
  is: 0
  says: none of the held tokens are accrued protocol fees
  for:
  - whose
- id: claim-rewards
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 890
  - 895
  has: assert payment_token.transfer(msg.sender, rewards_to_claim), "transfer failed"
  says: NFT owners claim their rental income held by the contract
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65890a22, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Zharta''s renting contract 0x65890a22 accepts a listing for starting
    or extending a rental only if the stored protocol admin co-signed it, checked by plain ecrecover == protocol_admin
    (lines 1218 and 1247-1260) with no ERC-1271 or code-size branch; the admin, a live code-less account (1,442
    transactions), can hand the role over with propose_admin and claim_ownership: PQ-17 migration notice, INFORMATIONAL.
    Starting rentals is paused but the admin can lift it, and extending is not paused. The co-signature expires
    after 120 seconds, so it is not a signature checked later. The 27.7 APE held is users'' (protocol fees are 0).
    The NFT owner''s own listing signature is a separate issue, added as its own row by reader-51. The refuter agreed
    with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: start/extend_rentals require the admin's bare-ecrecover co-signature vs protocol_admin (lines 1218, 1247-1260); propose_admin/claim_ownership rotate it by direct calls; the pause tx is the admin's set_paused(true)"
  claims: "7620a134dca44068d6d28dd2a0c429e1c9503be7ad15a95c348edac5bf9656aa"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified source requires each listing's co-signature to recover to the stored protocol_admin (admin-sig, valid-listing), and propose_admin plus claim_ownership hand the role to a new key by direct calls (propose, claim-own)"
  claims: "7620a134dca44068d6d28dd2a0c429e1c9503be7ad15a95c348edac5bf9656aa"
related: []
---

## What happens

Starting or extending an NFT rental needs a listing co-signed with ECDSA by the stored protocol admin key. If that key moves to real code unreplaced, both are refused; an EIP-7702 delegation keeps working. Starting rentals is paused at this block.

## Evidence

- The [verified source](https://etherscan.io/address/0x65890a223713895dbe0232daa79947e4ef50b2aa#code) accepts a listing only if its co-signature recovers to the stored protocol admin.
- The [protocol admin](https://etherscan.io/address/0x5723759d679662cf931d686f129e3296d9545190), an account without code, can hand its role to a new key with propose_admin and claim_ownership.
- The admin paused new rentals in [this transaction](https://etherscan.io/tx/0x2e349fa78da1a44824ac31d332629dc508a0c0ebb901431fa4a5ab5cc97988ce); it can lift the pause.

## Reviewer notes

### Mechanism

start_rentals (line 509) and extend_rentals (line 636) call _check_valid_listing, which requires the owner's EIP-712 signature (line 1217) and the admin's co-signature over the owner signature and a timestamp (line 1218, 1247-1260), recovered with ecrecover and compared with the stored protocol_admin; the timestamp must be under 120 seconds old (line 1219), so the admin key signs online. There is no ERC-1271 branch. propose_admin (admin only, line 1027-1031) and claim_ownership (proposed admin only, line 1042-1046) replace protocol_admin by direct calls, which an admin account with real code can still make. start_rentals checks the pause (line 493); extend_rentals does not. set_paused is admin only (line 997-1001). Renters close rentals and owners withdraw, claim and revoke listings by direct calls, without the admin signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the admin: _is_listing_signed_by_admin is a bare ecrecover compared with protocol_admin (lines 1247-1260).
- Ruled out: admin key unset or already code: protocol_admin is 0x5723...5190, an account without code, nonce 1442 at the block; proposed_admin is zero, so no handover is pending.
- Ruled out: path closed for good: the pause stops start_rentals only, extend_rentals has no pause check, and the live admin can unpause with set_paused.
- Ruled out: the NFT owner's own listing signature (line 1243) is a separate root issue on this contract (owners whose accounts take real code cannot list); it is left to its own row.
- Ruled out: no replay is listed for this code, so nothing is shown to fail under EIP-8151 with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
