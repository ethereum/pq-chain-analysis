---
id: loopringprotocolimpl-ad111a1d-entry-by-own-signature-only
format: 2
title: Order owners whose accounts take real code cannot have orders filled
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for an owner with real code; the ring miner''s side is paid, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  name: LoopringProtocolImpl
  code: verified
  code_url: https://etherscan.io/address/0xad111a1d34045df921259ff91f8096eec1afd7a9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell order owners to finish filling orders here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: verify
  source: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  file: LoopringProtocolImpl.sol
  lines:
  - 1583
  - 1601
  has: signer == ecrecover(
  says: verifySignature compares the signer with ecrecover of the hash
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: assemble
  source: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  file: LoopringProtocolImpl.sol
  lines:
  - 1502
  - 1514
  has: verifySignature(
  says: assembleOrders verifies each order owner's signature
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: submit-ring
  source: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  file: LoopringProtocolImpl.sol
  line: 915
  has: function submitRing(
  says: submitRing is public and takes the orders and signatures from the caller
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonzero
  source: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  file: LoopringProtocolImpl.sol
  line: 1544
  has: require(order.owner != 0x0);
  says: validateOrder requires a nonzero order owner
  for:
  - evidence-3
  - what
- id: cancel
  source: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  file: LoopringProtocolImpl.sol
  line: 1023
  has: require(msg.sender == order.owner);
  says: cancelOrder requires the order owner to send and only cancels
  for:
  - evidence-3
  - what
- id: settle
  source: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  file: LoopringProtocolImpl.sol
  line: 1189
  has: delegate.batchTransferToken(_lrcTokenAddress, feeRecipient, batch);
  says: the ring settles token transfers through the delegate
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no-1271-legacy
  selector: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: code
  code: '0xad111a1d34045df921259ff91f8096eec1afd7a9'
  is: contract
  bytes: 9007
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 11 recoveries on this code, the last at block 4,616,793
  for:
  - notes
- id: "pays"
  source: "0xad111a1d34045df921259ff91f8096eec1afd7a9"
  file: "LoopringProtocolImpl.sol"
  line: 975
  has: "feeRecipient = ringminer;"
  says: "the ring's fees go to the miner unless it names another recipient"
  for:
  - what
  - justification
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
- who: r-ad111a1d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LoopringProtocolImpl 0xad111a1d: submitRing (LoopringProtocolImpl.sol 915-995) is public and verifies
    the ringminer signature (957-963) and every order owner''s signature in assembleOrders (1502-1514) through verifySignature
    (1583-1601: signer == ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s)); validateOrder
    requires a nonzero owner (1544), so an empty recovery fails. settleRing (1146-1190) then moves the owners''
    tokens through the delegate (1189). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness:
    an order owner whose account takes real code cannot have its order filled; the ring miner sends submitRing and
    the owner''s account is never called before the check, so the owner cannot vouch; unfixed: no-vouch (lead ruling
    #4197). cancelOrder (1023) requires the owner to send and only cancels. No ERC-1271 path; contract holds 0 ETH.
    Refuter r-ad111a1d agreed; draft and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: submitRing is public, assembleOrders verifies each order owner's ecrecover against order.owner, validateOrder requires a nonzero owner, cancelOrder requires the owner to send, and there is no ERC-1271 path."
  claims: "37281cd731c9166a8baddef9680582f17b62aaa17b4a7f6853454344c937cb16"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the ring miner sends the call and is paid the ring's fees, so it calls the owner's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The ring miner sends the call and is paid the ring's fees, so by the sender ruling it can call the owner's wallet first: covered."
  claims: "0963da4ef2482dc96105b7c490c7a4d5b533dcb654f2750bb65f1dee0e9dc974"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submit-ring is public and pays shows the ring's fees go to the miner, so the sender is paid and loses the ring on a failed signature: covered"
  claims: "0963da4ef2482dc96105b7c490c7a4d5b533dcb654f2750bb65f1dee0e9dc974"
related: []
---

## What happens

submitRing fills a ring of orders when ecrecover returns every order's owner. cancelOrder needs no signature. The ring miner sends the call and is paid the ring's fees, so it loses if the signature fails and can call the owner's wallet first, which vouches.

## Evidence

- [LoopringProtocolImpl.sol](https://etherscan.io/address/0xad111a1d34045df921259ff91f8096eec1afd7a9#code) recovers each order owner with ecrecover and requires it to equal order.owner; no ERC-1271 path.
- [submitRing](https://etherscan.io/address/0xad111a1d34045df921259ff91f8096eec1afd7a9#code) is public: the ring miner sends it and assembleOrders verifies every owner's signature before the transfers.
- [cancelOrder](https://etherscan.io/address/0xad111a1d34045df921259ff91f8096eec1afd7a9#code) requires msg.sender to be order.owner and only cancels the order; an empty recovery fails the owner check.

## Reviewer notes

### Mechanism

submitRing (LoopringProtocolImpl.sol 915-995) is public; the caller supplies the orders, the owner signatures and the ringminer signature. It checks the ringminer with verifySignature (957-963), then assembleOrders (1474-1533) rebuilds each order and calls verifySignature(order.owner, orderHash, vList[i], rList[i], sList[i]) (1508-1514). verifySignature (1583-1601) requires signer == ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s); an empty recovery (address(0)) does not equal order.owner, which validateOrder requires nonzero (1544). Neither ERC-1271 selector is in the runtime code. settleRing (1146-1190) then moves the owners' tokens through the delegate (1189). The ring miner sends the call and is paid the ring's fees, so it loses by a failure and can call the owner's wallet first, whose code vouches. The contract holds 0 ETH at the block. The census records 11 recoveries on this code, the last at block 4,616,793.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: the runtime code has neither isValidSignature selector and verifySignature recovers with ecrecover only.
- Ruled out: a direct call to fill an order: submitRing is the only function that settles orders, and every order's owner signature is checked in assembleOrders (1508-1514).
- Ruled out: cancelOrder replaces the fill: it requires the owner to send (1023) and only records a cancelled amount (1038), not a trade.
- Ruled out: the owner is called first: submitRing checks the ringminer and each order signature before settleRing moves tokens (1189).
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (1594).
- Ruled out: a closed path: the contract is not a proxy and has no pause; the census records 11 recoveries, the last at block 4,616,793.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
