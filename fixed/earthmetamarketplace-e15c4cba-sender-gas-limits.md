---
id: earthmetamarketplace-e15c4cba-sender-gas-limits
format: 2
title: Earthmeta marketplace trades sent with tight gas limits revert after EIP-8151
status: candidate
severity: LOW
justification: About half its direct trades (24 of 49) go out 2,842-2,847 above the least that passes, less than
  a recovery adds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  project: earthmeta
  name: EarthmetaMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e#code
  proxy_of: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 921
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the app and users' wallets estimate fill, fillWithEmt and acceptOffer gas under EIP-8151 rules once
  it activates.
evidence_level: executed
checks:
- id: impl
  storage: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000074149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  says: the proxy runs EarthmetaMarketplace 0x74149f6d
  for:
  - what
- id: impl-later
  storage: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  at: 26538999
  is: '0x00000000000000000000000074149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  says: the implementation is unchanged at block 26,538,999
  for:
  - notes
- id: fill
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  lines:
  - 145
  - 146
  has: bytes32 h = _verifyListing(order, sig);
  says: fill verifies the seller's signed listing
  for:
  - action
  - what
- id: fill-emt
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  lines:
  - 192
  - 197
  has: bytes32 h = _verifyListing(order, sig);
  says: fillWithEmt verifies the seller's signed listing
  for:
  - action
  - what
- id: accept
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  lines:
  - 218
  - 219
  has: bytes32 h = _verifyOffer(order, sig);
  says: acceptOffer verifies the buyer's signed offer
  for:
  - action
  - what
- id: check-order
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  line: 562
  has: if (ECDSA.recover(_hashTypedDataV4(h), sig) != maker) revert BadSignature();
  says: each order is checked with one ECDSA recovery
  for:
  - evidence-3
  - justification
  - what
- id: recover
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover builtin, with no fixed gas amount
  for:
  - evidence-3
  - justification
  - what
- id: tx-tight
  tx: '0x47bac3fe30d2004e5c391e15f47b59d9143563a74eb76e5698f885573298db86'
  to: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  ok: true
  says: the acceptOffer sent with limit 390,299 (least passing 387,456) succeeded at the proxy
  for:
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0x47bac3fe30d2004e5c391e15f47b59d9143563a74eb76e5698f885573298db86'
  run: today
  ok: true
  says: it passes as sent today
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0x47bac3fe30d2004e5c391e15f47b59d9143563a74eb76e5698f885573298db86'
  run: eip8151
  ok: false
  says: it reverts as sent under EIP-8151
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-fill
  tx: '0xa06955fe4f78f14720512ed2212cf424857789741c4cff4acdada03525664a11'
  to: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  ok: true
  says: a fill sent 2,842 above the least that passes (bisect) succeeded at the proxy
  for:
  - evidence-2
  - what
- id: tx-fill-emt
  tx: '0x771335ffef8cb431bcba1ca75f60e394b1b5b3d602270ad3a779ae0d0d4084c7'
  to: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  ok: true
  says: a fillWithEmt sent 2,847 above the least that passes (bisect) succeeded at the proxy
  for:
  - evidence-2
  - what
- id: escrow
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  line: 287
  has: usdt.safeTransferFrom(usdtPayer, address(this), priceUSDT);
  says: a USDT trade's payment stays in the marketplace; the seller is paid in EMT
  for:
  - whose
- id: sweep
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  lines:
  - 453
  - 454
  has: usdt.safeTransfer(treasury, amount);
  says: the held USDT is swept only to the operator's treasury
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  is: '922300000'
  says: the marketplace holds 922.30 USDT
  for:
  - whose
- id: not-paused
  call: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  fn: paused()(bool)
  is: 'false'
  says: the marketplace is not paused
  for:
  - notes
- id: uups
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  line: 600
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: upgrades are open to the default admin role
  for:
  - notes
- id: team
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: marketplace/EarthmetaMarketplace.sol
  line: 21
  has: '@author EarthMeta 2026.'
  says: the contract's author line names EarthMeta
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
- who: r-e15c4cba, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''Senders set gas limits about 2,843 above the least that passes'' overstates it. Say:
    ''24 of the 49 trades sent to it directly went out 2,842 to 2,847 gas above the least that passes; such a trade
    reverts under EIP-8151, which adds more than that. The other 25 carried 44,109 or more and pass.''; justification:
    ''Trades go out about 2,843 gas above the least that passes'' should read ''About half of its direct trades
    (24 of 49) go out 2,842-2,847 gas above the least that passes, less than a re (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (EarthMeta marketplace proxy; the failing transactions'' contract): each
    trade recovers one order signer (cold, +3,100) with no fixed gas; 24 of 49 direct trades went out 2,842-2,847
    above the least that passes (author''s and refuter''s bisects); the replay of 0x47bac3fe fails under EIP-8151;
    sale proceeds sweepable only to the treasury (operator). LOW PQ-18, liveness, candidate (no more-gas run). Refuter''s
    wording fixes (not every trade is tight) applied by the reader; resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "fe14017a26d6accfe3a2e982464826f8cb11e8dea18f842758f0aafbea51eab0"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: earthmeta: EarthmetaMarketplace.sol:21 reads \"@author EarthMeta 2026.\"; 16 checks and the header facts hold on the node, 2 replays or refs not re-run here"
  claims: "4e32c425eb3fa45cca66100d401e7e6ba4d74210d8648e94d53bc900213fbaab"
related: []
---

## What happens

This marketplace settles each NFT trade on one ECDSA-signed listing or offer (fill, fillWithEmt, acceptOffer). 24 of the 49 trades sent to it directly went out 2,842 to 2,847 above the least that passes; under EIP-8151 such a trade reverts.

## Evidence

- [This acceptOffer](https://etherscan.io/tx/0x47bac3fe30d2004e5c391e15f47b59d9143563a74eb76e5698f885573298db86), sent 2,843 above the least that passes, succeeds today and reverts replayed under EIP-8151.
- This [fill](https://etherscan.io/tx/0xa06955fe4f78f14720512ed2212cf424857789741c4cff4acdada03525664a11) and this [fillWithEmt](https://etherscan.io/tx/0x771335ffef8cb431bcba1ca75f60e394b1b5b3d602270ad3a779ae0d0d4084c7) went out 2,842 and 2,847 above it.
- [_checkOrder](https://etherscan.io/address/0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e#code) recovers the order's signer with ECDSA.recover, which calls ecrecover with no fixed gas amount.

## Reviewer notes

### Mechanism

fill, fillWithEmt and acceptOffer (EarthmetaMarketplace.sol lines 145-148, 192-199, 218-222) each verify one signed order in _checkOrder (line 562): OZ ECDSA.recover, which calls the ecrecover builtin (ECDSA.sol line 190) with no fixed gas amount, against the order's maker or taker. The rest of _settle reads the NFT owner, the oracle and the hub's royalties and moves USDT, EMT and the NFT; it holds no other recovery, so each trade makes one recovery. Gas margins, by eth_call bisect at the block before each transaction, from the original sender with the same calldata and value 0: all 24 settlement transactions sent straight to the proxy with a limit under 20,000 above gas used passed at 2,842 to 2,847 below their limit: 0x09d2154c (acceptOffer, 10 transactions, including 0x47bac3fe at 390,299 against 387,456), 0xcec46407 (fillWithEmt, 6), 0x7c6c7b2c (fill, 4) and one each from 0x0b259b97 (fill), 0x2d36a91a, 0xde0dc247 and 0xf001150f (fillWithEmt). The proxy's logs from deployment (block 25,725,735) to the block hold 41 Filled and 12 OfferAccepted events. Only 0x47bac3fe has a replay: it passes today and reverts under EIP-8151. Trades before block 26,220,798 ran earlier implementations; the implementation is 0x74149f6d at the block and at block 26,538,999. Upgrades are open to DEFAULT_ADMIN_ROLE (line 600).

### Checks

- Team: line 21 of EarthmetaMarketplace.sol in the verified source reads "@author EarthMeta 2026.".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls the ecrecover builtin, which forwards no fixed gas amount; the failure comes from the sender's limit.
- Ruled out: the signers' migration notice: the replay 0x746df6fe (fillWithEmt, a wide limit) passes under EIP-8151 and fails only with real code at the signer; that is a separate signed-order notice, not this card.
- Ruled out: trades relayed through other contracts (EntryPoint 0x5ff137d4, 0xa024ae10, 0xccc88a9d, 0x5567954c): each had over 190,000 gas spare at the outer call and was not bisected; any tight limit there belongs to that contract.
- Ruled out: a paused market: paused() is false at the block.

### Questions

- No eip8151_more_gas replay exists for 0x47bac3fe or the other tight trades; that a higher limit fixes them rests on ECDSA.recover calling ecrecover with no fixed gas amount (ECDSA.sol line 190). A more_gas run would confirm it and give the figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
