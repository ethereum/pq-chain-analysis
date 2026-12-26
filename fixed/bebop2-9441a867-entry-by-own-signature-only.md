---
id: bebop2-9441a867-entry-by-own-signature-only
format: 2
title: Takers whose accounts take real code can no longer sign swap orders here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a taker with real code; the maker sends and loses the swap, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  name: Bebop2
  code: verified
  code_url: https://etherscan.io/address/0x9441a867aa68c8a5322f99b6bd6881cc175775c2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell takers that they cannot sign orders here once their account has real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  line: 265
  has: address trader = ecrecover(h, v, r, s);
  says: the order's signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  line: 267
  has: require(trader == order.taker_address, "Invalid signature");
  says: the recovered address must equal the taker named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match2
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  lines:
  - 287
  - 289
  has: require(trader == order.taker_address
  says: the many-to-one order makes the same comparison
  for:
  - action
  - what
- id: match3
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  lines:
  - 313
  - 315
  has: require(trader == order.taker_address
  says: the one-to-many order makes the same comparison
  for:
  - action
  - what
- id: barred
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  line: 268
  has: require(msg.sender != trader
  says: the taker who signed may not be the caller
  for:
  - evidence-1
  - what
- id: barred2
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  line: 298
  has: require(msg.sender != trader
  says: the many-to-one order also refuses the taker as caller
  for:
  - what
- id: barred3
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  line: 324
  has: require(msg.sender != trader
  says: the one-to-many order also refuses the taker as caller
  for:
  - what
- id: settle
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  lines:
  - 347
  - 353
  has: bytes32 h = assertValidOrder(order, sig);
  says: SettleOrder is public and checks the taker's signature before any transfer
  for:
  - evidence-2
  - what
- id: settle2
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  lines:
  - 383
  - 390
  has: assertValidOrder2(order, sig, base_tokens, base_quantities);
  says: SettleOrder2 checks the taker's signature first
  for:
  - notes
- id: settle3
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  lines:
  - 425
  - 437
  has: bytes32 h = assertValidOrder3(
  says: SettleOrder3 checks the taker's signature first
  for:
  - notes
- id: makerpays
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  lines:
  - 354
  - 361
  has: msg.sender,
  says: the caller pays the quote side of the swap, so the caller is the maker
  for:
  - evidence-2
  - what
- id: pull
  source: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  file: Bebop2.sol
  lines:
  - 362
  - 368
  has: IERC20(order.base_token).transferFrom(
  says: the taker's tokens go from its own account to the caller by transferFrom
  for:
  - evidence-2
  - justification
- id: maker-ok
  call: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  data: '0xed25c93e00000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000072b3647d5477fe0d97fdc3b1d9c1385d642a4d2b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000072b3647d5477fe0d97fdc3b1d9c1385d642a4d2b000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412d7fe0c2d799fde7b876b835fb219abc9d3ff781ed2d936f5b88167b6a00c94405270f55fda9c4c2ff297cd51f0e35e5bbf279aa516fefc2693c7a52fb7b01ff1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: '0xa6792f745b6bb67a90e19ac38d39a744b86b245ad8c1e8c31c4feb64696fad53'
  says: an order signed by a test key passes the order check when another address calls
  for:
  - what
- id: taker-refused
  call: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  data: '0xed25c93e00000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000072b3647d5477fe0d97fdc3b1d9c1385d642a4d2b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000072b3647d5477fe0d97fdc3b1d9c1385d642a4d2b000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412d7fe0c2d799fde7b876b835fb219abc9d3ff781ed2d936f5b88167b6a00c94405270f55fda9c4c2ff297cd51f0e35e5bbf279aa516fefc2693c7a52fb7b01ff1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x72b3647d5477Fe0d97fDc3B1D9c1385D642a4d2b'
  reverts_with: Maker/taker must be different address
  says: the same signed order is refused when its own signer calls
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: no-1271-old
  bytecode: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: tx
  tx: '0xa2b58056faf5be2a0bc5983f14d8742eb3975e558acb1af488e24cfaede15245'
  to: '0x0000006daea1723962647b7e189d311d757fb793'
  ok: true
  says: a successful transaction to a maker's contract, which settles an order here
  for:
  - evidence-3
- id: txlog
  logs: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  topic: '0x6738a758f2c8e7950ecaa7a951b807c13226cf94cc476a977552fe145aa91caf'
  from: 14824974
  to: 14824974
  count: 1
  has: 0000006daea1723962647b7e189d311d757fb7930000000000000000000000002e7a5982c2d017bf4adba51c2fa873db079fb151
  says: the settlement in block 14,824,974 (22 May 2022) names that contract as maker and another account as taker
  for:
  - evidence-3
- id: recent
  logs: '0x9441a867aa68c8a5322f99b6bd6881cc175775c2'
  topic: '0x6738a758f2c8e7950ecaa7a951b807c13226cf94cc476a977552fe145aa91caf'
  from: 26437000
  to: 26438999
  count: 0
  says: no one-to-one settlement in the 2,000 blocks up to the pinned block
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9441a867, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bebop settlement; PQ-21, INFORMATIONAL. Every settle function needs the taker''s own ECDSA signature
    and refuses the taker as caller. unfixed: no-vouch under the ruling of 2026-12-21 on #209: the signer is the
    one who loses, and someone else sends the checking call. The refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All three settle functions need ecrecover to equal the taker and refuse the taker as caller (Bebop2.sol 265-268, 287-298, 313-324); the node runs show both; no other path or guard."
  claims: "44fa03ec5cfd73dcd555e6351cc1ef2ae99df73cd215940e068f4be727b02cf5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends the call and loses the swap when the taker's signature fails, so it calls the taker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The maker sends the call and loses the swap if the taker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "5025c74ea7d5dfe302f4f6d9857ca16bfa8f97b09d7515412918d884775d8b3f"
related: []
---

## What happens

A maker settles a swap here with an order its taker signed with ECDSA. The maker sends the call and loses the swap if the taker's signature fails, so it can call the taker's wallet first, which vouches. An EIP-7702 delegation still works.

## Evidence

- [assertValidOrder](https://etherscan.io/address/0x9441a867aa68c8a5322f99b6bd6881cc175775c2#code) requires the recovered address to equal the order's taker, and refuses that taker as the caller.
- [SettleOrder](https://etherscan.io/address/0x9441a867aa68c8a5322f99b6bd6881cc175775c2#code) runs that check, then swaps tokens between the caller and the taker.
- [A maker's contract](https://etherscan.io/tx/0xa2b58056faf5be2a0bc5983f14d8742eb3975e558acb1af488e24cfaede15245) settled a taker's order here on 22 May 2022.

## Reviewer notes

### Mechanism

SettleOrder, SettleOrder2 and SettleOrder3 (lines 347, 383, 425) are public. Each first runs its assertValidOrder variant, which recovers the EIP-712 order hash with ecrecover (lines 265, 287, 313), requires the result to equal order.taker_address (267, 289, 315) and requires msg.sender to differ from it (268, 298, 324). Expiry and one-time use of the hash are the other guards; one-to-one orders also need non-zero amounts, and the other two need matching token and quantity hashes. The caller then pays the quote side to order.receiver and receives the taker's base tokens by transferFrom. Under EIP-8151 a taker with real code recovers nothing, so its orders revert with Invalid signature. The maker sends the call and loses the swap when the taker's signature fails, so it can call the taker's wallet first, whose code vouches. No function sets state other than the used-hash record: there is no owner, pause, signer setting or cap, so the path is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a taker with code: none in the source, and neither selector is in the code.
- Ruled out: a direct call by which a taker places an order: the three settle functions are the only ones that move tokens or write state, and each needs the taker's signature and a different caller. An account with real code can still take the maker's side as the caller, but only on an order that another account signed as taker.
- Ruled out: a taker that sends the settlement itself: the same signed test order passes the check from another address and reverts from its signer. A taker could reach it only through a second contract that acts as maker and pays the quote side.
- Ruled out: a signature relied on earlier and checked later: the order is checked in the call that swaps both sides, so a maker whose settlement reverts has paid nothing here.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards the available gas.
- Ruled out: a closed path: orders carry their own expiry and nothing in the contract can stop it. The settlement cited is from 2022; no one-to-one order settled in the 2,000 blocks up to the pinned one, and other blocks were not searched for later use.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
