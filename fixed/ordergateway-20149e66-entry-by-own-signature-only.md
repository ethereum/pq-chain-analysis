---
id: ordergateway-20149e66-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer sign orders here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  name: OrderGateway
  project: 0xcert
  code: verified
  code_url: https://etherscan.io/address/0x20149e6633706ff7aa8dd65a49a991fbdfc48460#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers that once their account has real code, they cannot sign orders here and orders they signed earlier
  stop filling.
evidence_level: source
checks:
- id: ecdsa
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  line: 784
  has: return _signer == ecrecover(
  says: an order counts only if ecrecover returns the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: perform-sig
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  lines:
  - 636
  - 642
  has: _data.maker,
  says: perform checks the signature against the order's maker
  for:
  - action
  - evidence-2
  - what
  - justification

- id: any-sig
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  lines:
  - 677
  - 683
  has: _data.maker,
  says: performAnyTaker checks the same maker signature
  for:
  - action
  - what
- id: taker
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  line: 632
  has: require(_data.taker == msg.sender, TAKER_NOT_EQUAL_TO_SENDER);
  says: perform must be sent by the order's taker
  for:
  - justification
  - what
- id: cancel
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  line: 713
  has: require(_data.maker == msg.sender, MAKER_NOT_EQUAL_TO_SENDER);
  says: a maker cancels by a direct call, with no signature
  for:
  - what
- id: from
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  lines:
  - 932
  - 936
  has: from == _order.maker
  says: a transfer moves assets only from the maker or the taker
  for:
  - evidence-2
  - whose
- id: transfer
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  line: 938
  has: Proxy(proxies[_order.actions[i].proxy]).execute(
  says: assets move through a transfer proxy, from the party's own account
  for:
  - evidence-2
  - whose
- id: team
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  line: 54
  has: 0xcert Protocol convention
  says: the verified source names the 0xcert protocol
  for:
  - project
- id: proxy0
  call: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  fn: proxies(uint256)(address)
  args:
  - 0
  is: '0x730dc765471340f68774A415E15f1cBc06d37BCE'
  says: proxy 0 is set
  for:
  - what
- id: proxy4
  call: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  fn: proxies(uint256)(address)
  args:
  - 4
  is: '0xd0A87c106C3Cb3be6662f0BC02d3E86F2BC7c170'
  says: proxy 4 is set
  for:
  - what
- id: proxy5-none
  call: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  fn: proxies(uint256)(address)
  args:
  - 5
  reverts: true
  says: there are five proxies, 0 to 4
  for:
  - what
- id: able0
  call: '0x730dc765471340f68774a415e15f1cbc06d37bce'
  fn: isAble(address,uint256)(bool)
  args:
  - '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  - 2
  is: true
  says: proxy 0 lets this gateway execute
  for:
  - what
- id: able4
  call: '0xd0a87c106c3cb3be6662f0bc02d3e86f2bc7c170'
  fn: isAble(address,uint256)(bool)
  args:
  - '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  - 2
  is: true
  says: proxy 4 lets this gateway execute
  for:
  - what
- id: no-1271
  selector: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector does not appear in the code
  for:
  - evidence-1
  - what
- id: any-sender
  source: '0x20149e6633706ff7aa8dd65a49a991fbdfc48460'
  file: OrderGateway.sol
  line: 691
  has: _data.taker = msg.sender;
  says: 'performAnyTaker has no caller gate: whoever sends it, the maker included, becomes the taker'
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20149e66, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0xcert OrderGateway fills an order only when the maker''s own ECDSA signature recovers; the other
    party sends the fill as taker (check taker, line 632; any-sender, line 691), and a maker naming itself as taker
    only trades with itself; the maker can cancel by a direct call; proxies 0 to 4 allow the gateway. PQ-21 INFORMATIONAL
    migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses
    and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected
    after the rule. Refuter agreed with the earlier text.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. 0xcert OrderGateway fills an order only when the maker's own ECDSA signature recovers; the other party sends the fill as taker (check taker, line 632; any-sender, line 691), and a maker naming itself as taker only trades with itself; the maker can cancel by a direct call; proxies 0 to 4 allow the gateway. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule. Refuter agreed with the earlier text."
  claims: "05f36050efa7992e985d03a7d906dac197c992792f6ae40a9539e9f78a960169"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "1fcff8b6e535f35f9cf08e7774c154ec8c763c6c9b76561f185820968c6a4c89"

related: []
---

## What happens

This gateway fills orders its maker signed with ECDSA, through five enabled proxies. The taker sends the fill and loses it if the maker's signature fails, so it can call the maker's wallet first. A maker with real code can still cancel an order by direct call.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x20149e6633706ff7aa8dd65a49a991fbdfc48460#code) accepts an order only if ecrecover returns its maker; the code has no ERC-1271 path.
- [perform](https://etherscan.io/address/0x20149e6633706ff7aa8dd65a49a991fbdfc48460#code) checks the maker's signature, then moves the parties' own assets through a transfer proxy.

## Reviewer notes

### Mechanism

perform (lines 626-657) requires taker == msg.sender (line 632) and an unexpired order, hashes it with getOrderDataClaim (lines 731-765) and requires isValidSignature(_data.maker, claim, signature) (lines 636-643). performAnyTaker (lines 668-699) does the same with whoever sends it as taker (line 691). isValidSignature (lines 773-819) recovers with ecrecover under three prefixes (eth_sign, trezor, raw EIP-712) and compares with the maker (lines 784, 797, 810); there is no ERC-1271 branch. The actions then run through proxies[i]: a transfer moves assets from the maker or the taker (lines 932-936) with Proxy.execute (line 938); create and update need the maker to hold an ability on the asset contract. cancel (lines 708-724) needs only msg.sender == maker, no signature. At the block proxies 0 to 4 are set, each a contract that grants this gateway its execute ability (isAble(gateway, 2) is true), and index 5 does not exist, so the signed path is live. Under EIP-8151 alone a maker with real code recovers nothing, so it cannot place orders; nothing it holds is here, since assets move straight between the parties' accounts. The taker sends the call and loses by it (the fill fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way for a maker to place an order: perform and performAnyTaker both require the maker's signature (lines 636-643, 677-684); the maker can only act as taker of an order someone else signed, which is another trade.
- Ruled out: an ERC-1271 path: the source has none, and the code has neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a proxy or implementation: the scaffold read no proxy slots and the source has no delegatecall; the address runs its own code.
- Ruled out: a closed path: proxies 0 to 4 are set and each grants this gateway its execute ability at the block.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: a failure with nobody migrating: ecrecover is called through Solidity with no fixed gas amount (lines 784-794), and the dossier lists no transactions or replays.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
