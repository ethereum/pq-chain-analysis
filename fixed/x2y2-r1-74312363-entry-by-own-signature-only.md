---
id: x2y2-r1-74312363-entry-by-own-signature-only
format: 2
title: X2Y2 makers whose accounts take real code can no longer have their orders filled
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a maker moves its own account to real code; it then cannot list here.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74312363e45dcaba76c59ec49a7aa8a65a67eed3'
  name: X2Y2_r1
  label: 'X2Y2: Exchange'
  code: verified
  code_url: https://etherscan.io/address/0x6d7812d41a08bc2a910b562d8b56411964a4ed88#code
  proxy_of: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  copies: 2
  family: 0181b019b5d268b2e3a49c2f7f8c8e2e
  upgradeable: 'yes'
  admin: '0xf7735e2c7120c420ff3b619c66b763d2287165cb'
value:
  usd: 1539
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade the exchange to ask makers whose accounts have real code through ERC-1271 before they move.
evidence_level: source
checks:
- id: loop
  source: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  file: contracts/X2Y2_r1.sol
  line: 166
  has: _verifyOrderSignature(input.orders[i]);
  says: run checks the signature of every order it fills
  for:
  - what
- id: recover
  source: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  file: contracts/X2Y2_r1.sol
  line: 502
  has: orderSigner = ECDSA.recover(
  says: the order signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  file: contracts/X2Y2_r1.sol
  line: 512
  has: require(orderSigner == order.user, 'Order signature does not match');
  says: the recovered address must be the user named in the order
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: impl
  storage: '0x74312363e45dcaba76c59ec49a7aa8a65a67eed3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006d7812d41a08bc2a910b562d8b56411964a4ed88'
  says: the exchange runs this implementation through an EIP-1967 proxy
  for:
  - action
- id: admin
  storage: '0x74312363e45dcaba76c59ec49a7aa8a65a67eed3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000f7735e2c7120c420ff3b619c66b763d2287165cb'
  says: a proxy admin is set that can replace the implementation
  for:
  - action
- id: unpaused
  call: '0x74312363e45dcaba76c59ec49a7aa8a65a67eed3'
  fn: paused()(bool)
  is: 'false'
  says: the exchange is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74312363, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: X2Y2 exchange (verified, upgradeable proxy). run, called by the buyer, takes each order only
    with its maker''s ECDSA signature (line 512), with no ERC-1271 path. No function lets a maker list directly,
    and cancel needs a platform signer''s signature. Makers'' items stay in their wallets, pulled by approval (line
    282). Re-rated LOW -> INFORMATIONAL PQ-21: a maker with real code can no longer have orders filled. Not paused.
    The $1,539 is the exchange''s own ETH, not makers'' assets. The platform signer is the other row on this address.
    The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyOrderSignature (X2Y2_r1.sol:484-512) needs ECDSA by order.user, with no ERC-1271 and no direct maker path; proxy and admin slots read at the block"
  claims: "490e9fe0ea63ca5d1fe4aa967845c15e233512e8c4f0a70f0cc952e27fd26f40"
related: []
---

## What happens

The X2Y2 exchange fills an order only if the user named in it signed the order with ECDSA. A maker whose account takes real code can no longer list; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyOrderSignature](https://etherscan.io/address/0x6d7812d41a08bc2a910b562d8b56411964a4ed88#code) recovers the order signer with ECDSA and requires it to equal order.user.

## Reviewer notes

### Mechanism

run (X2Y2_r1.sol line 146) requires the caller to be shared.user, checks a platform signer's signature over the input, then calls _verifyOrderSignature for every order (line 166). _verifyOrderSignature (lines 484-512) hashes the order, recovers the signer with ECDSA over the eth-signed-message hash and requires it to equal order.user, the maker. There is no ERC-1271 branch and no function that places an order by a direct call from the maker. The exchange is an EIP-1967 proxy, not paused at the block, whose implementation the proxy admin can replace.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation source has no isValidSignature call; _verifyOrderSignature only compares the ECDSA result with order.user (line 512).
- Ruled out: a direct path: run checks every order's signature, even when the maker is the caller (line 166).
- Ruled out: paused: paused() is false at the block (check unpaused).
- Ruled out: the platform-signer check on the run input and cancel is a stored key the owner replaces; it is the separate rotate-signer-before-migrating row on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
