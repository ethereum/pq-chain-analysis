---
id: airswapexchange-8fd31210-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer sign orders here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; its tokens stay in its own account.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  name: AirSwapExchange
  code: verified
  code_url: https://etherscan.io/address/0x8fd3121013a07c57f0d69646e86e7a4880b467b7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that once their account has real code, they cannot sign orders here and orders they signed earlier
  stop filling.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  file: AirSwapExchange.sol
  line: 297
  has: require(ecrecover(prefixedHash, v, r, s) == makerAddress);
  says: an order counts only if ecrecover returns the maker named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validate-fill
  source: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  file: AirSwapExchange.sol
  line: 144
  has: bytes32 hash = validate(makerAddress, makerAmount, makerToken,
  says: fill checks the maker's signature before any transfer
  for:
  - action
  - evidence-2
  - what
- id: validate-cancel
  source: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  file: AirSwapExchange.sol
  line: 237
  has: bytes32 hash = validate(makerAddress, makerAmount, makerToken,
  says: cancel checks the same signature as fill
  for:
  - notes
- id: pull
  source: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  file: AirSwapExchange.sol
  line: 280
  has: require(ERC20(token).transferFrom(from, to, amount));
  says: tokens move directly between the parties' accounts with transferFrom
  for:
  - evidence-2
  - justification
  - what
- id: expiry
  source: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  file: AirSwapExchange.sol
  line: 134
  has: if (expiration < now) {
  says: each order carries its own expiry, checked in fill
  for:
  - what
- id: taker
  source: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  file: AirSwapExchange.sol
  line: 199
  has: if (takerAddress == msg.sender) {
  says: a token-for-token fill must be sent by the taker
  for:
  - notes
- id: code
  code: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  is: contract
  bytes: 4809
  says: the contract's code is in place at the block
  for:
  - what
- id: no-1271
  selector: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  fn: owner()
  absent: true
  says: the code has no owner getter
  for:
  - what
- id: no-pause
  selector: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x8fd3121013a07c57f0d69646e86e7a4880b467b7'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8fd31210-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    Makers whose accounts take real code can no longer sign or cancel orders; fill and cancel both need the signature
    and a maker cannot fill its own order. Live, with no owner or pause. Two refuters agreed; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fill and cancel both call validate (lines 144, 237), which requires ecrecover == makerAddress (line 297); no 1271 path, owner, pause or delegatecall; maker tokens move by transferFrom (line 280)"
  claims: "661f0d75dc95e0bddf4afa41b74c5f4ffca29ba6b7f49310c68bd66b4fb9e642"
related: []
---

## What happens

This exchange fills a token trade when someone sends an order its maker signed with ECDSA; it has no owner and no pause, and each order sets its own expiry. A maker whose account takes real code can no longer sign orders here (an EIP-7702 delegation still works); its tokens stay in its own account.

## Evidence

- [validate](https://etherscan.io/address/0x8fd3121013a07c57f0d69646e86e7a4880b467b7#code) accepts an order only if ecrecover returns its maker; the code has no ERC-1271 path.
- [fill](https://etherscan.io/address/0x8fd3121013a07c57f0d69646e86e7a4880b467b7#code) checks the signature, then pulls the maker's tokens straight to the taker with transferFrom.

## Reviewer notes

### Mechanism

fill (lines 120-223) rejects maker == taker and expired orders (line 134), then calls validate (line 144). validate (lines 285-300) hashes the order, adds the eth_sign prefix and requires ecrecover(...) == makerAddress (line 297). fill then marks fills[hash] and moves the maker's tokens to the taker with transferFrom (line 280); for token pairs the sender must be the taker (line 199), for ETH orders msg.value goes to the maker. cancel (lines 232-262) also calls validate (line 237) and needs msg.sender == makerAddress (line 242). The contract holds no deposits: tokens move between the two parties' accounts. Under EIP-8151 a maker with real code gets no recovery, so it can neither place nor cancel an order here; it can stop old orders by revoking its token approval. No owner, pause, upgrade or delegatecall: the path is live and nothing can change it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way for a maker to place an order: the only external functions are fill and cancel, and both call validate (lines 144, 237), so this is not a signed shortcut beside a direct call.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and the code has neither selector.
- Ruled out: a proxy or implementation: the source has no delegatecall and the code dispatches only fill, fills and cancel; the address runs its own code.
- Ruled out: an initializer: the contract has none and no constructor state.
- Ruled out: a contract-wide guard (pause, phase, cap, owner): none in the source; per-order guards only (expiry, fills[hash], taker match).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
