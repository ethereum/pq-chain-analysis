---
id: winterswap-f124fc8a-entry-by-own-signature-only
format: 2
title: Takers whose accounts take real code can no longer sign WinterSwap orders
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the filler loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  name: WinterSwap
  code: verified
  code_url: https://etherscan.io/address/0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell takers that once their accounts take real code, their wallets must vouch for each order signature,
  or orders fail.
evidence_level: source
checks:
- id: recover-taker
  source: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  file: WinterSwap.sol
  lines:
  - 152
  - 154
  has: require(trader == order.taker_address, "Invalid signature");
  says: the order's signer is recovered with ecrecover and must be the taker named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-self
  source: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  file: WinterSwap.sol
  line: 155
  has: require(msg.sender != trader, "Maker/taker must be different address");
  says: the taker itself cannot send the transaction that fills its order
  for:
  - evidence-1
  - what
  - justification

- id: settle
  source: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  file: WinterSwap.sol
  lines:
  - 186
  - 201
  has: IERC20(order.base_token).transferFrom(
  says: settleOrder checks the order, pays the taker and pulls the taker's base tokens to the sender
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: domain
  storage: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  slot: 2
  is: '0x01c8d1348dcf8cc2a04c7f923385c4999acfaab6f7ced11b01817d508b4ea9a3'
  says: the stored EIP-712 domain separator is the one the test order was signed under
  for:
  - notes
- id: call-ok
  call: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x5e21feab00000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000af0b83f79b696b14d08b9e2482314bd4b563f8ee000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041aa3adc9f908b614cdaef6c0c4d749fecee172408338e14ba11bf47cefdadfeab2aaf5ab1ca081eb2e96f4e86c4dced56899c51cc51ba27ac8fcccfb97028b0961b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x7013d59aa7e9aee7041986aa2976c64d7457ef61cfbd9e1339b9dc0e3fb6a2a9'
  says: an order signed by its taker's key passes assertValidOrder when another address sends it
  for:
  - evidence-1
  - what
  - justification

- id: call-self
  call: '0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503'
  from: '0xaF0b83F79b696B14D08B9E2482314bD4b563F8eE'
  data: '0x5e21feab00000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000af0b83f79b696b14d08b9e2482314bd4b563f8ee000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041aa3adc9f908b614cdaef6c0c4d749fecee172408338e14ba11bf47cefdadfeab2aaf5ab1ca081eb2e96f4e86c4dced56899c51cc51ba27ac8fcccfb97028b0961b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Maker/taker must be different address
  says: the same order is refused when its taker sends it
  for:
  - evidence-1
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f124fc8a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WinterSwap: an order fills only with the taker''s EIP-712 ECDSA signature (chain id, expiry) and
    the taker cannot send the fill itself; no ERC-1271 path. PQ-21, INFORMATIONAL, liveness. Corrected by the reader:
    unfixed: no-vouch added, because the lead''s 2026-12-21 15:00 interim on #209 keeps it in findings/ with unfixed:
    no-vouch, since the signer loses and another party sends the checking call, which the card''s check names (not-self);
    what-2 now says the order fills only if the filler''s call runs the taker''s wallet first. Author and refuter
    had judged it covered; the ruling decides until the owner rules.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: orders need the taker's ECDSA signature and msg.sender != taker (simulated both ways); no 1271; checks ok: PQ-21 no-vouch per interim"
  claims: "f68dc9ff12d80befcf63d0dbfa68d90ca0c3914e330e9a632eb71b2e35503557"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the filler sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the filler loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "9d019549682bc0cadcc9fbc5026737b276cecde04393dfece77bff6d01fef4b2"

related: []
---

## What happens

WinterSwap fills an order only with the taker's ECDSA signature, and the taker cannot send the fill itself. The filler sends it and loses the trade if the taker's signature fails, so it can call the taker's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [assertValidOrder](https://etherscan.io/address/0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503#code) requires the recovered signer to be the order's taker and the sender to be someone else.
- [settleOrder](https://etherscan.io/address/0xf124fc8a2c11d54d6a9ba9e6dc18ff40fb1b6503#code) runs that check, then pays the taker and pulls the taker's base tokens to the sender.

## Reviewer notes

### Mechanism

settleOrder (lines 181-212) calls assertValidOrder (lines 145-164), which hashes the order with EIP-712, recovers the signer with ecrecover (line 152) and requires it to equal order.taker_address (line 154) and msg.sender to differ from it (line 155). It then checks expiry, non-zero amounts and that the hash was not used or cancelled. settleOrder marks the hash used, pays the taker the quote amount from the sender, and pulls the taker's approved base tokens to the sender. The taker therefore enters a trade only through its own signature, and only someone else sends it. cancelOrder (lines 132-143) also recovers the signer and requires it to be the sender. The filler sends the call and loses by it (the fill fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. A signed order with a fresh key and calldata built with eth-abi: assertValidOrder returns the order hash when sent by another address and reverts with 'Maker/taker must be different address' when sent by the taker.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a taker with real code: the source has none (lines 145-164) and the ERC-1271 selector is absent from the runtime code.
- Ruled out: a direct call that places or fills an order for the caller: line 155 refuses the taker as sender, shown by a call from the taker that reverts.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: a signature others relied on and checked later: the order is checked in the same call that settles it, and a taker that migrates only makes its open orders unfillable, which cancels them.
- Ruled out: a gas amount fixed in the code: ecrecover and the ETH payment get all remaining gas.
- Ruled out: a proxy or other code: no delegatecall and no upgrade selector, as the tool read.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
