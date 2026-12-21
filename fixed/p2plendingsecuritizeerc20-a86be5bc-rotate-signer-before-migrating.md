---
id: p2plendingsecuritizeerc20-a86be5bc-rotate-signer-before-migrating
format: 2
title: Lending owner must hand over its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Redeemed loans settle only on the owner's signature; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  name: P2PLendingSecuritizeErc20
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3#code
  copies: 3
  family: 8f8059e520d2088cc072fb7cf7972896
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Hand ownership to a new key with propose_owner and claim_ownership before moving the owner's account to
  real code.
evidence_level: source
checks:
- id: redeemsig
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeBase.vy
  lines:
  - 352
  - 357
  has: ) == self.owner, "invalid redeem result sig"
  says: the redeem result's signer, recovered with ecrecover, must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: settle
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  lines:
  - 698
  - 699
  has: assert base._is_loan_redeem_concluded(loan, _vault, redeem_result), "redeem not concluded"
  says: settling a loan in redeem requires a valid signed redeem result
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  lines:
  - 720
  - 725
  has: base._send_collateral(loan.borrower, in_vault_collateral, _vault)
  says: settlement pays the lender and returns the borrower's collateral from its vault
  for:
  - whose
- id: propose
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  lines:
  - 457
  - 469
  has: base.proposed_owner = _address
  says: the owner can propose a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  lines:
  - 473
  - 484
  has: base.owner = msg.sender
  says: the proposed owner claims ownership and becomes the key redeem results are checked against
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  fn: owner()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  is: 1442
  says: the owner key has sent 1,442 transactions, so it is live
  for:
  - evidence-2
- id: team
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeErc20.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
- id: vaultcreate
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeBase.vy
  line: 516
  has: _vault = create_minimal_proxy_to(vault_impl_addr, salt=_salt)
  says: a borrower's first loan creates its vault from this address
  for:
  - what
- id: vaultneeded
  source: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  file: contracts/v1/P2PLendingSecuritizeBase.vy
  line: 508
  has: assert _vault.is_contract, "no vault exists for wallet"
  says: loan operations require the borrower's vault to exist
  for:
  - what
- id: nonce
  nonce: '0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3'
  is: 1
  says: the contract has created no vault, so no loan has been made through it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a86be5bc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract has never made a loan (its nonce is 1, and each loan deploys a vault), so
    it is dormant; the card should say no loan has been made and the owner would only need to rotate before loans
    start, instead of describing settlements as live with Activity not established. (the card was edited after this
    answer)'
- who: reader-18, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Zharta''s P2PLendingSecuritizeErc20 settles a loan whose collateral was redeemed only on a redeem
    result signed by the stored owner (ECDSA). The owner, a live account without code, can hand ownership to a new
    key with propose_owner and claim_ownership, so this is a stored signer with a working setter: moved from signer-upgrade-only
    to rotate-signer-before-migrating, INFORMATIONAL (PQ-17). Lender offer signatures fall back to ERC-1271 and
    are not affected. The refuter''s objection holds: the contract has made no loan (nonce 1, and a loan needs a
    vault created from this address, Base.vy lines 508 and 516). I added those checks and the sentence ''No loan
    has been made through it yet'', and shortened the first sentence to fit. The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The verified source requires the redeem result's signer to be the stored owner, and propose_owner/claim_ownership let that owner, a live account without code, hand the key on, so this is a migration notice with a working rotation (INFORMATIONAL, PQ-17). The nonce and the vault-creation lines back that no loan has been made yet."
  claims: "603fd074070e52300f325b6174f10e3124b0a13e8d97bfb576d394c6e26de824"
related: []
---

## What happens

Zharta's lending contract settles a loan whose collateral was redeemed only on a redeem result its owner signs with ECDSA. If the owner's account takes real code, those settlements fail until ownership moves to a new key; an EIP-7702 delegation keeps working. No loan has been made through it yet.

## Evidence

- The [verified source](https://etherscan.io/address/0xa86be5bc8ac3e7ca06d0f9daf370e2bd09925ff3#code) requires the recovered signer of a redeem result to equal the stored owner.
- The [owner](https://etherscan.io/address/0x5723759d679662cf931d686f129e3296d9545190) is an account without code that has sent 1,442 transactions; it can propose a new owner, who then claims.

## Reviewer notes

### Mechanism

settle_loan (Erc20.vy 684-740): for a loan in redeem (redeem_start > 0), _is_loan_redeem_concluded (Base.vy 493-503) calls _validate_redeem_result_sig (Base.vy 349-357), which recovers the signer of the redeem result with ecrecover and asserts it equals self.owner. liquidate_loan and transfer_loan pass a redeem result to the liquidation facet by delegatecall, which runs in this contract's storage and so compares with the same owner. propose_owner (owner only) and claim_ownership (the proposed address) replace the owner; both are plain calls, so an owner with real code can still hand over. Lender offers are not affected: _is_offer_signed_by_lender and _is_extension_offer_signed_by_lender ask a lender with code through ERC-1271 (Base.vy 303, 336).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the old claim that only an upgrade replaces the key: the key is the stored owner, replaced by propose_owner and claim_ownership (Erc20.vy 457-484); the address is not a proxy.
- Ruled out: lender signatures: a lender with code is asked through ERC-1271 (Base.vy 303-311 and 336-344), so a lender moving to real code keeps signing.
- Ruled out: KYC validations are checked by the external validator kyc_validator_addr, a contract of its own, not here.
- Ruled out: a rated issue: the redeem result is signed by the owner after the redemption, and the owner can sign it again with a new key, so no other party loses a signature it already acted on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
