---
id: ringsubmitter-c34e7ff8-signed-shortcut-lost
format: 2
title: Loopring traders whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A trader loses only the signed way, and only by moving its account to real code; on-chain orders
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  name: RingSubmitter
  project: loopring
  code: verified
  code_url: https://etherscan.io/address/0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell traders to register orders on chain instead of signing them once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 762
  has: return signer == ecrecover(
  says: an order signature is checked by recovering the signer with ECDSA and comparing it with the expected address
  for:
  - evidence-1
  - justification
  - what
- id: recover712
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 780
  has: return signer == ecrecover(
  says: the EIP-712 branch also recovers with ECDSA
  for:
  - notes
- id: broker-default
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 1353
  has: order.broker = order.owner;
  says: an order without a broker is checked against its owner
  for:
  - notes
- id: sig-branch
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 1452
  has: if (order.sig.length == 0) {
  says: an order with no signature takes the on-chain registration path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: registry-branch
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 1453
  has: ctx.orderRegistry.isOrderHashRegistered(
  says: an unsigned order counts when its broker registered its hash in the order registry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: book-branch
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 1459
  has: ctx.orderBook.orderSubmitted(order.hash)
  says: or when it was submitted to the on-chain order book
  for:
  - evidence-1
  - what
- id: ecdsa-branch
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 1462
  has: MultihashUtil.verifySignature(
  says: a signed order is checked with the ECDSA verifySignature
  for:
  - evidence-1
  - what
- id: registry-const
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 3043
  has: orderRegistryAddress        = 0x6fb707F15Ab3657Dc52776b057B33cB7D95e4E90;
  says: the order registry the submitter asks is fixed at 0x6fb707f1
  for:
  - action
  - evidence-2
- id: registry-call
  call: '0x6fb707f15ab3657dc52776b057b33cb7d95e4e90'
  data: '0x71c288211111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: registerOrderHash succeeds from an arbitrary account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ringindex
  call: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  fn: ringIndex()(uint64)
  is: 0
  says: the ring counter is 0 at the block
  for:
  - what
- id: ringindex-inc
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 3191
  has: ctx.ringIndex++,
  says: the counter grows by one for every settled ring
  for:
  - what
- id: delegate-const
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 3040
  has: delegateAddress             = 0xb258f5C190faDAB30B5fF0D6ab7E32a646A4BaAe;
  says: the trade delegate that moves the traders' tokens is 0xb258f5c1
  for:
  - what
- id: delegate-auth
  call: '0xb258f5c190fadab30b5ff0d6ab7e32a646a4baae'
  fn: isAddressAuthorized(address)(bool)
  args:
  - '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  is: true
  says: the trade delegate still authorizes this submitter
  for:
  - what
- id: delegate-suspended
  call: '0xb258f5c190fadab30b5ff0d6ab7e32a646a4baae'
  fn: suspended()(bool)
  is: false
  says: the trade delegate is not suspended
  for:
  - what
- id: gas
  bytecode: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  has: 92601f1981019281900390910190855afa
  says: the ecrecover call passes all remaining gas
  for:
  - notes
- id: team
  source: '0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6'
  file: RingSubmitter.sol
  line: 3
  has: Copyright 2017 Loopring Project Ltd (Loopring Foundation).
  says: the verified source names Loopring as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c34e7ff8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Loopring v2 RingSubmitter: order signatures ECDSA only, checked in the same submitRings call;
    unsigned order registry and order book paths remain; never settled a ring but still authorized by the live trade
    delegate: dormant INFORMATIONAL notice, refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source and checks hold: signed branch ecrecovers the broker (RingSubmitter.sol:1462, 762, 780), no isValidSignature, unsigned branch uses registerOrderHash (1453), ringIndex 0, delegate authorizes, no duplicate."
  claims: "97661550ec4668655c3ef726bb6f1b2851ba623de81f64119feab6778e1e9647"
related: []
---

## What happens

Loopring's ring submitter settles trades between orders that traders sign with ECDSA or register on chain. A trader whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working. No ring has been settled here yet, and the trade delegate still authorizes it.

## Evidence

- [checkBrokerSignature](https://etherscan.io/address/0xc34e7ff8c4a87ba000bcd46d59d1fdc1ded2f1f6#code) accepts an unsigned order whose hash is registered on chain, else recovers its signer with ECDSA.
- [registerOrderHash](https://etherscan.io/address/0x6fb707f15ab3657dc52776b057b33cb7d95e4e90#code) lets any account register an order hash as its own, with no signature.

## Reviewer notes

### Mechanism

submitRings hashes each order and sets its broker to the owner when none is given (line 1353). For an order not yet filled, checkBrokerSignature (lines 1445-1468) takes one of two paths: with an empty signature, the order is valid if the broker registered its hash in the OrderRegistry (0x6fb707f1, line 3043) or submitted it to the OrderBook (0xac0f8a27); otherwise MultihashUtil.verifySignature recovers the signer with ecrecover (lines 762 and 780, personal-sign or EIP-712) and compares it with the broker. Under EIP-8151 a broker or owner whose account has real code recovers nothing, so its signed orders stop being valid; registering the hash on chain from that account still works, since registerOrderHash records the hash under msg.sender. The miner may also send the call itself instead of signing (checkMinerSignature). An order's optional dual-author key is chosen per order. ringIndex is 0 at the block and is incremented for every settled ring (line 3191), so no ring was ever settled by this address. The trade delegate (0xb258f5c1) still lists it as authorized and is not suspended.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: the ecrecover STATICCALL takes GAS (all remaining), not a constant (bytecode ...855afa).
- Ruled out: an ERC-1271 path: verifySignature has only the two ECDSA branches; the alternative is the on-chain order registry, not a signature check.
- Ruled out: a signature another party relies on later: each order is checked in the same submitRings call that settles it, so a migrating trader simply stops trading by signature.
- Ruled out: a proxy or copies: the tool reads no proxy and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
