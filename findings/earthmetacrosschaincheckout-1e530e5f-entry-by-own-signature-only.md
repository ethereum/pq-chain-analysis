---
id: earthmetacrosschaincheckout-1e530e5f-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer sell through this checkout
status: confirmed
severity: INFORMATIONAL
justification: Only a seller that moves its own account to real code loses the sale; its NFT stays in its wallet
  and it can cancel.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  name: EarthmetaCrossChainCheckout
  project: earthmeta
  label: 'deployed by Earthmeta: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x1e530e5fd5c2419f2059151303cb0bc01841cf9d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell sellers to fill or cancel their listings before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: list-check
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/payments/EarthmetaCrossChainCheckout.sol
  lines:
  - 369
  - 370
  has: (address signer, , ) = ECDSA.tryRecover(IMarketplaceFillFor(MK).listingHash(order), sig); if (signer == address(0)
    || signer != order.maker) revert BadListingSig(signer);
  says: the fill recovers the listing's hash with ECDSA and requires the signer to be the listing's maker
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: bad-listing
  call: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  data: '0x05c4fe5400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: '0x0e3ad799'
  says: a buyListedFor with no signature reverts with BadListingSig, so the maker's signature is what the fill requires
  for:
  - evidence-1
- id: offchain-list
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: IMarketplace.sol
  lines:
  - 8
  - 9
  has: Listing and cancelling /// are gasless/off-chain (signatures); the only on-chain cost is the fill.
  says: listing and cancelling are off-chain signatures, and only the fill is on chain
  for:
  - action
  - evidence-2
  - justification
  - what
- id: maker-seller
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: IMarketplace.sol
  line: 12
  has: '@param maker The seller (and current NFT owner)'
  says: the listing's maker is the seller and current NFT owner
  for:
  - evidence-2
- id: caller-open
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/payments/EarthmetaCrossChainCheckout.sol
  lines:
  - 358
  - 362
  has: function buyListedFor( IMarketplace.Listing calldata order, bytes calldata sig, address buyer ) external
    nonReentrant {
  says: buyListedFor is external and checks no caller
  for:
  - notes
- id: merchant-role
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/payments/EarthmetaCrossChainCheckout.sol
  lines:
  - 456
  - 457
  has: (address signer, , ) = ECDSA.tryRecover(IPrimarySaleViews(PS).saleVoucherHash(v), merchantSig); if (signer
    == address(0) || !IPrimarySaleViews(PS).hasRole(Roles.MERCHANT_ROLE, signer)) {
  says: the voucher path compares the recovered merchant with a stored role in PrimarySale
  for:
  - notes
- id: author
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/payments/EarthmetaCrossChainCheckout.sol
  line: 36
  has: '@author EarthMeta 2026.'
  says: the verified source names EarthMeta as the author
  for:
  - project
- id: stopped
  call: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  fn: stopped()(bool)
  is: false
  says: the checkout is not stopped at the block
  for:
  - notes
- id: mk
  call: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  fn: MK()(address)
  is: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  says: the marketplace the checkout fills through is 0xE15c4CbA
  for:
  - notes
- id: logs-fill
  logs: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  topic: '0x09266b50e730222d9936bf06678531f4cd40e8663802169ff136a5e259588f01'
  from: 26364748
  to: 26364748
  min: 1
  says: this checkout emitted ListedBoughtFor at block 26,364,748, so a fill went through it
  for:
  - evidence-3
- id: tx-fill
  tx: '0x2036ef74ff6ce81dfc990bdc9e487388b9ce313a30d420dd2549a7f1e43feb25'
  to: '0x5567954cd026cebfe486062cb75848e0f1c12e58'
  ok: true
  says: the transaction that carried the fill succeeded
  for:
  - evidence-3
- id: fillfor
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/payments/EarthmetaCrossChainCheckout.sol
  line: 384
  has: 'try IMarketplaceFillFor(MK).fillFor{gas: forward}(order, sig, buyer) {'
  says: the NFT moves only in the marketplace's fillFor, called after the maker's signature is checked
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The checkout fills a marketplace listing only when the listing''s maker signed it with ECDSA, and
    a seller lists off chain by signing, so a seller whose account takes real code can no longer have a listing
    filled through this checkout while an EIP-7702 delegation keeps working: a migration notice, INFORMATIONAL under
    PQ-21. The same seller''s listing is carded at the marketplace 0xe15c4cba, a separate contract; this card is
    the checkout''s own check. The study''s replay of 0x2036ef74 is named in the ruled-out notes but not cited,
    because the same transaction also calls the marketplace with the same maker signature. The refuter agreed and
    the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fill recovers the listing hash with ECDSA and requires order.maker (lines 369-370); the checkout is live (not stopped, a fill at block 26,364,748) and the marketplace has no listing selector, so no direct call places an order."
  claims: "58d5699e1b6ebe8f5bceca87efe352011177862a153a6dc67c36e67c1ef48e2f"
related: []
---

## What happens

This checkout fills a marketplace listing for a buyer only when the listing's maker signed it with ECDSA; a seller lists off chain by signing, with no direct call. A seller whose account takes real code can no longer have a listing filled here; an EIP-7702 delegation keeps working.

## Evidence

- [buyListedFor](https://etherscan.io/address/0x1e530e5fd5c2419f2059151303cb0bc01841cf9d#code) recovers the listing's hash and reverts unless the signer is the listing's maker.
- [The marketplace interface](https://etherscan.io/address/0x1e530e5fd5c2419f2059151303cb0bc01841cf9d#code) records that listing is off-chain by signature and only the fill is on chain, so no direct call places an order.
- [A fill on 2026-11-07](https://etherscan.io/tx/0x2036ef74ff6ce81dfc990bdc9e487388b9ce313a30d420dd2549a7f1e43feb25) went through this checkout for a listing its maker signed.

## Reviewer notes

### Mechanism

buyListedFor (EarthmetaCrossChainCheckout.sol lines 358-403) is the buyer's fill: it requires the listing's maker to have signed the marketplace's EIP-712 listing hash (lines 369-370: ECDSA.tryRecover(IMarketplaceFillFor(MK).listingHash(order), sig) must give order.maker, else BadListingSig), then pulls USDT from the caller and calls the marketplace's fillFor. Listing is an off-chain signature (IMarketplace.sol lines 8-9), so a seller has no direct call that places an order. Under EIP-8151 the recovery gives nothing once the maker's account has real code, so every fill of its listing through this checkout reverts at BadListingSig before any transfer (fillFor is at line 384, after the check); the checkout never holds the NFT and the seller keeps it. The voucher in buyPrimaryFor is separate: the recovered merchant is checked against PrimarySale's MERCHANT_ROLE (lines 456-457), a stored role set, the rotate-signer row here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the seller: listing and cancelling are off-chain signatures (IMarketplace.sol lines 8-9) and the checkout has no function that places a listing.
- Ruled out: an ERC-1271 path: the checkout calls ECDSA.tryRecover only (line 369); no code check or second signature scheme.
- Ruled out: the buyer's own signature: buyListedFor checks no caller (lines 358-362) and the buyer is an argument; the caller pays and anyone may call, so the buyer's entry is not signature-gated.
- Ruled out: the merchant-signed voucher in buyPrimaryFor: the recovered merchant must hold PrimarySale's MERCHANT_ROLE (lines 456-457), a stored role set that grantRole and revokeRole replace; that is the rotate-signer row here, not this card.
- Ruled out: the same seller listing at the marketplace 0xE15c4cba3374C90C9dF13F34CfAc960f4568F681, which checks the same maker signature and has its own card (earthmetamarketplace-e15c4cba-entry-by-own-signature-only); this card is the checkout's own check.
- Ruled out: a rated signature-rechecked finding: the buyer paid before the fill, but the maker can take the listing back without migrating (a cancel, IMarketplace.sol lines 8-9), so migrating adds nothing.
- Ruled out: the study's replay of 0x2036ef74ff6ce81dfc990bdc9e487388b9ce313a30d420dd2549a7f1e43feb25: it fails under EIP-8151 with code at the signer, but the transaction also calls the marketplace's fillFor with the same signature, so it does not show this contract's check fails; not cited.
- Ruled out: a closed path: stopped() is false at the block (check), so both buy entries are live; the guardian's stop is one-way and was not used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
