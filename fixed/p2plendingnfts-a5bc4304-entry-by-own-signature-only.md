---
id: p2plendingnfts-a5bc4304-entry-by-own-signature-only
format: 2
title: Zharta NFT lenders whose accounts take real code can no longer make offers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a lender moves its account to real code; then that lender can make no new loans.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  name: P2PLendingNfts
  project: zharta
  label: 'deployed by Zharta: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xa5bc4304517f03db93f7b28c353ffb8b8973e496#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 118
impact: liveness
action: Tell lenders that their signed offers stop verifying once their account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  file: P2PLendingNfts.vy
  lines:
  - 949
  - 963
  has: ) == lender
  says: _is_offer_signed_by_lender recovers the offer hash with ecrecover and compares the result with the lender
    address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: create-sig
  source: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  file: P2PLendingNfts.vy
  line: 452
  has: assert self._is_offer_signed_by_lender(offer, offer.offer.lender), "offer not signed by lender"
  says: create_loan requires the offer to be signed by the lender it names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replace-sig
  source: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  file: P2PLendingNfts.vy
  line: 615
  has: assert self._is_offer_signed_by_lender(offer, offer.offer.lender)
  says: replace_loan requires the new offer to be signed by its lender
  for:
  - what
- id: replace-lender-sig
  source: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  file: P2PLendingNfts.vy
  line: 729
  has: assert self._is_offer_signed_by_lender(offer, offer.offer.lender)
  says: replace_loan_lender requires the new offer to be signed by its lender
  for:
  - what
- id: lender-funds
  source: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  file: P2PLendingNfts.vy
  line: 490
  has: self._transfer_funds(loan.lender, loan.borrower,
  says: the principal moves from the lender's wallet to the borrower
  for:
  - whose
- id: team
  source: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  file: P2PLendingNfts.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
- id: weth
  call: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  fn: payment_token()(address)
  args: []
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the loans are paid in WETH
  for:
  - what
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  is: '0'
  says: the contract holds no WETH
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: recent
  tx: '0x6f7245d18e2ff9408182dcc228a44ac6e60db3953c7b6d558f6befbeb9836bfc'
  to: '0xa5bc4304517f03db93f7b28c353ffb8b8973e496'
  ok: true
  says: a create_loan call with a lender's signed offer succeeded at block 26,436,922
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
- who: r-a5bc4304, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. This Zharta P2PLendingNfts copy 0xa5bc4304 starts a loan only from an
    offer whose ecrecover result equals the named lender (lines 452, 615, 729 and 949-963), with no ERC-1271 or
    direct-call path: a lender whose account takes real code can no longer lend, PQ-21, INFORMATIONAL; existing
    loans still pay it. The path is live (no pause; a create_loan succeeded at block 26,436,922). The author left
    the dossier''s replay uncited because the published record lacks it. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create_loan, replace_loan, replace_loan_lender (lines 452, 615, 729) need ecrecover == offer.lender (949-963), no ERC-1271 or pause; tx 0x6f72\u2026 calls create_loan (0xa1c7a567) and succeeded"
  claims: "eff6dbb3a248b5a51f6aa8225a77c5f238fa6bc9cb9d380557b53310de7e8902"
related: []
---

## What happens

Zharta's lending contract makes WETH loans against NFTs; each new loan needs an offer its lender signed with ECDSA. A lender whose account takes real code can no longer make offers; an EIP-7702 delegation keeps working. The contract is in use.

## Evidence

- [create_loan](https://etherscan.io/address/0xa5bc4304517f03db93f7b28c353ffb8b8973e496#code) requires the address recovered from the offer's signature to equal the lender the offer names.
- [A loan](https://etherscan.io/tx/0x6f7245d18e2ff9408182dcc228a44ac6e60db3953c7b6d558f6befbeb9836bfc) started from a lender's signed offer shortly before the block.

## Reviewer notes

### Mechanism

create_loan (line 452), replace_loan (line 615) and replace_loan_lender (line 729) all assert _is_offer_signed_by_lender, which recovers the EIP-712 offer hash with ecrecover and compares it with offer.lender (lines 949-963). The loan's lender is offer.lender (line 476) and the principal moves from the lender's wallet by transferFrom (line 490), so the contract holds no WETH itself. No function starts a loan without a lender's ECDSA offer, and there is no ERC-1271 or code-size branch. Other guards on the path: offer expiration, the payment token (WETH), the collection status read from the P2P control contract, and the per-offer revoked flag and size counter; there is no pause flag. A loan created from a signed offer at block 26,436,922 shows the path is live at the block. Under EIP-8151 a lender whose account has real code recovers to nothing, so its offers fail every one of these checks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for lenders with code: _is_offer_signed_by_lender has none (lines 949-963).
- Ruled out: a direct path: every function that starts a loan requires the lender's signed offer (lines 452, 615, 729); no function lets a lender lend by calling itself.
- Ruled out: a rated issue: settle_loan pays the lender by token transfer with a pending-transfers fallback, and claim_defaulted_loan_collateral is a direct call by the lender (line 572), so loans already made do not depend on the signature. revoke_offer also needs the signature (line 848), but an offer of a lender with real code also fails create_loan, so nothing is lost. The lender's new code must accept ERC-721 safe transfers to receive defaulted collateral; that is not an EIP-8151 effect.
- Ruled out: a replay: the dossier lists transaction 0x6f72… (eip8151 run ok, eip8151_signer_code run reverts), but the study's published replay record does not hold it, so it is not cited and the evidence level is source.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
