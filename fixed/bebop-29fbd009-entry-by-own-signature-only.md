---
id: bebop-29fbd009-entry-by-own-signature-only
format: 2
title: Takers whose accounts take real code can no longer sign orders here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the maker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  name: Bebop
  code: verified
  code_url: https://etherscan.io/address/0x29fbd00940df70cfc5dad3f2370686991e2bbf5c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell takers that, once their account has real code, they cannot sign orders here and orders they signed
  stop settling.
evidence_level: source
checks:
- id: code
  code: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  is: contract
  bytes: 8973
  says: the contract's code is in place at the block
  for:
  - what
- id: recover
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 337
  has: address trader = ecrecover(h, v, r, s);
  says: the order signature is recovered with the plain ecrecover precompile
  for:
  - evidence-1
  - what
- id: taker-sig
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 339
  has: require(trader == order.taker_address, "Invalid signature");
  says: an order counts only if ecrecover returns the taker named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-sig-2
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 362
  has: require(trader == order.taker_address, "Invalid signature");
  says: the many-to-one order needs the same taker signature
  for:
  - action
  - what
- id: taker-sig-3
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 389
  has: require(trader == order.taker_address, "Invalid signature");
  says: the one-to-many order needs the same taker signature
  for:
  - action
  - what
- id: not-taker
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 340
  has: require(msg.sender != trader, "Maker/taker must be different address");
  says: the taker cannot send its own order
  for:
  - evidence-2
  - what
- id: maker-sender
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 341
  has: require(msg.sender == order.maker_address, "Maker address mismatch");
  says: only the maker named in the order can send it
  for:
  - evidence-2
  - what
  - justification

- id: maker-gate
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  lines:
  - 340
  - 341
  has: require(msg.sender == order.maker_address, "Maker address mismatch");
  says: only the maker named in the order, never the taker, can send the call that checks the taker's signature
  for:
  - justification
  - what
- id: settle
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 427
  has: bytes32 h = assertValidOrder(order, sig);
  says: SettleOrder checks the taker's signature before any transfer
  for:
  - evidence-2
  - what
- id: pull
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  lines:
  - 438
  - 441
  has: order.taker_address,
  says: the taker's base tokens move from its own account to the maker
  for:
  - evidence-2
  - justification
  - whose
- id: maker-pay
  source: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  file: Bebop.sol
  line: 416
  has: IERC20(token).safeTransferFrom(from, to, quantity);
  says: the maker's tokens move from its own account to the receiver
  for:
  - whose
- id: no-1271
  selector: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - action
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - action
  - evidence-1
  - what
- id: no-owner
  selector: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  fn: owner()
  absent: true
  says: the code has no owner getter
  for:
  - what
- id: no-pause
  selector: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29fbd00940df70cfc5dad3f2370686991e2bbf5c'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29fbd009, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bebop exchange settles an order only when ecrecover returns the order''s taker (lines 339, 362, 389),
    and only the maker named in the order sends it (check maker-gate, lines 340-341); no ERC-1271 path, owner or
    pause; the taker''s tokens leave its own account at settlement. PQ-21 INFORMATIONAL migration notice with unfixed:
    no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking
    call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule: unfixed added with the
    maker gate. Refuter agreed with the earlier text.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Bebop exchange settles an order only when ecrecover returns the order's taker (lines 339, 362, 389), and only the maker named in the order sends it (check maker-gate, lines 340-341); no ERC-1271 path, owner or pause; the taker's tokens leave its own account at settlement. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule: unfixed added with the maker gate. Refuter agreed with the earlier text."
  claims: "c9fb6263a5848e846ba70caad0e19e944adcaf647a11aa45b6c8cab2f0260130"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the maker loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "4a1944efb361be67ff7fd1520a97d93013506588302a3187c4994dca644f466e"

related: []
---

## What happens

This exchange settles a trade when the maker sends an order its taker signed with ECDSA; it has no owner or pause. The maker sends the settlement and loses it if the taker's signature fails, so it can call the taker's wallet first. An EIP-7702 delegation still works.

## Evidence

- [assertValidOrder](https://etherscan.io/address/0x29fbd00940df70cfc5dad3f2370686991e2bbf5c#code) accepts an order only if ecrecover returns its taker; the code has no ERC-1271 path.
- [SettleOrder](https://etherscan.io/address/0x29fbd00940df70cfc5dad3f2370686991e2bbf5c#code) must be sent by the maker, not the taker, and pulls the taker's tokens straight to the maker.

## Reviewer notes

### Mechanism

SettleOrder, SettleOrder2 and SettleOrder3 (lines 422-541) each call an assertValidOrder variant (lines 330-404). Each hashes the order under EIP-712, recovers the signer with Solidity's ecrecover (line 337) and requires it to equal order.taker_address (lines 339, 362, 389); it also requires msg.sender to be order.maker_address and not the taker (lines 340-341), an unexpired order (line 342) and an unused hash. Settlement then moves the maker's tokens (or msg.value) to order.receiver and pulls the taker's base tokens from the taker's own account to the maker with safeTransferFrom (lines 406-419, 438-442). No function lets a taker trade by direct call, and no ERC-1271 path exists, so a taker whose account has real code gets no recovery under EIP-8151 alone and cannot trade here unless the maker calls its wallet first. The contract escrows nothing and has no owner, pause, upgrade or cancel function. The maker sends the call and loses by it (the settlement fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the taker: the only state-changing functions are the three SettleOrder variants, all sent by the maker (line 341) and never by the taker (line 340).
- Ruled out: an ERC-1271 path: the code has neither the isValidSignature selector nor the 0x1626ba7e or 0x20c13b0b magic values.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature relied on before the check: each signature is checked in the same call that settles it.
- Ruled out: funds locked: the contract holds 0 ETH at the block and escrows nothing by design; tokens move between the parties' own accounts. An ETH leg is pushed to order.receiver with a 2,300-gas transfer (line 414) in the maker's own call; a failure reverts the whole settlement, so nothing is stuck.
- Ruled out: not read: the contract's recent use; the card does not claim it is used.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
