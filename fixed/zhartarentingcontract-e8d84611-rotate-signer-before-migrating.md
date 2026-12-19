---
id: zhartarentingcontract-e8d84611-rotate-signer-before-migrating
format: 2
title: Zharta rental listings stop validating if the admin's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: listings validate until the stored admin key''s account takes real code; a new key can
  be set first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0xe8d846113ad52e58e9c3321ffb3b3381b53a3875#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 90
  whose: mixed
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Before the admin account moves to real code, have it propose a new key and the new key claim ownership (propose_admin,
  claim_ownership).
evidence_level: source
checks:
- id: listing-check
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 1229
  - 1230
  has: invalid owner signature" assert self._is_listing_signed_by_admin
  says: every rental start or extension must pass both the owner's and the admin's signature check
  for:
  - evidence-1
  - what
- id: listing-start
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(context.token_context.token_id
  says: the rental-start path checks the signed listing
  for:
  - what
- id: listing-extend
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(context.token_context.token_id
  says: the rental-extension path checks the signed listing
  for:
  - what
- id: owner-compare
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 1242
  - 1255
  has: ) == owner
  says: the owner's signature is recovered with the precompile and compared with the owner recorded for the token
  for:
  - what
- id: admin-compare
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 1260
  - 1272
  has: ) == self.protocol_admin
  says: the admin's signature is recovered with the precompile and compared with the stored admin address
  for:
  - evidence-1
  - justification
  - what
- id: stored-key
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 330
  has: self.protocol_admin = _protocol_admin
  says: the trusted admin key is stored state, set at deployment
  for:
  - what
- id: propose
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 1027
  - 1031
  has: assert msg.sender == self.protocol_admin, "not the admin"
  says: only the current admin can propose a replacement key
  for:
  - action
  - justification
  - what
- id: claim
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 1042
  - 1045
  has: self.protocol_admin = self.proposed_admin
  says: the proposed key claims the admin role
  for:
  - action
  - justification
  - what
- id: admin-addr
  call: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  fn: protocol_admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored admin key is this address at the block
  for:
  - action
  - admin
  - what
- id: admin-code
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: 'the admin key''s account holds no code at the block: a live signing key'
  for:
  - action
  - what
- id: admin-nonce
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  min: 1
  says: 'the admin key has sent transactions: it is an active account'
  for:
  - what
- id: paused-now
  call: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  fn: paused()(bool)
  is: true
  says: renting is paused at the block
  for:
  - what
- id: start-paused
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: starting a rental is blocked while paused
  for:
  - what
- id: unpause
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 997
  - 1001
  has: not protocol admin" log PauseStateSet(self.paused, paused) self.paused = paused
  says: set_paused lifts the pause and only the admin can call it
  for:
  - what
- id: extend-no-pause
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 613
  - 636
  has: 'def extend_rentals(token_contexts: DynArray[TokenContextAndListing, 32], signature_timestamp: uint256):'
  says: extend_rentals (lines shown) contains no pause check, so extensions stay possible while paused
  for:
  - notes
- id: fresh-window
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 1231
  has: assert signature_timestamp + LISTINGS_SIGNATURE_VALID_PERIOD > block.timestamp
  says: each listing must carry a signature timestamp no older than the window
  for:
  - notes
- id: window-120
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 257
  has: constant(uint256) = 120
  says: the listing signature window is 120 seconds
  for:
  - notes
- id: real-listing-tx
  tx: '0x158bc1978ba65373bf5b25a30580b1afd6829fa3b0302a07ca48abea300fc265'
  to: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  ok: true
  says: a real rental start through the signed listing succeeded on this contract
  for:
  - evidence-2
- id: balance
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  is: 1106890046666666666662
  says: the contract holds 1,106.89 APE, the payment token
  for:
  - whose
- id: fees-held
  call: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  fn: protocol_fees_amount()(uint256)
  is: 82302342666666666662
  says: 82.30 APE of the balance is accrued protocol fees
  for:
  - whose
- id: money-in
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 501
  has: self._receive_payment_token(msg.sender, rental_amounts)
  says: renters pay the contract when a rental starts
  for:
  - whose
- id: fees-split
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  lines:
  - 1204
  - 1205
  has: self.protocol_fees_amount += protocol_fee_amount
  says: an expired rental's amount splits into the owner's unclaimed rewards and the protocol's fees
  for:
  - whose
- id: owner-claim
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 881
  has: assert token_context.nft_owner == msg.sender
  says: claiming rewards needs only the owner's own call, no signature
  for:
  - notes
- id: erc1271-final
  selector: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no final ERC-1271 interface for signers with code
  for:
  - notes
- id: erc1271-legacy
  selector: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no legacy ERC-1271 interface for signers with code
  for:
  - notes
- id: no-fixed-gas
  bytecode: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  has: 60015afa
  says: 'the compiled recoveries push the precompile address then the gas opcode: all remaining gas, no fixed gas
    amount'
  for:
  - notes
- id: author-zharta
  source: '0xe8d846113ad52e58e9c3321ffb3b3381b53a3875'
  file: ZhartaRentingContract.vy
  line: 5
  has: '[Zharta](https://zharta.io/)'
  says: the verified source names Zharta as the contract's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8d84611, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Zharta NFT rental contract (verified Vyper source, 24,481 bytes): the only rental-starting functions
    (start_rentals line 509, extend_rentals line 636) both pass the listing check, which asserts the listing''s
    owner signature and the stored admin key''s co-signature (lines 1229-1230), a signature timestamp no older than
    a 120-second window (lines 257, 1231) and no later owner revocation; both recoveries go to the ecrecover precompile
    with all remaining gas (60015afa in the bytecode, no fixed amount), the owner''s compared with the hashed stored
    state, the admin''s with self.protocol_admin (lines 1242-1272). No ERC-1271 selector in the runtime code, so
    an admin account that takes real code stops validating listings until a new key is set; an EIP-7702 delegation
    keeps working. The path''s state at the block is stated from its guards: renting is paused (paused()=true, starts
    blocked at line 493) but extend_rentals has no pause check, so the signed path stays live for extensions; the
    stored admin 0x5723759d679662cf931d686f129e3296d9545190 is a live codeless EOA (nonce 1,442); rotation (propose_admin
    by the current admin, claim_ownership by the proposed key) and the unpause setter all check msg.sender, not
    a signature, so they keep working after migration and nothing locks: the row''s LOW became INFORMATIONAL under
    the migration-notice rubric. The contract holds 1,106.89 APE (82.30 accrued protocol fees plus owners'' unclaimed
    rewards), whose split stays unestablished per-account (whose empty). The author read the whole path from verified
    source, cited a real 2024 rental-start tx through the signed path (0x158bc197..., succeeded), and named the
    owner''s own listing signature as a separate signed path in ruled_out rather than folding it into this card.
    The refuter agreed after 24 checks of its own (both rental paths, no ERC-1271 or raw call, live admin key, rotation
    and unpause available, close/withdraw/claim/claim_fees are signature-free so impact is liveness not funds-locked);
    no correction was needed. project zharta is backed by a source check of the file''s @author line.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block, most against verified Vyper source: both rental paths call the listing check (lines 509, 636), which asserts the owner's and the admin's signatures (lines 1229-1230), a 120-second freshness window (lines 257, 1231) and no later owner revocation; both recoveries go to the precompile, the owner's compared with the hashed stored state (lines 1242-1255), the admin's with self.protocol_admin (lines 1260-1272); the compiled recoveries push the precompile then GAS (60015afa present), so no fixed-gas defect. The path state is stated from guards read at the block (step 6): renting is paused (paused reads true, starts blocked at line 493) but extend_rentals has no pause check, so the signed path stays live for extensions; the stored admin 0x5723...5190 is a live codeless EOA (nonce 1,442), so nothing has broken; and rotation (propose_admin by the current admin, claim_ownership by the proposed key) checks msg.sender, not a signature, so it keeps working after the account takes code - dormant-unless-migrated, not closed, exactly the card's claim. Owners claim, withdraw and revoke by direct call (owner-claim), so nothing locks and INFORMATIONAL under the migration-notice rubric is right. The header admin fact is backed by the protocol_admin() call; project zharta by the @author source line; the real 2024 rental start tx succeeded."
  claims: "5c38cfc68404999e8d05aa81561766ce59c418ae9cb0c8ad964efb25be16ef39"
related: []
---

## What happens

A rental starts or extends only on a listing its owner signs and the stored admin key co-signs. If the admin key's account takes real code, no listing validates until a new key is set (an EIP-7702 delegation keeps working). Renting is paused as of this finding; the live holder can unpause it.

## Evidence

- Both signatures are recovered with the precompile, the admin's against the stored admin address ([verified source](https://sourcify.dev/#/lookup/0xe8d846113ad52e58e9c3321ffb3b3381b53a3875)).
- A real rental start through this signed listing path succeeded ([transaction](https://etherscan.io/tx/0x158bc1978ba65373bf5b25a30580b1afd6829fa3b0302a07ca48abea300fc265)).

## Reviewer notes

### Mechanism

start_rentals and extend_rentals are the only rental-starting functions; each requires the listing check (lines 509 and 636), which asserts the owner's and the admin's signature (lines 1229-1230), a signature timestamp within the last 120 seconds (lines 257 and 1231), and no owner revocation after the listing's timestamp (line 1232). Both signatures go to the precompile: the owner's recovered address is compared with the owner in the caller-supplied context (lines 1242-1255), which must hash to the stored state (lines 505, 1132); the admin's is compared with the stored self.protocol_admin (lines 1260-1272). The compiler gives the precompile all remaining gas (no fixed amount). protocol_admin is set in the constructor (line 330) and replaced only by propose_admin, callable by the current admin (lines 1027-1031), then claim_ownership by the proposed key (lines 1042-1045). At block 26,438,999: paused is true, so starts are blocked (line 493); extend_rentals has no pause check, so extensions stay possible; proposed_admin is empty; the admin 0x5723759D679662cf931d686f129E3296D9545190 holds no code and has sent 1,442 transactions. If that account takes real code, the precompile stops returning its address, both comparisons fail and no listing validates. The account can still call propose_admin; every admin function checks msg.sender, not a signature, so nothing locks: owners claim (line 881), withdraw (lines 716-748) and revoke listings (line 476) by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback for a signer with code: neither the final isValidSignature(bytes,bytes) selector nor the legacy (bytes32,bytes) one appears in the runtime code (checks erc1271-final, erc1271-legacy).
- Ruled out: The owner's own listing signature is a second signed path here: it is compared with the owner recorded at deposit (owner-compare), and an owner whose account takes real code keeps deposit, claim, withdraw and revoke_listing by direct call (owner-claim). That is its own notice, not this row.
- Ruled out: Nothing fails under the change with nobody acting: the recoveries hand the precompile all remaining gas, so no fixed gas amount below the new price is in the code (no-fixed-gas).
- Ruled out: The study's record holds no replay for this address, and the recent traced transactions (claim, delegate_to_wallet) check no signature, so no failure under the change alone is claimed.
- Ruled out: This address is not implementation code behind a proxy: no proxy points here, and its own recent transactions call it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
