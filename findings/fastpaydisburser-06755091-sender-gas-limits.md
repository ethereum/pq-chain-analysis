---
id: fastpaydisburser-06755091-sender-gas-limits
format: 2
title: FastPay disbursements sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate fixes
  it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0675509169e25134248563c675c15b62618cc479'
  name: FastPayDisburser
  project: fastpay-lab
  code: verified
  code_url: https://etherscan.io/address/0x0675509169e25134248563c675c15b62618cc479#code
  copies: 1
  upgradeable: 'no'
  admin: '0x865abc22a72788403c5f89a6049fa42f21336747'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 202
impact: liveness
action: Have the backend wallet and the relay that send disburse calls re-estimate their gas limits after EIP-8151
  activates.
evidence_level: executed
checks:
- id: project
  source: '0x0675509169e25134248563c675c15b62618cc479'
  file: src/FastPayDisburser.sol
  line: 14
  has: On-chain counterpart to FastPay Lab's off-chain disbursement engine
  says: the verified source names FastPay Lab as the team behind this contract
  for:
  - project
  - what
- id: recover
  source: '0x0675509169e25134248563c675c15b62618cc479'
  file: src/FastPayDisburser.sol
  line: 336
  has: if (digest.recover(authorization) != paymentAuthorizer) revert InvalidAuthorization();
  says: the recovered signer must equal the stored payment authorizer
  for:
  - evidence-1
  - what
- id: entry
  source: '0x0675509169e25134248563c675c15b62618cc479'
  file: src/FastPayDisburser.sol
  lines:
  - 496
  - 498
  has: hashSingleAuthorization(msg.sender, token, recipient, amount, allocationId, expiry), expiry, authorization
  says: disburseToken checks the authorizer's signature before paying
  for:
  - action
  - evidence-1
  - what
- id: callers
  source: '0x0675509169e25134248563c675c15b62618cc479'
  file: src/FastPayDisburser.sol
  lines:
  - 25
  - 26
  has: the internal engine's own backend wallet, calling directly
  says: the source names a backend wallet and a relay path as the callers
  for:
  - action
- id: ozrecover
  source: '0x0675509169e25134248563c675c15b62618cc479'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - justification
- id: gas
  bytecode: '0x0675509169e25134248563c675c15b62618cc479'
  has: 82805260015afa
  says: the recovery is a STATICCALL to address 1 given GAS, not a fixed amount
  for:
  - justification
  - what
- id: authorizer
  call: '0x0675509169e25134248563c675c15b62618cc479'
  fn: paymentAuthorizer()(address)
  is: '0x19143370d2D7D350c925De0d618352E48d7113Db'
  says: the payment authorizer at the block
  for:
  - what
- id: paused
  call: '0x0675509169e25134248563c675c15b62618cc479'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: tx
  tx: '0xd0a0b151816f85daa53b7d31a75d17b7ec34f2d5e7f52af49c44ac8475270210'
  to: '0x0675509169e25134248563c675c15b62618cc479'
  ok: true
  says: the payment was sent straight to this contract and succeeded
  for:
  - evidence-2
  - what
- id: sender-code
  code: '0x2e2bbef0221c3fdbb63d6aa3a546f32b1b099c40'
  is: empty
  says: its sender has no code
  for:
  - what
- id: replay-today
  replay: '0xd0a0b151816f85daa53b7d31a75d17b7ec34f2d5e7f52af49c44ac8475270210'
  run: today
  ok: true
  says: the payment replays as sent under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0xd0a0b151816f85daa53b7d31a75d17b7ec34f2d5e7f52af49c44ac8475270210'
  run: eip8151
  ok: false
  says: the same payment fails under EIP-8151 alone with its gas limit
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06755091, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: FastPayDisburser (verified, fastpay-lab): a real disburseToken (tx 0xd0a0b151, gas limit 136,890)
    passes today and fails under EIP-8151 alone; the recovery gets all remaining gas, so a higher sender limit fixes
    it. PQ-18, LOW, candidate (no more-gas replay). Refuter agrees. The paymentAuthorizer migration notice is separate.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: disburseToken checks paymentAuthorizer via ECDSA.recover (line 336) with all gas; tx 0xd0a0b151 limit 136,890, used 126,336 plus >=7,600 refunds leaves <3,100 headroom."
  claims: "7d7d32bcebc9e4f2c1eba73bf50d20979ea3ba065373b1230dd6c8c12827a6f0"
related: []
---

## What happens

FastPay Lab's disburser pays out only when the payment authorizer's ECDSA signature recovers; the recovery gets all remaining gas. A real USDC payment sent with a tight gas limit succeeds today and fails under EIP-8151, where each recovery costs more.

## Evidence

- [disburseToken](https://etherscan.io/address/0x0675509169e25134248563c675c15b62618cc479#code) recovers the signer with ECDSA and reverts unless it is the payment authorizer.
- [A disburseToken payment](https://etherscan.io/tx/0xd0a0b151816f85daa53b7d31a75d17b7ec34f2d5e7f52af49c44ac8475270210) succeeds as sent and fails when replayed under EIP-8151 with the same gas limit.

## Reviewer notes

### Mechanism

disburse, disburseBatch, disburseToken and disburseBatchToken all call _requireValidAuthorization, which recovers the signer of the digest with OpenZeppelin ECDSA.recover (line 336) and reverts unless it equals the stored paymentAuthorizer (an account with no code at the block). The compiled recovery is a STATICCALL to address 1 given GAS, so it receives all but 1/64 of the remaining gas; no gas amount is fixed in the code. Transaction 0xd0a0b151 is a direct disburseToken call of USDC from an account with no code, with one signature. It succeeds as sent, and its replay under EIP-8151 alone fails with the same gas limit: the extra recovery cost, the gas refund that lowers the receipt's gas used below the execution peak, and the 1/64 that each call holds back leave the sender's limit short. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given GAS (bytecode 82805260015afa), so this is not a fixed-gas finding.
- Ruled out: an ERC-1271 path for an authorizer with code: _requireValidAuthorization only compares the ECDSA-recovered address (line 336). The replay with real code at the authorizer reverts; that is the separate migration notice for the authorizer key, replaceable by the owner through setPaymentAuthorizer, and is not folded into this card.
- Ruled out: another signed step in the replayed transaction: it is a single direct call to this address, and its only signature check is the authorizer's.
- Ruled out: a paused or closed path: paused() is false at the block and USDC is on the token allowlist.

### Questions

- No replay with more gas is recorded for this transaction; that a higher gas limit makes it pass rests on the recovery being given all remaining gas, not on an executed run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
