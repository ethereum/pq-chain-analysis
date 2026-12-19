---
id: settlementsale-4a120309-sender-gas-limits
format: 2
title: 'SettlementSale clone: bids estimated before EIP-8151 can run out of gas'
status: candidate
severity: LOW
justification: 'Each bidder''s gas limit decides it: bids estimated after activation carry the new cost; a failed
  bid can be resent.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a120309140c49203f884bbae4907876d95191b7'
  name: SettlementSale
  project: echo
  code: verified
  code_url: https://etherscan.io/address/0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee#code
  proxy_of: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  copies: 1
  upgradeable: 'no'
value:
  usd: 286435
  whose: users
  basis: held
activity: {}
impact: liveness
action: Bidders re-estimate gas after activation; resend a bid that ran out of gas before its permit expires, or
  get a new permit.
evidence_level: executed
checks:
- id: clone-code
  bytecode: '0x4a120309140c49203f884bbae4907876d95191b7'
  has: 363d3d373d3d3d363d73b8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee5af43d82803e903d91602b57fd5bf3
  says: the clone delegates to the sale code with all available gas (GAS DELEGATECALL) and reverts if that call
    fails
  for:
  - justification
  - what
- id: bid-fn
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/SettlementSale.sol
  lines:
  - 651
  - 652
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: a bid goes through _processBid with the purchase permit and its signature
  for:
  - justification
  - what
- id: sender
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/SettlementSale.sol
  line: 756
  has: if (permit.wallet != msg.sender) {
  says: the bidder named in the permit sends the bid itself
  for:
  - action
  - justification
  - what
  - whose
- id: expiry
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/SettlementSale.sol
  line: 752
  has: if (permit.expiresAt <= block.timestamp) {
  says: a purchase permit stops working at its expiry
  for:
  - action
- id: recover
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/permits/PurchasePermitV3.sol
  line: 40
  has: return ECDSA.recover(digest(permit), signature);
  says: the permit signer is recovered with ECDSA
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecrecover
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which gives the precompile all remaining gas
  for:
  - evidence-3
  - justification
  - what
- id: match
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/SettlementSale.sol
  lines:
  - 760
  - 761
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the recovered address must hold the purchase permit signer role
  for:
  - evidence-3
- id: signer-code
  code: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: empty
  says: the permit signer has no code
  for:
  - evidence-1
- id: tx1
  tx: '0x36d8c03193933a5024c8c7080135d1ee01851eeb899d3411820a8cc3fe3fc6e5'
  to: '0x4a120309140c49203f884bbae4907876d95191b7'
  ok: true
  says: the first bid was sent to this clone and succeeded
  for:
  - evidence-1
  - what
  - whose
- id: tx2
  tx: '0xc8867e4e3d68de5ba2cfd7bbe9f3a8cdb22560bbd773fed5b0b9249c316f7bb1'
  to: '0x4a120309140c49203f884bbae4907876d95191b7'
  ok: true
  says: the second bid was sent to this clone and succeeded
  for:
  - evidence-2
  - what
  - whose
- id: r1-today
  replay: '0x36d8c03193933a5024c8c7080135d1ee01851eeb899d3411820a8cc3fe3fc6e5'
  run: today
  ok: true
  says: the first bid succeeds on the fork as it did on chain
  for:
  - evidence-1
  - what
- id: r1-8151
  replay: '0x36d8c03193933a5024c8c7080135d1ee01851eeb899d3411820a8cc3fe3fc6e5'
  run: eip8151
  ok: false
  says: the first bid fails under EIP-8151 as sent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r1-deleg
  replay: '0x36d8c03193933a5024c8c7080135d1ee01851eeb899d3411820a8cc3fe3fc6e5'
  run: eip8151_signer_delegated
  ok: false
  says: it fails under EIP-8151 also with the signer delegated, where the signature still recovers
  for:
  - evidence-1
  - what
- id: r2-today
  replay: '0xc8867e4e3d68de5ba2cfd7bbe9f3a8cdb22560bbd773fed5b0b9249c316f7bb1'
  run: today
  ok: true
  says: the second bid succeeds on the fork as it did on chain
  for:
  - evidence-2
  - what
- id: r2-8151
  replay: '0xc8867e4e3d68de5ba2cfd7bbe9f3a8cdb22560bbd773fed5b0b9249c316f7bb1'
  run: eip8151
  ok: false
  says: the second bid fails under EIP-8151 as sent
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender1-code
  code: '0x03c8a277454905c5a5fa4b369d60e5dbbb8f5f67'
  is: empty
  says: the first bid's sender has no code
  for:
  - notes
- id: sender2-code
  code: '0x76ab0f1b0d64f546fd84fe95d6db3f6b90e2ff57'
  is: delegation
  says: the second bid's sender holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: stage
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: stage()(uint8)
  is: 1
  says: the sale is in its Commitment stage, taking bids
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 a successful recovery costs more than today
  for:
  - what
- id: team
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: 'src/sales/SettlementSale.sol'
  line: 122
  has: '@custom:security-contact security@echo.xyz'
  says: 'the contract''s security contact is at echo.xyz'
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
- who: r-4a120309-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: SettlementSale clone taking bids (32 bids 26,403,617-26,434,206; not paused).
    Each bid has one permit recovery; bidders'' wallets estimate limits per call. Replays 0x36d8...f6e5 (limit 118,904,
    used 116,810) and 0xc886...7bb1 (limit 208,985) fail under EIP-8151 alone by running out of gas inside the clone''s
    delegatecall (the revert below the limit matches the 1/64 reserve); no fixed gas on the path. LOW PQ-18, liveness,
    candidate (no more-gas run). Narrowed to bids estimated before activation with little spare; action: re-estimate,
    resend before the permit expires or get a new permit. Supersedes the removed implementation card. Refuter agreed
    with no objection.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team echo: SettlementSale.sol line 122 of the verified source reads \"@custom:security-contact security@echo.xyz\"; the card's other checks still hold on the node."
  claims: "d917fbf8c5b22015c434253748aeb2b198387644c7e543724d8e29ed143fe28f"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: echo: SettlementSale.sol:122 reads \"@custom:security-contact security@echo.xyz\"; 14 checks and the header facts hold on the node, 6 replays or refs not re-run here"
  claims: "f202afb6fcc3c82597d4d1b296a8d84aa9cd15170b842b685f8240166567caca"
related: []
---

## What happens

Bidders send their own bids; each bid recovers one ECDSA permit signature, and the clone forwards nearly all its gas to the sale code. Under EIP-8151 a recovery costs more: bids whose gas limit was estimated before activation with little spare, and mined after it, fail, as two replayed bids do.

## Evidence

- A [real bid](https://etherscan.io/tx/0x36d8c03193933a5024c8c7080135d1ee01851eeb899d3411820a8cc3fe3fc6e5) succeeds today and reverts under EIP-8151 as sent, also with the permit signer delegated, so its signature still recovers.
- A [second bid](https://etherscan.io/tx/0xc8867e4e3d68de5ba2cfd7bbe9f3a8cdb22560bbd773fed5b0b9249c316f7bb1) from another bidder succeeds today and reverts under EIP-8151 as sent.
- [_validatePurchasePermit](https://etherscan.io/address/0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee#code) recovers the permit signer with the ecrecover builtin, which gets all remaining gas.

## Reviewer notes

### Mechanism

The clone DELEGATECALLs SettlementSale 0xb856…43ee with GAS: the sale code gets 63/64 of the gas and the clone reverts if that call fails. Every bid on record calls replaceBidWithApproval (selector 0xd12cf2c5), whose caller must be the permit's wallet (756); it recovers the signer once with ECDSA.recover (PurchasePermitV3.sol 40; ecrecover builtin) and pulls USDC or USDT with transferFrom; no ERC-20 permit. Replays: 0x36d8…f6e5 (sender 0x03c8…5f67, limit 118,904): today 116,810; EIP-8151 reverts at 117,016, also with the signer delegated; with code at the signer at 47,870. 0xc886…7bb1 (sender 0x76ab…ff57, limit 208,985): today 201,181; EIP-8151 reverts at 205,706. The unused 1,888 and 3,279 are close to 1/64 of each limit (1,858, 3,265): an out-of-gas inside the delegated call leaves the clone's reserve. Identical bids from 0x03c8…5f67 got identical limits (118,904 for 116,810 used): its wallet sets each limit from an estimate.

### Checks

- Team: SettlementSale.sol line 122 reads "security@echo.xyz".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is the ecrecover builtin with all remaining gas, and the clone delegates with GAS.
- Ruled out: a bundled signed step: both bids call replaceBidWithApproval, which checks only the purchase permit; the token transferFrom checks no signature.
- Ruled out: code at a signer: the permit signer 0x9a19…e24c has no code; the EIP-8151 run with the signer delegated, where the signature still recovers, also reverts.
- Ruled out: a revert that is not about gas: the unused gas in both replays is close to the clone's 1/64 reserve, and the signature-check failure stops far earlier, at 47,870 gas; without a trace or a more-gas run this rests on that arithmetic.
- Ruled out: a lasting stop: of the 32 bids from block 26,400,368 to the block, 11 (senders 0x03c8…5f67, 0x76ab…ff57, 0xccc2…95b9, 0x22d2…0abc, 0x2eff…61ea) kept less than 12,000 gas spare, the other 21 at least 24,553.
- Ruled out: a figure for the shortfall: no eip8151_more_gas run exists, so no measured figure exists and the card stays a candidate.
- Ruled out: the signer's migration notice is the separate card settlementsale-4a120309-rotate-signer-before-migrating.
- Ruled out: the pre-review card settlementsale-b8563f7b-sender-gas-limits named the implementation for these bids; that row was removed in this review (#128) and this clone carries the card.

### Questions

- No eip8151_more_gas run exists. Please replay 0x36d8c03193933a5024c8c7080135d1ee01851eeb899d3411820a8cc3fe3fc6e5 and 0xc8867e4e3d68de5ba2cfd7bbe9f3a8cdb22560bbd773fed5b0b9249c316f7bb1 with run eip8151_more_gas: success confirms that a higher limit fixes them, and its gas used minus today's (116,810 and 201,181) measures how much more each bid needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
