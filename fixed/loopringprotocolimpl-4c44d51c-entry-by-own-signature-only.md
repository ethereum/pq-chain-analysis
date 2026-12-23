---
id: loopringprotocolimpl-4c44d51c-entry-by-own-signature-only
format: 2
title: Order owners whose accounts take real code cannot have orders filled
status: confirmed
severity: INFORMATIONAL
justification: Dormant now; if the delegate owner registers this protocol, an order owner whose account takes real
  code cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  name: LoopringProtocolImpl
  project: loopring
  code: verified
  code_url: https://etherscan.io/address/0x4c44d51cf0d35172fce9d69e2beac728de980e9d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Leave it dormant; if the delegate owner calls addVersion on the delegate, tell order owners to fill orders
  before moving to real code.
evidence_level: source
checks:
- id: verify-sig
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 1712
  - 1729
  has: ErrorLib.check(signer == addr, "invalid signature");
  says: verifySignature compares the signer with the address ecrecover returns from the hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: assemble
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 1594
  - 1602
  has: verifySignature( order.owner, orderHash, order.v, order.r, order.s );
  says: assembleOrders verifies each order owner's signature over its order hash
  for:
  - evidence-1
  - evidence-2
  - what
- id: submit
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  line: 905
  has: function submitRing(
  says: submitRing is public and takes the orders and signatures from the caller
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: ring-path
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 905
  - 989
  has: public
  says: submitRing is public and no line of its body reads msg.sender, so the order owner can send it and vouch
  for:
  - notes
- id: caller-owner
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  line: 117
  has: require(msg.sender == owner);
  says: the file's onlyOwner caller check guards ownership and the delegate's admin functions, not submitRing
  for:
  - notes
- id: can-submit
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 529
  - 541
  has: submission.ringminer == address(0) ||
  says: an unclaimed ringhash passes canSubmit, so the ring's own signer can claim it and send submitRing
  for:
  - notes
- id: miner
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 894
  - 900
  has: The address that signed this tx.
  says: the source names the ringminer as the address that signed the transaction; fees go to it, not msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ringminer-sig
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 956
  - 962
  has: verifySignature( ringminer, ringhash, vList[ringSize], rList[ringSize], sList[ringSize] );
  says: submitRing checks the ringminer's signature over the ring hash
  for:
  - evidence-2
  - notes
  - what
- id: settle
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 1190
  - 1195
  has: prev.order.owner,
  says: settleRing moves each owner's tokens through the delegate from its own wallet
  for:
  - evidence-2
  - what
- id: cancel
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  line: 1036
  has: ErrorLib.check(msg.sender == order.owner, "cancelOrder not submitted by order owner");
  says: cancelOrder requires the order owner to send the call
  for:
  - evidence-3
  - notes
  - what
- id: cancel-only
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  line: 1048
  has: cancelled[orderHash] = cancelled[orderHash].add(cancelAmount);
  says: cancelOrder only records a cancelled amount and moves no tokens
  for:
  - evidence-3
  - what
- id: cutoff
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 1063
  - 1076
  has: cutoffs[msg.sender] = t;
  says: setCutoff lets the caller invalidate its own orders by a direct call, with no signature
  for:
  - evidence-3
  - notes
- id: owner-nonzero
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 1633
  - 1636
  has: order.owner != address(0),
  says: validateOrder requires a nonzero order owner, so an empty recovery fails
  for:
  - notes
- id: ecrecover-call
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 1721
  - 1726
  has: address addr = ecrecover(
  says: ecrecover is called directly with no gas argument, so no fixed amount fails it
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
- id: owner-absent
  selector: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  fn: owner()
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: pause-absent
  selector: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: code
  code: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  is: contract
  bytes: 11752
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: ring-index
  call: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  fn: ringIndex()(uint256)
  is: 3
  says: the contract has processed three rings, so it was in use
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 26 recoveries on this code, the last at block 4,506,449
  for:
  - notes
- id: team
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  line: 3
  has: Loopring Project Ltd
  says: the verified source names Loopring Project Ltd as the author
  for:
  - project
- id: settle-transfer
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 1190
  - 1195
  has: delegate.transferToken(
  says: settleRing calls the delegate's transferToken to move each owner's tokens
  for:
  - evidence-2
  - what
- id: assemble-getspendable
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  line: 1611
  has: getSpendable(order.tokenS, order.owner),
  says: assembleOrders calls getSpendable for every order before settlement
  for:
  - evidence-2
  - what
- id: delegate-address
  call: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  fn: delegateAddress()(address)
  is: '0x3fdfd6f586ec42b4db17bac2cc2acd1587004f1c'
  says: the protocol's fixed delegate is 0x3FDF... at the block
  for:
  - what
- id: delegate-versioned
  call: '0x3fdfd6f586ec42b4db17bac2cc2acd1587004f1c'
  fn: versioned(address)(uint256)
  args:
  - '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  is: 0
  says: the delegate does not list this protocol as a version at the block
  for:
  - evidence-2
  - justification
  - what
- id: delegate-gate
  call: '0x3fdfd6f586ec42b4db17bac2cc2acd1587004f1c'
  fn: getSpendable(address,address)(uint256)
  args:
  - '0xef68e7c694f40c8202821edf525de3782458639f'
  - '0x0000000000000000000000000000000000000001'
  from: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  reverts: true
  says: the delegate's getSpendable reverts when the protocol calls it, as assembleOrders does for every order
  for:
  - evidence-2
  - what
- id: delegate-transfer-gate
  call: '0x3fdfd6f586ec42b4db17bac2cc2acd1587004f1c'
  fn: transferToken(address,address,address,uint256)(bool)
  args:
  - '0xef68e7c694f40c8202821edf525de3782458639f'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  reverts: true
  says: the delegate's transferToken also reverts when the protocol calls it in settleRing
  for:
  - evidence-2
  - what
- id: delegate-owner
  call: '0x3fdfd6f586ec42b4db17bac2cc2acd1587004f1c'
  fn: owner()(address)
  is: '0xa6cd28ef39015f7f9b162a6e08a6168c9ebfdd66'
  says: the delegate's owner is 0xA6cD... at the block
  for:
  - action
  - justification
  - what
- id: delegate-owner-code
  code: '0xa6cd28ef39015f7f9b162a6e08a6168c9ebfdd66'
  is: empty
  says: the delegate's owner is not a contract
  for:
  - action
- id: delegate-owner-live
  nonce: '0xa6cd28ef39015f7f9b162a6e08a6168c9ebfdd66'
  min: 1
  says: the delegate's owner has a nonzero nonce, so it has sent transactions
  for:
  - notes
- id: delegate-reopen
  call: '0x3fdfd6f586ec42b4db17bac2cc2acd1587004f1c'
  data: '0x11cdf27a0000000000000000000000004c44d51cf0d35172fce9d69e2beac728de980e9d'
  from: '0xa6cd28ef39015f7f9b162a6e08a6168c9ebfdd66'
  is: 0x
  says: the delegate's owner can call addVersion for this protocol at the block
  for:
  - action
  - justification
  - what
- id: delegate-isversioned
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 357
  - 362
  has: if (versioned[addr] == 0) {
  says: the delegate source's isVersioned modifier reverts when versioned[addr] is 0
  for:
  - what
- id: delegate-addversion
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 387
  - 394
  has: versioned[addr] = ++lastVersion;
  says: the delegate's addVersion registers a protocol and is onlyOwner and notVersioned
  for:
  - action
  - justification
  - what
- id: delegate-getspendable-src
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 420
  - 426
  has: isVersioned(msg.sender)
  says: getSpendable carries the isVersioned(msg.sender) modifier
  for:
  - notes
  - what
- id: delegate-transfer-src
  source: '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  file: LoopringProtocolImpl.sol
  lines:
  - 444
  - 450
  has: isVersioned(msg.sender)
  says: transferToken carries the isVersioned(msg.sender) modifier
  for:
  - notes
  - what
- id: lrc-balance
  call: '0xef68e7c694f40c8202821edf525de3782458639f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c44d51cf0d35172fce9d69e2beac728de980e9d'
  is: 0
  says: the contract holds no LRC at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c44d51c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Works until an order owner moves its account to real code'' is false; submitRing
    reverts for every order at the pinned block because TokenTransferDelegate.versioned(0x4c44...) is 0 and its
    getSpendable/transferToken reject this protocol, so the card must state the contract is dormant.; action: order
    owners cannot ''finish filling orders here'' now; the delegate owner 0xA6cD... (EOA, nonce 317) must first call
    addVersion(0x4c44...) on TokenTransferDelegate to re-enable submitRing, an (the card was edited after this answer)'
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LoopringProtocolImpl: submitRing (LoopringProtocolImpl.sol 905-989) is public, checks the ringminer
    signature (956-962) and each order owner''s ECDSA signature in assembleOrders (1594-1602) through verifySignature
    (1712-1729); validateOrder requires a nonzero owner (1633-1636); no ERC-1271 path. At the block the path is
    dormant: the fixed delegate 0x3FDFd6f5... has versioned(this protocol) = 0, so its isVersioned modifier reverts
    getSpendable (1611) and transferToken (1190) for every order; the delegate''s owner 0xA6cD28EF... is a code-less
    EOA (nonce 317) and addVersion(this protocol) succeeds from it. PQ-21, INFORMATIONAL, liveness. Kept in findings/
    with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party
    (the ring miner) sends the checking call; until the owner rules, such rows do not move to fixed/. Corrected
    by the reader after the refuter''s three objections: the card now states the dormancy and the delegate owner''s
    addVersion step in What happens, justification, action, evidence, mechanism and ruled out; the same checks back
    each new sentence.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LoopringProtocolImpl.sol 905-989, 1594-1602, 1712-1729: submitRing is public, checks the ringminer signature and every order owner's ecrecover against order.owner, no ERC-1271 selector; delegate 0x3fdfd6f5 has versioned(this protocol)=0 so getSpendable/transferToken revert (dormant), and its owner 0xa6cd28ef (code-less EOA, nonce 317) can call addVersion; contract holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling."
  claims: "b678f0b2be465d1adf2610e4f91b997559ddbc647f8995568b33aa8713cce507"
- who: skylenet:T-01a29d3b-c5a6-77fc-b182-47c17c06d64a, Ergo
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: submitRing (905-989) is public and reads no msg.sender; the file''s caller checks (117, 424, 449,
    1036, 1072) sit off the ring path. The ringminer is an argument whose signature is checked like the orders''
    (956-962), and an unclaimed ringhash passes canSubmit (529-541), so the order owner sends the ring itself and
    its own wallet vouches for its order signature.'
- who: "skylenet:T-01a29d3b-c5a6-77fc-b182-47c17c06d64a, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitRing is public and reads no msg.sender (905-989); the ringminer is a signed argument (956-962) and an unclaimed ringhash passes canSubmit (529-541), so the order owner sends it and vouches."
  claims: "cf19c6d86f123739e15517067084a0689c09cc0356467473bf2efba86d206863"
related: []
---

## What happens

submitRing fills a ring only when each order owner's ECDSA signature recovers to that owner; the ring miner sends it, so an owner with real code cannot vouch. It is dormant: the delegate has not registered this protocol; its owner can add it. cancelOrder only cancels; an EIP-7702 delegation works.

## Evidence

- [LoopringProtocolImpl.sol](https://etherscan.io/address/0x4c44d51cf0d35172fce9d69e2beac728de980e9d#code) recovers each order owner with ecrecover and requires it to equal order.owner; no ERC-1271 path.
- [submitRing](https://etherscan.io/address/0x4c44d51cf0d35172fce9d69e2beac728de980e9d#code) is public: the ring miner sends it and assembleOrders verifies every owner's signature. The delegate has not registered this protocol, so it reverts today.
- [cancelOrder](https://etherscan.io/address/0x4c44d51cf0d35172fce9d69e2beac728de980e9d#code) requires msg.sender to be order.owner and only cancels; setCutoff voids the caller's own orders without a signature.

## Reviewer notes

### Mechanism

submitRing (LoopringProtocolImpl.sol 905-989) is public and takes the orders, each owner's signature and the ringminer signature from the caller. It checks the ringminer's signature (956-962), then assembleOrders (1594-1602) calls verifySignature(order.owner, orderHash, v, r, s). verifySignature (1712-1729) requires signer == ecrecover over the eth-signed hash; an empty recovery does not equal order.owner, which validateOrder requires nonzero (1633-1636). Neither ERC-1271 selector is in the runtime code. settleRing (1190-1195) moves each owner's tokens through the delegate. The source names the ringminer as the address that signed the transaction (894-900); the order owner's account is never called first, so its code cannot vouch. cancelOrder (1036) requires msg.sender == order.owner and only records a cancelled amount (1048); setCutoff (1063-1076) voids the caller's orders. At the block the fixed delegate 0x3FDFd6f586EC42B4dB17bAc2CC2ACd1587004F1c has versioned(this protocol) = 0, so its isVersioned modifier reverts getSpendable (1611) and transferToken (1190) for every order: the path is dormant. The delegate's owner 0xA6cD28EF39015f7f9b162A6e08A6168C9EbfdD66 is a code-less EOA (nonce 317) and addVersion(this protocol) succeeds from it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has neither selector and verifySignature recovers with ecrecover only.
- Ruled out: a direct call to fill an order: submitRing is the only function that settles orders and every owner's signature is checked in assembleOrders (1594-1602).
- Ruled out: cancelOrder replaces the fill: it requires the owner to send (1036) and only records a cancelled amount (1048); setCutoff (1063-1076) only voids the caller's own orders.
- Ruled out: the owner is called first: submitRing checks the ringminer and each order signature before settleRing moves tokens (1190-1195).
- Ruled out: a fixed gas amount: ecrecover is called directly (1721) with no gas argument.
- Ruled out: a signature relied on before the check: each order's signature is checked in the same call that settles it.
- Ruled out: a closed path: dormant, not closed: the delegate has not registered this protocol (versioned = 0), so getSpendable and transferToken revert; its owner 0xA6cD28EF... (code-less EOA, nonce 317) can call addVersion(this protocol).
- Ruled out: other copies: the dossier lists none and no dependents; this card is this address alone.
- Ruled out: the owner can vouch in its own call: submitRing has no caller gate, but the ringminer signs the transaction (894-900) and the owner's account is not called first.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved to `fixed/` after #4456: submitRing is public and reads no msg.sender, so the order owner
  sends the ring itself and its own wallet vouches.
