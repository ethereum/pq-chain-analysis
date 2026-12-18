---
id: contract-2954c86e-signed-shortcut-lost
format: 2
title: Subscribers whose accounts take real code can no longer be charged here
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a subscriber moves its account to real code; it can stop or pay by a direct ZRX call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  code: bytecode
  code_url: https://etherscan.io/address/0x2954c86ee2ea63817bb88bd1330c3d93ac960179#code
  copies: 40
  family: 922da416f10c1f6da15d74a393c159bd
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: exec
  selector: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)
  says: executeSubscription is in the code
  for:
  - evidence-1
  - justification
  - what
- id: notready
  bytecode: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  has: 537562736372697074696f6e206973206e6f74207265616479
  says: the revert when the recovered signer is not the subscriber passed in
  for:
  - evidence-1
  - justification
  - what
- id: fromgas
  bytecode: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  has: 6323b872dd
  says: the code pulls tokens with transferFrom from the subscriber
  for:
  - whose
- id: token
  storage: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  slot: '0x2'
  is: '0x000000000000000000000000e41d2489571d322189246dafa5ebde1f4699f498'
  says: the token is ZRX
  for:
  - what
- id: amount
  storage: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000163f71b19b8c50000'
  says: 25.65 ZRX per period
  for:
  - what
- id: period
  storage: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000278d00'
  says: period of 2,592,000 seconds
  for:
  - what
- id: approve
  selector: '0xe41d2489571d322189246dafa5ebde1f4699f498'
  fn: approve(address,uint256)
  says: ZRX lets a holder change its allowance directly
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  is: '0'
  says: holds no ETH
  for:
  - what
- id: gasfee
  call: '0x2954c86ee2ea63817bb88bd1330c3d93ac960179'
  fn: gasPrice()(uint256)
  is: '1350000000000000000'
  says: the stored fee the subscriber pays the caller on each charge is 1.35 ZRX
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-2954c86e-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: each charge also pays the stored 1.35 ZRX gasPrice from the subscriber to the caller;
    the card should say 25.65 ZRX plus a 1.35 ZRX fee (27 ZRX) every 30 days (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified Groundhog-style ZRX subscription: executeSubscription requires the recovered signer to
    equal the subscriber named in the call (decompile; recovery with all gas), and the subscriber can stop every
    future pull without migrating (ZRX allowance to zero), so not PQ-15: moved from signature-rechecked MEDIUM to
    signed-shortcut-lost, INFORMATIONAL PQ-19. Holds no ETH. Corrected after two refuters: the charge is 25.65 ZRX
    (slot 3) plus a 1.35 ZRX fee to the caller (gasPrice()). Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle every claim: executeSubscription selector, the not-ready revert, transferFrom, stored ZRX token, amount, period and 1.35 ZRX fee, and a zero ETH balance."
  claims: "5f9a99b1f79a35180bbfc7752fe6cd1989e84d2f7eeade451764dfdaa55e2fb6"
related: []
---

## What happens

It charges a subscriber 25.65 ZRX plus a 1.35 ZRX fee every 30 days when the subscriber's ECDSA signature recovers to the subscriber named in the call. A subscriber whose account takes real code can no longer be charged (an EIP-7702 delegation still works). It holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x2954c86ee2ea63817bb88bd1330c3d93ac960179#code): executeSubscription reverts unless the recovered signer equals the subscriber passed in.

## Reviewer notes

### Mechanism

Unverified code read through a decompile. executeSubscription(from,to,token,amount,period,gasPrice,nonce,sig) requires to, token, amount, period and gasPrice to equal the stored terms, hashes them, recovers the signer through the precompile with all remaining gas, and requires it to equal from (revert 'Subscription is not ready...'). It then pulls amount from 'from' to the stored recipient with transferFrom and pays gasPrice from 'from' to the caller. The subscriber can stop all pulls with ZRX approve(this,0), or pay the recipient directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 40 addresses run this code.
- Ruled out: fixed gas: the call to the precompile gets GAS (offset 0x10f0).
- Ruled out: a rated re-checked signature: the subscriber can revoke its ZRX allowance at any time without migrating, so the recipient cannot rely on future pulls.
- Ruled out: a cancel by signature: no cancelSubscription selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
