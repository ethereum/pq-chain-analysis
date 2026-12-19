---
id: zhartarentingcontract-bef115f5-rotate-signer-before-migrating
format: 2
title: Zharta rentals stop if the protocol admin moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin key moves to real code; the admin can first hand its role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0xbef115f530d8680a7a1f4afaf747bc65986848ef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Hand protocol_admin to a new key with propose_admin and claim_ownership before moving the admin's account
  to real code.
evidence_level: source
checks:
- id: author
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as the author
  for:
  - project
  - what
- id: admin-eq
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  lines:
  - 1250
  - 1263
  has: ) == self.protocol_admin
  says: the admin co-signature is recovered with ecrecover and compared with the stored protocol_admin
  for:
  - evidence-1
  - justification
  - what
- id: admin-check
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  line: 1221
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp), "invalid admin signature"
  says: a listing without a valid admin signature is refused
  for:
  - evidence-1
  - what
- id: start-check
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(
  says: start_rentals checks the signed listing
  for:
  - what
- id: extend-check
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(
  says: extend_rentals checks the signed listing
  for:
  - what
- id: extend-def
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  lines:
  - 614
  - 636
  has: def extend_rentals(
  says: extend_rentals runs to its listing check without a pause check
  for:
  - what
- id: start-pause
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: start_rentals checks the pause first
  for:
  - what
- id: pause-guard
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  line: 1185
  has: assert not self.paused, "paused"
  says: the pause check reverts while paused
  for:
  - what
- id: paused
  call: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  fn: paused()(bool)
  args: []
  is: true
  says: the contract is paused at the block
  for:
  - evidence-2
  - what
- id: pause-tx
  tx: '0xe00835cf014cc8d9ac9ae082d74e658b42ca09519f1fb7876020645bc97e1489'
  to: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  ok: true
  says: the admin's set_paused(true) call succeeded at block 26,234,079
  for:
  - evidence-2
- id: set-paused
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  lines:
  - 1000
  - 1004
  has: self.paused = paused
  says: the admin sets or lifts the pause
  for:
  - evidence-2
- id: propose
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  lines:
  - 1030
  - 1034
  has: assert msg.sender == self.protocol_admin, "not the admin"
  says: the current admin proposes a new admin by direct call
  for:
  - action
  - evidence-3
  - justification
- id: claim
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  lines:
  - 1045
  - 1048
  has: self.protocol_admin = self.proposed_admin
  says: the proposed address claims the admin role by direct call
  for:
  - action
  - evidence-3
  - justification
- id: admin-now
  call: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  fn: protocol_admin()(address)
  args: []
  is: '0x5723759D679662cf931d686f129E3296D9545190'
  says: the protocol admin at the block
  for:
  - action
  - evidence-3
- id: admin-code
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code at the block, so its signatures count today
  for:
  - what
- id: admin-nonce
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  is: 1442
  says: 'the admin key is live: it has sent 1,442 transactions'
  for:
  - action
- id: ape-bal
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  is: '140915500000000000000'
  says: the contract holds 140.9155 of its payment token
  for:
  - whose
- id: fees
  call: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  fn: protocol_fees_amount()(uint256)
  args: []
  is: '140915500000000000000'
  says: the accrued protocol fees equal the whole balance
  for:
  - whose
- id: claim-fees
  source: '0xbef115f530d8680a7a1f4afaf747bc65986848ef'
  file: ZhartaRentingContract.vy
  lines:
  - 952
  - 955
  has: self._transfer_payment_token(self.protocol_wallet, protocol_fees_amount)
  says: the admin sends the fees to the protocol wallet by direct call
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bef115f5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zharta NFT rental contract (verified): start_rentals and extend_rentals require the stored protocol_admin''s
    ECDSA co-signature (ecrecover with all gas, no ERC-1271). The admin (codeless, 1,442 txs) can hand the role
    to a new key with propose_admin and claim_ownership. The card states new rentals are paused at the block and
    extensions are not. It breaks only if the admin moves its account to real code, and a co-signature is valid
    for only 120 seconds, so nobody holds one to rely on: migration notice, LOW to INFORMATIONAL, same pattern.
    whose operator: the 140.9155 APE held equals the accrued protocol fees. The owner''s own listing signature is
    a separate point, not filed here. Refuter agreed; no corrections.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _check_valid_listing asserts ecrecover == protocol_admin (ZhartaRentingContract.vy:1221,1250-1263) for start and extend; propose_admin/claim_ownership hand over by direct call; pause read"
  claims: "b110f0b451a9373fd525c9f2c954cd137db962b8164cdfedfecba8c4fc5fbe98"
related: []
---

## What happens

Zharta's NFT rental contract starts and extends rentals only with listings co-signed by its protocol admin, checked with ECDSA. If the admin moves its account to real code, both stop; an EIP-7702 delegation keeps working. New rentals are paused at the block; extensions are not.

## Evidence

- [_is_listing_signed_by_admin](https://etherscan.io/address/0xbef115f530d8680a7a1f4afaf747bc65986848ef#code) recovers the admin signature with ECDSA and compares it with the stored protocol_admin.
- The admin [paused new rentals](https://etherscan.io/tx/0xe00835cf014cc8d9ac9ae082d74e658b42ca09519f1fb7876020645bc97e1489) with set_paused, which it can call again to lift the pause.
- [propose_admin and claim_ownership](https://etherscan.io/address/0xbef115f530d8680a7a1f4afaf747bc65986848ef#code) hand the admin role to a new key by direct calls.

## Reviewer notes

### Mechanism

start_rentals (line 483) and extend_rentals (line 614) call _check_valid_listing (lines 1218-1223), which requires the NFT owner's EIP-712 signature (line 1220) and the protocol admin's co-signature (line 1221) over the owner's signature and a timestamp valid for 120 seconds. _is_listing_signed_by_admin (lines 1250-1263) compares ecrecover's result with the stored protocol_admin. Under EIP-8151, if the admin's account takes real code, ecrecover returns nothing and every start and extension reverts. protocol_admin is replaced by propose_admin (current admin, line 1030) and claim_ownership (the proposed address, lines 1045-1048), both by direct call with msg.sender, so the admin can hand over even after migrating. At the block the admin is 0x5723759d679662cf931d686f129e3296d9545190, an account with no code and nonce 1,442; no admin is proposed. paused() is true, set by the admin's set_paused(true) at block 26,234,079; start_rentals checks the pause (line 493), extend_rentals does not. The contract holds 140.9155 APE, equal to protocol_fees_amount, which only the admin sends to the protocol wallet with claim_fees (line 952).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for the admin: _is_listing_signed_by_admin is a bare ecrecover equality (lines 1250-1263).
- Ruled out: A rated effect with nobody migrating: ecrecover is Vyper's builtin, which forwards enough gas; no fixed gas amount appears around the two recoveries.
- Ruled out: The NFT owner's own listing signature (line 1220) is a separate issue of the same functions and gets its own row; this card covers only the admin key.
- Ruled out: User money held: the APE balance equals protocol_fees_amount exactly, so no rental payments or unclaimed rewards sit in the contract at the block.
- Ruled out: Copies: the dossier lists none; this address is not a proxy and has no EIP-1967 implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
