---
id: p2plendingsecuritizeerc20-0c14ba3e-rotate-signer-before-migrating
format: 2
title: Securitize lending stops settling redeemed loans if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Settling a redeemed loan needs the owner's ECDSA signature; once that account takes real code, settlement
  reverts.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  name: P2PLendingSecuritizeErc20
  project: zharta
  label: 'deployed by Zharta: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8#code
  copies: 1
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Transfer ownership to a fresh key with propose_owner and claim_ownership before the owner account takes
  real code.
evidence_level: executed
checks:
- id: team
  source: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  file: contracts/v1/P2PLendingSecuritizeBase.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as the author of this contract
  for:
  - project
  - what
- id: notice
  source: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  file: contracts/v1/P2PLendingSecuritizeBase.vy
  line: 6
  has: peer-to-peer lending using ERC20s as collateral
  says: the source describes the contract as peer-to-peer lending
  for:
  - what
- id: sig
  source: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  file: contracts/v1/P2PLendingSecuritizeBase.vy
  lines:
  - 349
  - 355
  has: ) == self.owner, "invalid redeem result sig"
  says: the redeem result must recover to the stored owner or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: settle
  source: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  line: 663
  has: assert base._is_loan_redeem_concluded(loan, _vault, redeem_result)
  says: settle_loan refuses a redeemed loan whose redeem result does not check out
  for:
  - evidence-1
  - what
- id: redeem
  source: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  line: 662
  has: 'if base._is_loan_redeemed(loan):'
  says: only a loan in redemption goes through the redeem result check
  for:
  - what
- id: propose
  source: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  lines:
  - 451
  - 463
  has: assert msg.sender == base.owner
  says: the current owner names its replacement by a direct call
  for:
  - action
  - evidence-3
- id: rotate
  source: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  lines:
  - 467
  - 478
  has: base.owner = msg.sender
  says: claim_ownership makes the proposed address the owner
  for:
  - action
  - evidence-3
- id: owner
  call: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  fn: owner()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored owner at the block is 0x5723759d679662cf931d686f129e3296d9545190
  for:
  - action
- id: ownercode
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: tx
  tx: '0x751cbbddf7fbd0bd0c16d47c47d914e74da1968fec2487a3263a06827ef7a9b8'
  to: '0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8'
  ok: true
  says: a real settlement of a redeemed loan succeeded
  for:
  - evidence-2
- id: rtoday
  replay: '0x751cbbddf7fbd0bd0c16d47c47d914e74da1968fec2487a3263a06827ef7a9b8'
  run: today
  ok: true
  says: the engine reproduces the real receipt
  for:
  - notes
- id: reip
  replay: '0x751cbbddf7fbd0bd0c16d47c47d914e74da1968fec2487a3263a06827ef7a9b8'
  run: eip8151
  ok: true
  says: under EIP-8151 alone, with nobody migrating, it still succeeds
  for:
  - notes
- id: rcode
  replay: '0x751cbbddf7fbd0bd0c16d47c47d914e74da1968fec2487a3263a06827ef7a9b8'
  run: eip8151_signer_code
  ok: false
  says: with real code at the owner the same settlement reverts
  for:
  - evidence-2
  - justification
  - what
- id: rdeleg
  replay: '0x751cbbddf7fbd0bd0c16d47c47d914e74da1968fec2487a3263a06827ef7a9b8'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the owner it succeeds
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c14ba3e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: P2PLendingSecuritizeERC20 refuses to settle a loan that has a redemption unless the redeem result''s
    ECDSA signature recovers the stored owner (Base 349-355); it has no ERC-1271 branch, and the owner can rotate
    with propose_owner and claim_ownership. INFORMATIONAL, PQ-17: nothing fails unless the owner''s account takes
    real code, and it can transfer ownership first; impact funds-locked because redeemed loans cannot settle. The
    owner is an EOA with no code at the block. A real settlement (0x751cbb...) still succeeds under EIP-8151 alone
    because the owner has no code yet. The liquidation facet''s own redeem-result check is named in the notes and
    not judged. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle_loan refuses a redeemed loan unless the redeem result's ECDSA signature recovers the stored owner, and the owner can be replaced through propose_owner and claim_ownership. PQ-17 fits a stored key a function replaces; INFORMATIONAL fits a notice, and funds-locked fits loans that cannot settle while redeemed. The verified source names Zharta as the author."
  claims: "bac99d8142af8247a2a7d3f11a801fff8c637274d5d831d241c3effbd16761a8"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower loses and sends settle_loan (contracts/v1/P2PLendingSecuritizeErc20.vy:657); the owner 0x5723759d (live, nonce 1,442) replaces the redeem-result key with propose_owner and claim_ownership (contracts/v1/P2PLendingSecuritizeErc20.vy:451-478), plain caller checks that still work once the owner's account has code."
related: []
---

## What happens

Zharta's peer-to-peer lending market will not settle a loan in redemption without a redeem result signed by the contract's owner. The signature must recover to the stored owner, so once the owner's account takes real code every such settlement reverts; an EIP-7702 delegation keeps working.

## Evidence

- [settle_loan](https://etherscan.io/address/0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8#code) refuses a redeemed loan unless the redeem result's signature recovers to the stored owner.
- A [real settlement](https://etherscan.io/tx/0x751cbbddf7fbd0bd0c16d47c47d914e74da1968fec2487a3263a06827ef7a9b8) reverts with real code at the owner; an EIP-7702 delegation still settles.
- The [contract's owner](https://etherscan.io/address/0x0c14ba3eb1edd16cd9f4015b461c21fcf264efd8#code) can be replaced: propose_owner names a new one and claim_ownership installs it.

## Reviewer notes

### Mechanism

settle_loan (P2PLendingSecuritizeErc20.vy line 648) checks that the loan is valid and not defaulted and that the caller is the borrower (657). When the loan is in redemption (662) it asserts _is_loan_redeem_concluded (P2PLendingSecuritizeBase.vy 491-499): the result's timestamp must be at or after redeem_start, its vault must match, and then _validate_redeem_result_sig (Base 349-355) requires ecrecover(keccak256(0x1900 || keccak256(abi_encode(result)))) to equal self.owner. There is no is_contract test and no ERC-1271 branch. owner is a stored address (Base 172); propose_owner (Erc20 451-463, owner only) and claim_ownership (467-478) replace it. The owner at the block is 0x5723759d679662cf931d686f129e3296d9545190, an EOA with no code and nonce 1,442. The real settlement 0x751cbbddf7fbd0bd0c16d47c47d914e74da1968fec2487a3263a06827ef7a9b8 (block 26,435,846) called settle_loan for a redeemed loan and recovered that owner; replayed with real code at the owner it reverts, with an EIP-7702 delegation it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the redeem result: _validate_redeem_result_sig is a bare ecrecover comparison with self.owner, with no is_contract test (Base 349-355).
- Ruled out: the lender's offer signature: _is_offer_signed_by_lender compares the recovery with offer.lender and asks ERC-1271 when the lender is a contract (Base 301-311), so a lender with real code is asked through ERC-1271; that is another signer and not this card.
- Ruled out: a direct call beside the owner's signature: settle_loan requires _check_user(loan.borrower) (Erc20 657), so the owner cannot submit the redeem result itself, and no function takes a redeem result from the owner directly.
- Ruled out: a fixed gas amount: the recovery forwards all gas and the replay under EIP-8151 alone succeeds (eip8151 run).
- Ruled out: an unset or dead owner: owner() at the block is 0x5723759d679662cf931d686f129e3296d9545190, an EOA with no code and nonce 1,442; nothing shows it cannot act.
- Ruled out: loans outside redemption: settle_loan needs no redeem result when redeem_start is 0 (Erc20 662), so only redeemed loans are affected.
- Ruled out: the liquidation facet and transfer_loan also take a redeem result, but they run in the liquidation facet's code by delegatecall, whose source is not in this dossier; not judged here.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
