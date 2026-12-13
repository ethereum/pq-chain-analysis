---
id: p2plendingnfts-5f19431b-entry-by-own-signature-only
format: 2
title: Lenders whose accounts take real code can no longer make NFT loan offers
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a lender moves its account to real code; it then cannot lend, and keeps its
  loans.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  name: P2PLendingNfts
  project: zharta
  label: 'deployed by Zharta: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x5f19431bc8a3eb21222771c6c867a63a119deda7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 121
impact: liveness
action: Tell lenders to make offers from accounts without real code, or accept ERC-1271 offers in a new deployment.
evidence_level: source
checks:
- id: sig
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  lines:
  - 949
  - 963
  has: ) == lender
  says: the lender check is an ecrecover of the EIP-712 offer signature compared with the lender address, with no
    ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: create
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  line: 452
  has: assert self._is_offer_signed_by_lender(offer, offer.offer.lender), "offer not signed by lender"
  says: create_loan requires the lender's signed offer
  for:
  - action
  - justification
  - what
- id: replace
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  line: 615
  has: assert self._is_offer_signed_by_lender(offer, offer.offer.lender), "offer not signed by lender"
  says: replace_loan requires the new lender's signed offer
  for:
  - what
- id: replacelender
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  line: 729
  has: assert self._is_offer_signed_by_lender(offer, offer.offer.lender), "offer not signed by lender"
  says: replace_loan_lender requires the new lender's signed offer
  for:
  - what
- id: checkuser
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  lines:
  - 1175
  - 1176
  has: return msg.sender == user or (self.authorized_proxies[msg.sender] and user == tx.origin)
  says: acts on existing loans are checked on the caller, not a signature
  for:
  - justification
- id: repay
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  line: 542
  has: self._send_funds(loan.lender, loan.amount + interest - settlement_fees_total + borrower_broker_fee_amount)
  says: settling a loan pays the lender
  for:
  - justification
  - what
- id: sendfunds
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  lines:
  - 1096
  - 1110
  has: self.pending_transfers[_to] += _amount
  says: a failed payment is credited to pending_transfers for the payee to claim
  for:
  - what
- id: default
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  line: 572
  has: assert self._check_user(loan.lender), "not lender"
  says: claiming a defaulted loan's collateral is a direct call of the lender
  for:
  - justification
- id: fullgas
  bytecode: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  has: 6106e060015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - notes
- id: tx
  tx: '0x2574662f44b2ead3ac591dfb868e0af7ed1fd0f9aa9dd6cc525883f39acf201d'
  to: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  ok: true
  says: a replace_loan call on a lender's signed offer succeeded at block 26,375,835 (2026-11)
  for:
  - evidence-2
  - what
  - whose
- id: collection
  call: '0xa11704b3dd545dc0771d9a9c5572064db2a5c062'
  fn: get_collection_status(bytes32)(address,bytes32)
  args:
  - '0x6851be8034cddeef9cc75cc242f6b3803cdcfed6927004a9b209950f54c0d073'
  is:
  - '0xE012Baf811CF9c05c408e879C399960D1f305903'
  - '0x5a4a2bd20c609f9ef8a5159a4cd1753adf47ae5b4286d8bdc2d78930dac53288'
  says: the Koda collection used in that refinancing is still whitelisted at the block
  for:
  - what
- id: koda
  call: '0xe012baf811cf9c05c408e879c399960d1f305903'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  is: '8'
  says: the contract holds 8 Koda NFTs
  for:
  - whose
- id: kodaone
  call: '0xe012baf811cf9c05c408e879c399960d1f305903'
  fn: ownerOf(uint256)(address)
  args:
  - '1011'
  is: '0x5F19431BC8A3eb21222771c6C867a63a119DeDA7'
  says: Koda 1011, the collateral of the refinanced loan, is held here for its borrower
  for:
  - whose
- id: team
  source: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  file: P2PLendingNfts.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
- id: nopause
  selector: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  fn: paused()
  absent: true
  says: the contract has no paused() flag
  for:
  - what
- id: nopause2
  selector: '0x5f19431bc8a3eb21222771c6c867a63a119deda7'
  fn: pause()
  absent: true
  says: the contract has no pause() function
  for:
  - what
- id: ctlowner
  call: '0xa11704b3dd545dc0771d9a9c5572064db2a5c062'
  fn: owner()(address)
  is: '0x5723759D679662cf931d686f129E3296D9545190'
  says: the control contract's owner at the block, the same account as this contract's owner
  for:
  - notes
- id: ownerlive
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  min: 1442
  says: that owner is an account that has sent 1,442 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f19431b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Zharta''s P2PLendingNfts 0x5f19431b opens or refinances a loan only
    on an offer whose ecrecover result equals the lender (P2PLendingNfts.vy lines 949-963), with no ERC-1271 or
    direct-call path: a lender whose account takes real code can no longer lend, PQ-21, INFORMATIONAL; existing
    loans still pay it. Lending is live: no pause, USDC not paused, the Koda collection whitelisted. The author
    left the dossier''s replay uncited because the published record lacks it. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create_loan, replace_loan and replace_loan_lender (lines 452, 615, 729) only accept offers whose ecrecover equals the lender (949-963); no pause, Koda whitelisted, replace_loan tx succeeded"
  claims: "69bfb168791406f53e63ddce57b65ca57982e43bad05d1cbf993dd82ddbd191e"
related: []
---

## What happens

Zharta's NFT lending contract opens a loan only on an offer the lender signed with ECDSA. A lender whose account takes real code can no longer lend; an EIP-7702 delegation still works, and repaid loans still pay it. Lending is live: there is no pause, and an offer refinanced a loan in November.

## Evidence

- [_is_offer_signed_by_lender](https://etherscan.io/address/0x5f19431bc8a3eb21222771c6c867a63a119deda7#code) compares the ecrecover of the offer signature with the lender, with no other path.
- [A refinancing](https://etherscan.io/tx/0x2574662f44b2ead3ac591dfb868e0af7ed1fd0f9aa9dd6cc525883f39acf201d) on a lender's signed offer succeeded here in November.

## Reviewer notes

### Mechanism

create_loan (line 452), replace_loan (line 615) and replace_loan_lender (line 729) each assert _is_offer_signed_by_lender(offer, offer.offer.lender), which returns ecrecover(EIP-712 digest of the offer, v, r, s) == lender (lines 949-963). The lender is taken only from the signed offer; no function creates a loan or an offer by a direct call of the lender, and there is no ERC-1271 or code-size branch. The recovery forwards all remaining gas (STATICCALL with GAS to address 1 in the runtime code), so the higher price alone breaks nothing. Under EIP-8151 a lender whose account has real code recovers to nothing, so its offers cannot be used. Acts on existing loans use _check_user (lines 1175-1176), a msg.sender check: settle_loan pays the lender through _send_funds, which falls back to pending_transfers if the USDC transfer fails, and claim_defaulted_loan_collateral is a direct call of the lender. State at the block: the source has no pause flag; the payment token is the immutable USDC; the collection of the November transaction (Koda) is whitelisted in the control contract, whose owner (the same EOA as this contract's owner, 1,442 transactions) can change the whitelist; offers expire on their own timestamp. The contract holds 8 Koda NFTs as borrowers' collateral.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for lenders with code: _is_offer_signed_by_lender is a bare ecrecover comparison (lines 949-963).
- Ruled out: a direct path for a lender to lend: every function that creates a loan takes the lender from a signed offer (lines 452, 615, 729).
- Ruled out: funds locked: repayments are pushed to the lender or credited to pending_transfers (line 542, _send_funds), and claiming a defaulted loan is a direct call (line 572); claimed collateral goes by safeTransferFrom, so a lender's new code must accept ERC-721 transfers, which is not an EIP-8151 effect.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas.
- Ruled out: a dormant path: no pause exists, the Koda collection is whitelisted at the block, and the study's traces show 14 recoveries in the two weeks before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
