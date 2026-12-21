---
id: contract-81c58538-rotate-signer-before-migrating
format: 2
title: USDT escrow releases stop if Wormhole guardians take real code
status: confirmed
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
action: Keep guardian accounts on ECDSA keys, and check that the escrow's emergency refund returns deposits before they migrate.
evidence_level: bytecode
sources:
- who: skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: anyone submits the release VAA (decompiled 0xf953cec7, no caller check); the core address is embedded; the refund bytecode checks back liveness"
  claims: "4493d41442de9bcf3efd421868f9c49273cc355d22ff2dc6007732630adefec0"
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
  says: GRACE_PERIOD() reads 604,800 seconds, seven days
  for:
  - what
  - evidence-2
  - action
  - evidence-3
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
  says: a real release through the guardian-verified path succeeded before the block
  for:
  - what
  - evidence-3
  - evidence-2
- id: usdt
  call: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  fn: usdt()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the escrow settles in USDT
  for:
  - what
  - evidence-2
  - evidence-3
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
- id: refund
  selector: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  fn: emergencyRefund(uint256)
  says: the escrow has an emergencyRefund function
  for:
  - what
  - action
  - evidence-3
- id: refund-caller
  bytecode: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  has: 8383541696873303610f0b57
  says: emergencyRefund compares the caller with an address stored for the deal and reverts on a mismatch
  for:
  - notes
- id: refund-grace
  bytecode: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  has: 62093a808101809111610ef857421115610ee157
  says: emergencyRefund adds 604,800 seconds to a time stored for the deal and reverts unless the block time is past it
  for:
  - notes
- id: refund-pay
  bytecode: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  has: 610eb191907f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec761134256
  says: emergencyRefund then passes USDT to the code's payment routine
  for:
  - notes
- id: refund-transfer
  bytecode: '0x81c58538076f63d3a451244b5c3080f41b698f2a'
  has: 5b60405163a9059cbb60e01b
  says: the payment routine calls the token's transfer(address,uint256)
  for:
  - notes
---

## What happens

This escrow releases USDT for cross-chain deals only after the Wormhole core verifies a message. Relayers submit guardian signatures, so a guardian with real code cannot vouch and releases stop. It also has an emergency refund function and a seven-day grace period.

## Evidence

- The escrow's [decompiled code](https://github.com/ethereum/pq-chain-analysis/blob/main/code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol) shows the Wormhole verifier call.
- A [real transaction](https://etherscan.io/tx/0x6dc1ea44bb52c397193b4a3c74a817e4c704bea57cf6a063ed0ae7ca0aafbd33) released through the escrow before block 26,660,000; the grace period is 604,800 seconds.
- The escrow settles in USDT and has an [emergency refund](https://etherscan.io/address/0x81c58538076f63d3a451244b5c3080f41b698f2a#code) function; its grace period reads 604,800 seconds.

## Reviewer notes

### Mechanism

The escrow's receive path calls the Wormhole core's parseAndVerifyVM with the deal's VAA, checks the remote emitter and marks the VAA consumed before transferring USDT to the recipient. The Wormhole core address is embedded in the code and has no setter. emergencyRefund (decompiled code, code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol lines 266-288) reverts unless the caller is the address stored for the deal (check refund-caller), and unless the block time is past the deal's stored time plus 604,800 seconds (refund-grace); it then pays USDT through the code's payment routine (refund-pay, refund-transfer). So after the grace period the address stored for the deal can move the deposit out: a guardian migration stops settlement but does not lock it.

### Checks

- Decompiled runtime code: code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol; the code embeds Wormhole core 0x98f3c9e6.
- wormhole() = 0x98f3c9e6e3face36baad05fe09d375ef1464288b; remoteChainId() = 67; GRACE_PERIOD() = 604800 at block 26,660,000.
- Example transaction: 0x6dc1ea44bb52c397193b4a3c74a817e4c704bea57cf6a063ed0ae7ca0aafbd33 (block 26,660,000 window).
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: corrected on task #3951: the example release is before the block, not at it.
- 2026-12-21: on task #3951, the refund sentences narrowed to what the checks show, and bytecode checks back the refund's caller, time and payment.
