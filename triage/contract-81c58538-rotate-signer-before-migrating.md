---
id: contract-81c58538-rotate-signer-before-migrating
format: 2
title: USDT escrow releases stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the escrow's Wormhole verifier is fixed.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xa665151933cfa41b1a28681408ec01efdf69ee7d'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep guardian accounts on ECDSA keys; depositors can use the emergency refund after the grace period if the verifier stops.
evidence_level: bytecode
sources:
- who: skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: third-party
checks:
- id: core-code
  bytecode: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the escrow code embeds the Wormhole core address
  for:
  - what
  - evidence-1
- id: wormhole
  call: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the escrow verifies with Wormhole core
  for:
  - what
  - evidence-1
- id: grace
  call: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  fn: GRACE_PERIOD()(uint256)
  is: '604800'
  says: depositors can refund after a seven-day grace period
  for:
  - what
  - evidence-2
- id: chain
  call: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  fn: remoteChainId()(uint16)
  is: '67'
  says: the remote chain id is 67
  for:
  - what
- id: tx
  tx: '0x6dc1ea44bb52c397193b4a3c74a817e4c704bea57cf6a063ed0ae7ca0aafbd33'
  to: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  ok: true
  says: a real transaction used the escrow at the block
  for:
  - what
  - evidence-3
- id: usdt
  call: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  fn: usdt()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the escrow settles in USDT
  for:
  - what
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
---

## What happens

This escrow releases USDT for cross-chain deals only after the Wormhole core verifies a message. Relayers submit guardian signatures, so a guardian with real code cannot vouch and releases stop. Depositors can reclaim their USDT after a seven-day grace period.

## Evidence

- The escrow's [decompiled code](https://github.com/ethereum/pq-chain-analysis/blob/main/code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol) shows the Wormhole verifier call.
- A [real transaction](https://etherscan.io/tx/0x6dc1ea44bb52c397193b4a3c74a817e4c704bea57cf6a063ed0ae7ca0aafbd33) used the escrow at block 26,660,000; the grace period is 604,800 seconds.
- The escrow settles in USDT; [depositors](https://etherscan.io/address/0x81c58538076f63d3a451244b5c3080f41b698f2a#code) can reclaim after the grace period if the verifier stops.

## Reviewer notes

### Mechanism

The escrow's receive path calls the Wormhole core's parseAndVerifyVM with the deal's VAA, checks the remote emitter and marks the VAA consumed before transferring USDT to the recipient. The Wormhole core address is embedded in the code and has no setter. emergencyRefund lets the depositor reclaim after GRACE_PERIOD (604,800 seconds), so a guardian migration stops settlement but does not permanently lock the deposit.

### Checks

- Decompiled runtime code: code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol; the code embeds Wormhole core 0x98f3c9e6.
- wormhole() = 0x98f3c9e6e3face36baad05fe09d375ef1464288b; remoteChainId() = 67; GRACE_PERIOD() = 604800 at block 26,660,000.
- Example transaction: 0x6dc1ea44bb52c397193b4a3c74a817e4c704bea57cf6a063ed0ae7ca0aafbd33 (block 26,660,000 window).
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
