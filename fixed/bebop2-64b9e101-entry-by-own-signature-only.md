---
id: bebop2-64b9e101-entry-by-own-signature-only
format: 2
title: Takers whose accounts take real code can no longer sign Bebop2 orders
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the maker loses the trade, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  name: Bebop2
  code: verified
  code_url: https://etherscan.io/address/0x64b9e101944e39d5283924946f58c88a4f5680b7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell takers that once their account has real code they cannot sign orders here; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecdsa-1
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  line: 209
  has: address trader = ecrecover(h, v, r, s);
  says: assertValidOrder recovers the order's signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-2
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  line: 231
  has: address trader = ecrecover(h, v, r, s);
  says: assertValidOrder2 recovers the order's signer with ecrecover
  for:
  - action
- id: match-1
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  line: 211
  has: require(trader == order.taker_address, "Invalid signature");
  says: an order counts only if the recovered address is its taker
  for:
  - evidence-1
  - justification
  - what
- id: match-2
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  line: 233
  has: require(trader == order.taker_address, "Invalid signature");
  says: the second order type also needs the taker's own signature
  for:
  - what
- id: sender-1
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  line: 216
  has: require(msg.sender != trader, "Maker/taker must be different address");
  says: the taker cannot send its own order
  for:
  - evidence-1
  - justification
  - what
- id: settle-1
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  line: 268
  has: bytes32 h = assertValidOrder(order, sig, base_tokens, base_quantities);
  says: SettleOrder checks the taker's signature before any transfer
  for:
  - evidence-2
  - justification
  - what
- id: maker-pays
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  lines:
  - 271
  - 278
  has: makerTransferFunds( msg.sender, order.taker_address, order.quote_quantity, order.quote_token )
  says: the sender (the maker) pays the taker, so it loses the trade if the taker's signature fails
  for:
  - what
  - justification
- id: pull-1
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  lines:
  - 282
  - 284
  has: order.taker_address,
  says: SettleOrder pulls the taker's tokens from its own account to the sender with transferFrom
  for:
  - evidence-2
  - justification
- id: pull-2
  source: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  file: Bebop2.sol
  lines:
  - 324
  - 326
  has: order.taker_address,
  says: SettleOrder2 pulls the taker's tokens from its own account to the sender with transferFrom
  for:
  - notes
- id: code
  code: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  is: contract
  bytes: 6493
  says: the contract's code is in place at the block
  for:
  - what
- id: no-1271
  selector: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector does not appear in the code
  for:
  - action
- id: no-owner
  selector: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  fn: owner()
  absent: true
  says: the code has no owner getter
  for:
  - what
- id: no-pause
  selector: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x64b9e101944e39d5283924946f58c88a4f5680b7'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64b9e101, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bebop2 settles an order only when ecrecover returns the order''s taker, and refuses the taker as
    sender (line 216); no ERC-1271. A taker whose account takes real code can no longer have orders filled; its
    tokens stay in its own account. PQ-21, INFORMATIONAL, liveness. Refuter agreed with the first draft. Re-settled
    by the lead''s ruling of 2026-12-21 (#4194): a signer that cannot send the checking call itself is not covered,
    so the card says unfixed: no-vouch with a check of who sends. The taker-as-sender refusal (check sender-1) backs
    it; what-2 and the notes now say so.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch holds: assertValidOrder/2 require ecrecover == taker (Bebop2.sol 211, 233) and msg.sender != taker (216, 238), so the taker never sends the settle; no owner, pause or 1271"
  claims: "d3295265b59fa9455b204f91d9096f789fe0699a71b8375c252f05739dcaf38f"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends the settle and loses the trade if the taker's signature fails (it pays the taker and receives the taker's tokens, check maker-pays), so it can call the taker's wallet first and the wallet vouches for the signature."
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the maker loses the trade, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "f82a35e79397b786c66d17709477bdd585fc63ec10c9183f9a10738d838d38ba"
related: []
---

## What happens

Bebop2 settles a trade when the maker sends an order its taker signed with ECDSA; it has no owner, pause or upgrade. The maker sends and loses the trade if the taker's signature fails, so it can call the taker's wallet first; an EIP-7702 delegation still works.

## Evidence

- [assertValidOrder](https://etherscan.io/address/0x64b9e101944e39d5283924946f58c88a4f5680b7#code) accepts an order only if ecrecover returns its taker, and bars the taker from sending it.
- [SettleOrder](https://etherscan.io/address/0x64b9e101944e39d5283924946f58c88a4f5680b7#code) checks the signature, then pulls the taker's tokens straight to the sender with transferFrom.

## Reviewer notes

### Mechanism

SettleOrder (lines 262-299) and SettleOrder2 (lines 302-340) are the only functions that change state. Each calls assertValidOrder or assertValidOrder2 (lines 201-243), which hash the order under EIP-712, recover the signer with ecrecover (lines 209, 231) and require it to equal order.taker_address (lines 211, 233). They also require the sender to differ from that signer (lines 216, 238), an unexpired order and an unused hash. The settle function marks the hash used, pays the taker from the sender (transferFrom, or for ETH a 2,300-gas transfer of msg.value, line 254), then pulls the taker's tokens to the sender with transferFrom (lines 282-284, 324-326). The contract keeps no deposits: tokens move between the two parties' accounts on their approvals. Under EIP-8151 a taker with real code gets no recovery, so no order naming it settles unless the maker calls its wallet first. The maker sends the call and loses by it (it pays the taker and receives the taker's tokens, checks sender-1, maker-pays); under the owner's sender ruling it can call the taker's wallet first, whose code vouches: covered by the amended EIP-8151. The taker can still trade here as the sending side against another account's signed order, which needs no signature of its own. No owner, pause, upgrade or delegatecall: the path is live and nothing can change it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for takers with code: the code has neither isValidSignature selector nor the 0x1626ba7e or 0x20c13b0b magic values.
- Ruled out: a direct way for the taker to place its own order: the only state-changing functions are SettleOrder and SettleOrder2, both recover the taker's signature and both refuse the taker as sender (lines 216, 238).
- Ruled out: a contract-wide guard (owner, pause, phase): none in the source and no owner(), pause() or paused() selector in the code; the guards are per order (expiry, used hash).
- Covered by the amended text: the maker sends the settle and loses the trade if the taker's signature fails (checks sender-1, maker-pays), so it can call the taker's wallet first, whose code vouches.
- Ruled out: a lock through the 2,300-gas ETH payout to the taker (line 254): it runs inside the settle, so a taker that cannot take it makes the whole settle revert and the sender's ETH stays with the sender.
- Ruled out: a proxy or implementation: the address runs its own 6,493-byte code with no delegatecall in the source.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged by the sender ruling: the maker loses the trade, so it calls the taker's wallet first; covered, moves to fixed/.
