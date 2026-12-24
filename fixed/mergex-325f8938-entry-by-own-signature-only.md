---
id: mergex-325f8938-entry-by-own-signature-only
format: 2
title: Mergex makers whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x325f89386b72087530440e0bceb8490d78b47f21'
  name: Mergex
  code: verified
  code_url: https://etherscan.io/address/0x325f89386b72087530440e0bceb8490d78b47f21#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers to sign orders from an account without real code; an EIP-7702 delegation keeps their orders
  fillable.
evidence_level: source
checks:
- id: ecdsa
  source: '0x325f89386b72087530440e0bceb8490d78b47f21'
  file: Mergex.sol
  line: 358
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32",hash),v,r,s)==owner);
  says: an order is accepted only when the recovered address equals the order's owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fill
  source: '0x325f89386b72087530440e0bceb8490d78b47f21'
  file: Mergex.sol
  lines:
  - 342
  - 345
  has: function fillOrder(address owner,
  says: fillOrder is public and validates the owner's signed order before trading
  for:
  - action
  - evidence-2
  - what
  - justification

- id: taker
  source: '0x325f89386b72087530440e0bceb8490d78b47f21'
  file: Mergex.sol
  line: 345
  has: tradeTokens(hash, msg.sender, owner,
  says: the sender of fillOrder is the taker, who trades against the signing owner; anyone can send it
  for:
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x325f89386b72087530440e0bceb8490d78b47f21'
  file: Mergex.sol
  lines:
  - 310
  - 315
  has: msg.sender.transfer(_amount);
  says: withdraw pays the caller its own wrapped ETH balance and takes no signature
  for:
  - justification
  - what
- id: deposit
  source: '0x325f89386b72087530440e0bceb8490d78b47f21'
  file: Mergex.sol
  line: 297
  has: makeDeposit(msg.sender, msg.value)
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: wrapper-supply
  call: '0xe0c6df0788fb2183adeb5ddea44d874e9450dd41'
  fn: totalSupply()(uint256)
  is: '700000000000000'
  says: the wrapper credits depositors with 0.0007 ETH in all
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x325f89386b72087530440e0bceb8490d78b47f21'
  is: '700000000000000'
  says: the contract holds 0.0007 ETH, the wrapper's supply
  for:
  - whose
- id: wrapper
  call: '0x325f89386b72087530440e0bceb8490d78b47f21'
  fn: EtherWrapper()(address)
  is: '0xe0c6df0788fb2183adeb5ddea44d874e9450dd41'
  says: the exchange's ETH wrapper is 0xe0c6…dd41
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-325f8938, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mergex: fillOrder accepts an order only when ecrecover returns the maker (line 358), no ERC-1271
    path, and the taker sends fillOrder (line 345); deposited ETH leaves by the holder''s own withdraw with no signature;
    0.0007 ETH held, equal to the wrapper''s supply. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch
    under the lead''s interim rule (15:00 UTC on #209): the maker who loses is the signer and the taker sends the
    checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Mergex: fillOrder accepts an order only when ecrecover returns the maker (line 358), no ERC-1271 path, and the taker sends fillOrder (line 345); deposited ETH leaves by the holder's own withdraw with no signature; 0.0007 ETH held, equal to the wrapper's supply. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the maker who loses is the signer and the taker sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "184518399a4fe6c043020e5f9d2185fd6bbb99d51a37cd1c277d3d65fd9379b1"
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
  claims: "de5c7c7b1d5b47912573c05b990100437426a91d4820a5db0fb06f0e1baad7ca"

related: []
---

## What happens

Mergex is a token exchange: a maker places an order only by signing it with ECDSA, and a taker fills it. The taker sends the fill and loses it if the maker's signature fails, so it can call the maker's wallet first. Deposited ETH stays withdrawable by its holder.

## Evidence

- [validateOrder](https://etherscan.io/address/0x325f89386b72087530440e0bceb8490d78b47f21#code) accepts an order only if ecrecover returns the order's owner.
- [fillOrder](https://etherscan.io/address/0x325f89386b72087530440e0bceb8490d78b47f21#code) is called by the taker, who trades against the signing owner.

## Reviewer notes

### Mechanism

fillOrder (lines 342-353) is public: it hashes the order with sha256('mergex', owner, ...) and calls validateOrder (lines 355-360), which requires ecrecover of the prefixed hash to equal owner, then tradeTokens(hash, msg.sender, owner, ...) swaps tokens between the caller (taker) and owner by transferFrom on their allowances. There is no on-chain order book: no function lets a maker post an order by a direct call, so the signature is the only way to enter as a maker. The taker sends the call and loses by it (the fill fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. cancelOrder (lines 362-368) also needs the sender's own signature, but a migrated maker's open orders stop filling anyway. Deposits (deposit/depositTo) credit the EtherWrapper token; withdraw/withdrawTo (lines 310-322) pay the caller's balance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch: validateOrder and cancelOrder only compare ecrecover with an address (lines 358, 365).
- Ruled out: an upgrade path: the tool read no proxy slot, no DELEGATECALL and no upgrade selector; admins can only set fees, the fee address and the ETH wrapper.
- Ruled out: funds locked by a signature: the contract does not escrow traded tokens (tradeTokens moves them wallet to wallet); its 0.0007 ETH backs the wrapper's supply and leaves by the holder's own withdraw.
- Ruled out: a fixed gas amount: ecrecover is called with all gas (solidity 0.4 built-in).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
