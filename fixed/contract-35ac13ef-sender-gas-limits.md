---
id: contract-35ac13ef-sender-gas-limits
format: 2
title: TaskonFund withdrawals sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: The sender sets the gas limit; a real withdrawal with about 70 gas to spare runs out of gas under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  code: decompiled
  code_url: code/0xe44385fd5ad0b93a89f9b9080f10b5768edeebec7d10c1a40562d8ec2f1cf3f9.sol
  proxy_of: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  copies: 4
  family: a26ec3fd1e90fe0259eec37d5bc3cdf3
  upgradeable: 'yes'
  admin: '0x2d9d5423858aaa7f2beba63d130dc3d500e058cb'
value:
  usd: 20277
  basis: held
activity:
  txs_90d: 2254
impact: liveness
action: Re-estimate withdrawal gas limits after EIP-8151 activates; a withdrawal that ran out of gas can be resent
  before its expiry block.
evidence_level: bytecode
checks:
- id: name
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  fn: name()(string)
  is: TaskonFund
  says: the proxy's name() is TaskonFund
  for:
  - what
- id: impl
  storage: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000097edcc0f6bb77191b4bf69a930e6d2383397433a'
  says: the proxy runs the code at 0x97edcc0f...433a
  for:
  - what
- id: sel
  says: the implementation dispatches 0x35a776ca, the signed withdrawal
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 6335a776ca
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 600060018a858585604051600081526020016040526040516120fb949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 5441534b4f4e46554e443a20696e76616c696420736967
  says: withdrawals revert with 'invalid sig' when the signatures do not pass
  for:
  - evidence-1
  - what
- id: expired
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 5441534b4f4e46554e443a2077697468647261772065787069726564
  says: a withdrawal past its expiry block reverts 'withdraw expired'
  for:
  - action
- id: dupnonce
  bytecode: '0x97edcc0f6bb77191b4bf69a930e6d2383397433a'
  has: 5441534b4f4e46554e443a206475706c6963617465206e6f6e6365
  says: a used nonce reverts 'duplicate nonce'; a reverted withdrawal leaves its nonce unused
  for:
  - action
- id: issigner
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  data: '0x7df73e2700000000000000000000000095c3e39534ca9d0a2add24b3b193987c8d9b0412'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x95c3e395...0412 is in the stored signer set
  for:
  - what
- id: tx
  tx: '0xb6045657d5d378d6b76c177a336b34f9ea043dc6d1c6e3fae5f358ad3d5088a3'
  to: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  ok: true
  says: a real withdrawal, limit 211,279, gasUsed 208,457, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xc7d3f8831992164d2ea49b2fc356f1eb4f8fe99d'
  is: empty
  says: 'the sender has no code: it set its own gas limit'
  for:
  - evidence-2
  - justification
- id: call-before
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  data: '0x35a776ca00000000000000000000000000000000000000000000000000000000001ffbc800000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000c7d3f8831992164d2ea49b2fc356f1eb4f8fe99d00000000000000000000000000000000000000000000000000003e078723a786000000000000000000000000000000000000000000000000000000000192c91600000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000493e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004112dc7618acefde9244ccab01e3f7b02e1ef672b95c9e25975c678630e3dc019066572e728dc784c01001c2a5a470e92785c22ec971f747ec16db6284e9c03b901c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc7d3f8831992164d2ea49b2fc356f1eb4f8fe99d'
  at: 26393352
  is: 0x
  says: the same withdrawal from the same sender succeeds as a call at block 26,393,352
  for:
  - action
  - justification
  - what
- id: r-today
  replay: '0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01'
  run: today
  ok: true
  says: a withdrawal replayed as sent succeeds, using 181,909 gas
  for:
  - evidence-3
  - what
- id: r-8151
  replay: '0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01'
  run: eip8151
  ok: true
  says: under EIP-8151 it uses 185,009, 3,100 more, within its 276,780 limit
  for:
  - evidence-3
  - justification
  - what
- id: later
  tx: '0x1c58e0f83f92f683d4d01af34e9ddd4cb98c277d70f49d54ab92ea33beef982f'
  to: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  ok: true
  says: a withdrawal to the proxy succeeded at block 26,537,726
  for:
  - what
- id: wpausednow
  call: '0x35ac13efaab970f32269b61e4704f4377ce7a0ad'
  fn: withdrawPaused()(bool)
  is: false
  at: 26538999
  says: withdrawals are not paused at block 26,538,999
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-35ac13ef-gas, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: TASKONFUND proxy: a user''s withdrawal recovers the stored signer (cold in tx 0xb6045657, +3,100)
    with no fixed gas; that withdrawal (limit 211,279; smallest passing 211,212 by author''s and refuter''s eth_call
    bisects; 67 spare) fails under EIP-8151. The withdrawing user sets the limit and can resend. Not paused. LOW
    PQ-18, liveness, whose not set, candidate (no replay). Refuter agreed with no objection.'
related: []
---

## What happens

TaskonFund pays a withdrawal when its signature recovers, by ecrecover, to a stored signer; the code fixes no gas amount for the recovery. A real withdrawal left about 70 gas to spare at its sender's limit, less than a recovery adds under EIP-8151; no replay of it exists.

## Evidence

- [The implementation](https://etherscan.io/address/0x97edcc0f6bb77191b4bf69a930e6d2383397433a#code) recovers withdrawal signatures by a call to the ecrecover precompile given all remaining gas.
- [A real withdrawal](https://etherscan.io/tx/0xb6045657d5d378d6b76c177a336b34f9ea043dc6d1c6e3fae5f358ad3d5088a3) set a 211,279 gas limit and used 208,457 after refunds.
- [Another withdrawal](https://etherscan.io/tx/0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01), sent with more margin, passes replayed under EIP-8151 and uses 3,100 more gas.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Proxy 0x35ac13ef...a0ad (EIP-1967) runs 0x97edcc0f...433a (name() is TaskonFund). Withdraw 0x35a776ca(id, assets, recipient, nonce, expiry block, signatures) rejects a used nonce, a paused state or a passed expiry block, recovers each 65-byte signature with a STATICCALL to address 1 given GAS, and needs getM() recoveries in the stored signer set (one key, 0x95c3e395...0412); else 'TASKONFUND: invalid sig'. The signer's account is not otherwise touched, so its recovery is cold (+3,100 under EIP-8151). Tx 0xb6045657...88a3 (block 26,393,353) from 0xc7d3f883...e99d, the recipient itself, withdrew 0.1 USDC and 0.3 USDT with one signature: limit 211,279, gasUsed 208,457 after refunds. The same input as an eth_call from that sender at block 26,393,352 succeeds with gas 211,212 and reverts with 211,211 (author's bisect; gas is not a check field, so not re-runnable as a check): 67 gas spare, less than even the 200 of a warm recovery. The dossier's replay of withdrawal 0xe3615317...f01 (limit 276,780) uses 181,909 today and 185,009 under EIP-8151, 3,100 more, and passes. Withdrawals continue after the block (0x1c58e0f8...982f at 26,537,726 succeeded). The code forwards all gas to the recovery, so a higher limit should pass; no more-gas run exists, so the card stays a candidate.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given all remaining gas (bytes 855afa).
- Ruled out: a path closed for good: withdrawals are not paused at block 26,538,999, and a withdrawal succeeded at block 26,537,726.
- Ruled out: the replay of withdrawal 0xe36153178fe3fcf99e56b59d807f80dfb47aed292dc65304d1d6a4153e1daf01 failing: it passes under EIP-8151 at its own limit; only tightly estimated withdrawals fail.
- Ruled out: the stored signer's migration notice: filed separately as contract-35ac13ef-rotate-signer-before-migrating (INFORMATIONAL PQ-17); not folded here.
- Ruled out: whose the held tokens are: that card leaves it open (the owner moves tokens out without a signature), and so does this one.
- Ruled out: the other three addresses of the family: not re-read here; the study puts all of the family's value at this one.

### Questions

- Replay 0xb6045657d5d378d6b76c177a336b34f9ea043dc6d1c6e3fae5f358ad3d5088a3 under eip8151 and eip8151_more_gas: the dossier holds no replay of it, so the failure and the fix rest on the eth_call bisect and on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
