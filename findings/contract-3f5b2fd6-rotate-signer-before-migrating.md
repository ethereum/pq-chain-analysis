---
id: contract-3f5b2fd6-rotate-signer-before-migrating
format: 2
title: Payment escrow releases stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the escrow's Wormhole verifier is fixed.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/f2443e345f0ea0507cfb4dcc6604179f28fa3c20de303d5184573af8bd94c20a.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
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
  claims: "3a9c0103e0c69c05a09a932d1267e3e6128ca3139ecf80062ec667d0119505a0"
related: []
unfixed: third-party
checks:
- id: core-code
  bytecode: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the escrow code embeds the Wormhole core address
  for:
  - what
  - evidence-1
- id: wormhole
  call: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the escrow verifies with Wormhole core
  for:
  - what
  - evidence-1
- id: grace
  call: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  fn: GRACE_PERIOD()(uint256)
  is: '604800'
  says: GRACE_PERIOD() reads 604,800 seconds, seven days
  for:
  - what
  - evidence-2
  - action
  - evidence-3
- id: chain
  call: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  fn: remoteChainId()(uint16)
  is: '67'
  says: the remote chain id is 67
  for:
  - what
- id: tx
  tx: '0x956c821c50b3820464dd9edd5dfe7254f1df6e787ede48647eac63fb57112a72'
  to: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  ok: true
  says: a real release through the guardian-verified path succeeded before the block
  for:
  - what
  - evidence-3
  - evidence-2
- id: tokens
  call: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  fn: paymentTokens()(address[])
  is:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x0000000000000000000000000000000000000000'
  says: the escrow accepts USDT and USDC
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
  selector: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  fn: emergencyRefund(uint256)
  says: the escrow has an emergencyRefund function
  for:
  - what
  - action
  - evidence-3
- id: refund-caller
  bytecode: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  has: 8282541694853303610c8257
  says: emergencyRefund compares the caller with an address stored for the deal and reverts on a mismatch
  for:
  - notes
- id: refund-grace
  bytecode: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  has: 62093a808101809111610c6e57421115610c5557
  says: emergencyRefund adds 604,800 seconds to a time stored for the deal and reverts unless the block time is past it
  for:
  - notes
- id: refund-pay
  bytecode: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  has: 610c3782600283015416600383019788549161156c56
  says: emergencyRefund then passes the deal's stored payment token to the code's payment routine
  for:
  - notes
- id: refund-transfer
  bytecode: '0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c'
  has: 63a9059cbb60e01b
  says: the code calls a token's transfer(address,uint256) to pay a token deal
  for:
  - notes
---

## What happens

This escrow releases USDT and USDC for cross-chain deals only after the Wormhole core verifies a message. Relayers submit guardian signatures, so a guardian with real code cannot vouch and releases stop. It also has an emergency refund function and a seven-day grace period.

## Evidence

- The escrow's [decompiled code](https://github.com/ethereum/pq-chain-analysis/blob/main/code/f2443e345f0ea0507cfb4dcc6604179f28fa3c20de303d5184573af8bd94c20a.sol) shows the Wormhole verifier call.
- A [real transaction](https://etherscan.io/tx/0x956c821c50b3820464dd9edd5dfe7254f1df6e787ede48647eac63fb57112a72) released through the escrow before block 26,660,000; the grace period is 604,800 seconds.
- The escrow settles in USDT and USDC and has an [emergency refund](https://etherscan.io/address/0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c#code) function; its grace period reads 604,800 seconds.

## Reviewer notes

### Mechanism

The escrow's receive path calls the Wormhole core's parseAndVerifyVM with the deal's VAA, checks the remote emitter and marks the VAA consumed before transferring USDT and USDC to the recipient. The Wormhole core address is embedded in the code and has no setter. emergencyRefund (decompiled code, code/f2443e345f0ea0507cfb4dcc6604179f28fa3c20de303d5184573af8bd94c20a.sol lines 343-385) reverts unless the caller is the address stored for the deal (check refund-caller), and unless the block time is past the deal's stored time plus 604,800 seconds (refund-grace); it then pays the deal's payment through the code's payment routine (refund-pay, refund-transfer). So after the grace period the address stored for the deal can move the deposit out: a guardian migration stops settlement but does not lock it.

### Checks

- Decompiled runtime code: code/f2443e345f0ea0507cfb4dcc6604179f28fa3c20de303d5184573af8bd94c20a.sol; the code embeds Wormhole core 0x98f3c9e6.
- wormhole() = 0x98f3c9e6e3face36baad05fe09d375ef1464288b; remoteChainId() = 67; GRACE_PERIOD() = 604800 at block 26,660,000.
- Example transaction: 0x956c821c50b3820464dd9edd5dfe7254f1df6e787ede48647eac63fb57112a72 (block 26,660,000 window).
- Wormhole core source: ecrecover at Messages.sol line 93; quorum(19) = 13.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: corrected on task #3951: the example release is before the block, not at it.
- 2026-12-21: on task #3951, the refund sentences narrowed to what the checks show, and bytecode checks back the refund's caller, time and payment.
