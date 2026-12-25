---
id: newdawnpaymentforwarder-00002ed7-entry-by-own-signature-only
format: 2
title: Offer makers lose acceptance of their offer if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the acceptor sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  name: NewDawnPaymentForwarder
  code: verified
  code_url: https://etherscan.io/address/0x00002ed7d5c5ed3f67248399db5eba95812c102b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell offer makers to have their offers accepted before their account takes real code; the acceptor sends
  the acceptance.
evidence_level: source
checks:
- id: accept
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  lines:
  - 195
  - 203
  has: require(ECDSA.recover(ethSignedMsgHash, sig) == from, "Signer is not the from address");
  says: acceptDirectOffer recovers the maker and requires from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: global
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  lines:
  - 214
  - 222
  has: require(ECDSA.recover(ethSignedMsgHash, sig) == from, "Signer is not the from address");
  says: acceptGlobalOffer requires the same signature against from
  for:
  - evidence-2
  - what
- id: rec
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  line: 197
  has: require(ECDSA.recover(ethSignedMsgHash, sig) == from, "Signer is not the from address");
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  line: 111
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - what
- id: cmp
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  line: 197
  has: == from
  says: the recovered signer must equal the named from address
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: toggle-mod
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  lines:
  - 165
  - 168
  has: require(tradingToggle, "Trading is disabled");
  says: tradingEnabled requires tradingToggle
  for:
  - evidence-3
- id: toggle
  call: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  fn: tradingToggle()(bool)
  args: []
  is: false
  says: trading is disabled at the block
  for:
  - evidence-3
  - what
- id: acc-direct
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  line: 196
  has: bytes32 ethSignedMsgHash = getHashDirect(txnId, nftId, msg.sender, from);
  says: acceptDirectOffer names the caller as the acceptor in the signed hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: acc-global
  source: '0x00002ed7d5c5ed3f67248399db5eba95812c102b'
  file: project:/contracts/NewDawnPaymentForwarder.sol
  line: 220
  has: emit GlobalOfferAcceptance(txnId, nftId, from, msg.sender);
  says: acceptGlobalOffer records the caller as the acceptor
  for:
  - action
  - evidence-2
  - justification
  - what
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
- who: r-00002ed7, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NewDawnPaymentForwarder, verified source: an offer maker signs the acceptance of an offer that an
    acceptor submits; acceptDirectOffer and acceptGlobalOffer recover the maker with ECDSA and require it to equal
    from, and tradingToggle is false at the block (trading is off). PQ-21 INFORMATIONAL, impact liveness, unfixed
    no-vouch: the acceptor sends both accept functions, so an offer maker whose account takes real code cannot vouch
    and loses the acceptance; the contract holds no user funds. Sender checks acc-direct and acc-global added; refuter
    agreed.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptDirectOffer and acceptGlobalOffer recover the maker with ecrecover and require from; the acceptor is the caller; checks pass."
  claims: "4980db6baf8475a6dee8708163a03bec47fe82000a1381cf12823e39539cf8b3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the acceptor sends the call and loses the trade when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The acceptor sends the call and loses the trade if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "9b0402e05e3d3f3f543f7125aced5adfcbb2074e8d3a4ebdbe1d9dc78e90d7c8"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accept and acc-direct show the caller is the acceptor, who loses the trade when the maker's signature fails: covered"
  claims: "9b0402e05e3d3f3f543f7125aced5adfcbb2074e8d3a4ebdbe1d9dc78e90d7c8"
related: []
---

## What happens

An offer's maker signs its acceptance terms and an acceptor submits them; ECDSA must recover the maker. Trading is off at the block. The acceptor sends the call and loses the trade if that signature fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [acceptDirectOffer](https://etherscan.io/address/0x00002ed7d5c5ed3f67248399db5eba95812c102b#code) requires ECDSA.recover to equal from and reverts otherwise.
- [acceptGlobalOffer](https://etherscan.io/address/0x00002ed7d5c5ed3f67248399db5eba95812c102b#code) checks the same signature against from.
- [tradingEnabled](https://etherscan.io/address/0x00002ed7d5c5ed3f67248399db5eba95812c102b#code) guards both accept functions; tradingToggle is false at the block.

## Reviewer notes

### Mechanism

acceptDirectOffer builds getHashDirect(txnId, nftId, msg.sender, from) and requires ECDSA.recover(ethSignedMsgHash, sig) == from; acceptGlobalOffer builds getHashGlobal(txnId, nftId, from) and requires the same. ECDSA.recover calls ecrecover. Both carry tradingEnabled, which requires tradingToggle; the public tradingToggle is false at the block, so the accept paths are dormant while the admin can enable them. The acceptor sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches. The contract holds no user funds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the maker to accept: acceptDirectOffer and acceptGlobalOffer require the signer from to differ from the caller (the hash binds msg.sender as acceptor or the caller is the acceptor paying the fee).
- Ruled out: No user funds are held; passing only records or accepts an offer for a fee.
- Ruled out: State at the block: tradingToggle is false, so both accept functions are dormant until the admin enables trading.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
