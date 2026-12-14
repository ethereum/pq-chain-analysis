---
id: contract-dc45529a-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer place orders here
status: candidate
severity: INFORMATIONAL
justification: Dormant, with no trade in its last 2,000 blocks; a maker whose account takes real code can no longer
  place orders.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  code: decompiled
  code_url: code/0xc4072cd885a82826c99512ac2d52cea17b044ff44d5a2fd591979282b8f216ff.sol
  copies: 2
  family: d61212358ad6cbeb96059d6bf96a8a37
  upgradeable: 'no'
  admin: '0x815d20c7db5269da01743659b776d72b1759b27c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that an account with real code can no longer place orders here; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: typestr
  bytecode: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  has: 54726164652862797465733332206e6f6e63652c6164647265737320666972737450617274792c
  says: orders are EIP-712 Trade structs that name a maker (firstParty)
  for:
  - what
- id: ecrec
  bytecode: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  has: 6020604051602081039080840390855afa
  says: the signer is recovered with a STATICCALL that forwards all remaining gas
  for:
  - action
  - evidence-1
  - what
- id: sigcmp
  bytecode: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  has: 5b826020015173ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16141515610a1f57
  says: the recovered signer is compared with the order's maker field
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  has: 494e56414c49445f5349474e4154555245
  says: a mismatch gives INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271legacy
  bytecode: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noorder
  storage: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: storage holds no slot beyond the owner, domain, trade counts, item contract, fee token and fee
  for:
  - what
- id: expiry
  bytecode: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  has: '826101000151421115'
  says: each order carries its own expiry, compared with the block time
  for:
  - notes
- id: nopause
  selector: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: nopaused
  selector: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  fn: paused()(bool)
  absent: true
  says: the code has no paused flag
  for:
  - notes
- id: tradetx
  tx: '0xe4827d6d3b39fe9b84cd324ae95baab0dcd806f383b2ec829d3f87db916a2052'
  to: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  ok: true
  says: a trade on this exchange succeeded
  for:
  - evidence-2
- id: trademoved
  logs: '0x8562c38485b1e8ccd82e44f89823da76c98eb0ab'
  topic: '0xf2dbd98d79f00f7aff338b824931d607bfcc63d47307162470f25a055102d3b0'
  from: 6894308
  to: 6894308
  min: 1
  has: 79f66307d999e82ed8650ae3005eaf2aa4b64d81
  says: in that block the item contract logged a transfer naming the maker 0x79f66307d999e82ed8650ae3005eaf2aa4b64d81
  for:
  - evidence-2
  - justification
  - what
- id: tradetaker
  logs: '0x8562c38485b1e8ccd82e44f89823da76c98eb0ab'
  topic: '0xf2dbd98d79f00f7aff338b824931d607bfcc63d47307162470f25a055102d3b0'
  from: 6894308
  to: 6894308
  min: 1
  has: a5a0b7c3dd5dddbfbd51e56b9170bb6d1253788b
  says: the same transfer log names the taker 0xa5a0b7c3dd5dddbfbd51e56b9170bb6d1253788b
  for:
  - evidence-2
- id: enj
  call: '0xf629cbd94d3791c9250152bd8dfbdf380e2a3b9c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  is: 20468000000000000000000
  says: the contract holds 20,468 ENJ
  for:
  - notes
- id: fee
  call: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  fn: feeAmount()(uint256)
  is: 10000000000000000000
  says: the fee is 10 ENJ
  for:
  - notes
- id: owner
  call: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  fn: owner()(address)
  is: '0x815d20c7db5269da01743659b776d72b1759b27c'
  says: the owner is 0x815d20c7db5269da01743659b776d72b1759b27c
  for:
  - notes
- id: ownereoa
  code: '0x815d20c7db5269da01743659b776d72b1759b27c'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: notrades
  logs: '0xdc45529ac0fa3185f79a005e57def64f600c4e97'
  topic: '0xb9c320889af2d5fc0cb0ec14b1c39b8d65efeae8a85591826dd6b3c4d7e84bb2'
  from: 26437000
  to: 26438999
  count: 0
  says: the exchange logged no trade in blocks 26,437,000 to 26,438,999
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc45529a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''No pause stops the signed path today'' is not shown: only this exchange''s selectors
    were read; the fill also passes the item contract 0x8562c38485b1e8ccd82e44f89823da76c98eb0ab and the ENJ 0xf629cbd94d3791c9250152bd8dfbdf380e2a3b9c
    guards, unread; drop the sentence or back it with those reads; justification: ''Works until...'' claims a live
    exchange, but it has recovered nothing since block 8,415,406 (2019) and its item contract logged no transfer
    in the last 2,000 blocks; the card should  (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Moved to entry-by-own-signature-only (PQ-21), INFORMATIONAL candidate on bytecode: orders need
    the maker''s ECDSA signature, no direct way to place one. Refuter''s two objections (unread pause claim; live
    vs dormant) were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "591d0c0fd882c0c38b79f6df112e02a90d025e5be38aa7ec2e584a6570e66b30"
related: []
---

## What happens

This exchange fills an order only if the maker named in it signed it with ECDSA; no function places an order without a signature. If a maker's account takes real code, its orders fail and its tokens stay in its account; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xdc45529ac0fa3185f79a005e57def64f600c4e97#code) rejects an order with INVALID_SIGNATURE unless the recovered signer is its maker; it never asks a signer through ERC-1271.
- [A trade](https://etherscan.io/tx/0xe4827d6d3b39fe9b84cd324ae95baab0dcd806f383b2ec829d3f87db916a2052) filled a signed order: the maker's tokens went straight from the maker to the taker.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler's output. trade (0xce5993fd) calls validate (0xc16e50ef, offset 0x900), which decodes an EIP-712 Trade(bytes32 nonce,address firstParty,...,address secondParty,uint256 expires,uint8 count) order, returns EXPIRED if expires is past (offset 0x960), recovers the signer with ecrecover forwarding all gas (offset 0x1878, output slot zeroed first), and returns INVALID_SIGNATURE unless it equals firstParty (offset 0x9a9); TRADE_CLOSED when tradeCount reaches count. trade then requires secondParty to be zero or the caller (offset 0xfe7), and moves the items with transferFrom(address,address,uint256,uint256) on 0x8562c38485b1e8ccd82e44f89823da76c98eb0ab (slot 3) and ENJ (0xf629cbd94d3791c9250152bd8dfbdf380e2a3b9c, slot 4) with ERC-20 transferFrom, party to party. cancel (0x2c2ca756) requires msg.sender to equal the recovered signer (ACCESS_DENIED) and sets tradeCount to the maximum. The owner (0x815d20c7db5269da01743659b776d72b1759b27c, an account without code) can only set the fee, withdraw fees and transfer ownership; no function stores an order without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery's STATICCALL is preceded by GAS, so it forwards all gas (offset 0x1878).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a direct path for makers (PQ-19): the selectors are trade, validate, cancel, an order hash, tradeCount, signingDomain, feeToken, feeAmount, updateFee, withdrawFees and ownership functions; none places an order without the maker's signature.
- Ruled out: a signature checked after others relied on it (PQ-15): the order is checked in the same call that fills it.
- Ruled out: a lock of the maker's funds: items and ENJ move directly between maker and taker; the contract holds 20,468 ENJ, which the decompiled withdrawFees sends to the owner, and which no signature guards.
- Ruled out: a pause: pause() and paused() are absent; the owner could raise feeAmount (10 ENJ today) above makers' maxFee, which is not a pause in force today.
- Ruled out: the other address running this code is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
