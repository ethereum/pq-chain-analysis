---
id: contract-bffd7974-sender-gas-limits
format: 2
title: Bridge releases sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Its sender sets the gas limit; a real release with 364 gas to spare runs out of gas under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  code: decompiled
  code_url: code/0xa6d46e83158f388b65cced1eefc68d9130aa8985d1889c63243c589ce02864c4.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 19354
  basis: held
activity:
  txs_90d: 123
impact: liveness
action: Have the account that sends releases re-estimate their gas limits for EIP-8151, which adds gas for each
  validator signature recovered.
evidence_level: bytecode
checks:
- id: sel
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 637570bbc6
  says: the code dispatches 0x7570bbc6, the release called in the replayed transaction
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given all but one 64th of the remaining gas (no fixed amount)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: SIGNATURE_THRESHOLD()(uint256)
  is: 2
  says: two validator signatures are required
  for:
  - what
- id: count
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: VALIDATOR_COUNT()(uint256)
  is: 3
  says: the bridge has three validators
  for:
  - what
- id: vals
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  data: '0xca1e7819'
  is: '0x000000000000000000000000389c95530a6a663c12e221298e35deee1cf1731b000000000000000000000000541417de330b4fc54b7fa6076b13bbe9f324fed7000000000000000000000000384b26a5415750ef2940cafa5577efb6430f0141'
  says: validators() returns the three validator addresses
  for:
  - what
- id: v1
  code: '0x541417de330b4fc54b7fa6076b13bbe9f324fed7'
  is: empty
  says: validator 0x541417de...fed7 has no code
  for:
  - what
- id: v2
  code: '0x389c95530a6a663c12e221298e35deee1cf1731b'
  is: empty
  says: validator 0x389c9553...731b has no code
  for:
  - what
- id: unpaused
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: paused()(bool)
  is: false
  at: 26538999
  says: the bridge is not paused at block 26,538,999
  for:
  - what
- id: later
  tx: '0x8d584c4bdb0a7fad5c1c012a813cb221ee8d788b5fc88d85d0f55e4f08d40094'
  to: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  ok: true
  says: a release to the bridge succeeded at block 26,534,111
  for:
  - what
- id: tx
  tx: '0xf9bdd9079b81cfd5d81d9bbc4545aefa6dc9700f980e489ef2c8e97a7ecb752d'
  to: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  ok: true
  says: a real release, limit 126,991, gasUsed 121,658, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xe833af91d054be92bbe67ec2348f8bfec12c3d04'
  is: empty
  says: 'the release''s sender has no code: it set its own gas limit'
  for:
  - action
  - justification
- id: payout
  logs: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  topic: '0x500c7ad37bd62734367d9ec9fcd63803797fca467a37537e4159e222c0d3e43e'
  from: 26409466
  to: 26409466
  count: 1
  has: 0183fef405372800
  says: the release paid out 0.10921114 ETH
  for:
  - what
- id: r-today
  replay: '0xf9bdd9079b81cfd5d81d9bbc4545aefa6dc9700f980e489ef2c8e97a7ecb752d'
  run: today
  ok: true
  says: the release succeeds replayed as sent, 121,658 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xf9bdd9079b81cfd5d81d9bbc4545aefa6dc9700f980e489ef2c8e97a7ecb752d'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its limit of 126,991
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  is: '137103349278305795'
  says: the bridge holds 0.1371 ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  is: '19125733487'
  says: the bridge holds 19,125.733487 USDT
  for:
  - notes
- id: c-fee-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfde0790a0e0ebcc816657746d4220fabdbe92cb9'
  is: '370013290043115'
  at: 26409465
  says: fee recipient before
  for:
  - what
- id: c-fee-after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfde0790a0e0ebcc816657746d4220fabdbe92cb9'
  is: '588873290043115'
  at: 26409466
  says: 'fee recipient after: +0.00021886 ETH'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bffd7974, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the release was 0.10943 ETH, not 0.10921114 ETH. The bridge''s balance fell by 0.10943
    ETH; the recipient got 0.10921114 ETH and the fee recipient 0xfde0...2cb9 got 0.00021886 ETH. Write: ''A real
    release of 0.10943 ETH (0.10921114 ETH to the recipient after a fee), sent with 364 gas to spare, runs out of
    gas replayed under EIP-8151; it succeeds today.''; evidence-1: the STATICCALL is not ''given all remaining gas''.
    EIP-150 forwards at most all but one 64th. Write: ''recovers validator signat (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified bridge: a release needs 2 of 3 validator signatures recovered with no fixed gas (two cold,
    +6,200). Release 0xf9bdd907 (0.10943 ETH; limit 126,991; smallest passing 126,627 by author''s and refuter''s
    eth_call bisects; 364 spare) runs out of gas in the dossier''s EIP-8151 replay. The sending EOA sets the limit;
    not paused, releases continue. LOW PQ-18, liveness, whose not set, candidate (no more-gas run). Refuter objected
    to the release amount and ''all remaining gas''; the reader fixed both with the refuter''s checks and resubmitted
    ACCEPTED.'
related: [contract-bffd7974-rotate-signer-before-migrating]
---

## What happens

This unverified bridge pays out a transfer when two of its three validators sign; each is recovered by ecrecover with no fixed gas amount. A real release of 0.10943 ETH (0.10921114 ETH to the recipient after a fee), sent with 364 gas to spare, runs out of gas replayed under EIP-8151.

## Evidence

- [The bytecode](https://etherscan.io/address/0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678#code) recovers validator signatures by a call to the ecrecover precompile given all but one 64th of the remaining gas (no fixed amount).
- [A real release](https://etherscan.io/tx/0xf9bdd9079b81cfd5d81d9bbc4545aefa6dc9700f980e489ef2c8e97a7ecb752d) with a 126,991 gas limit succeeds replayed today and runs out of gas replayed under EIP-8151.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Constants SIGNATURE_THRESHOLD() = 2 and VALIDATOR_COUNT() = 3; validators() returns 0x389c9553...731b, 0x541417de...fed7 and 0x384b26a5...0141; the decompiler did not resolve 0x7570bbc6, the release called in the replayed transaction, whose trace recovered 0x541417de...fed7 and 0x389c9553...731b (both isValidator, no code). The recovery is a STATICCALL to address 1 given GAS (bytes 855afa), so the code fixes no gas amount. Release 0xf9bdd907...752d (block 26,409,466) from 0xe833af91...3d04 (no code, not a validator) paid 0.10921114 ETH to 0xf2140102...eba7 and a 0.00021886 ETH fee: limit 126,991, gasUsed 121,658. The same input as an eth_call at block 26,409,465 succeeds with gas 126,627 and fails at 126,626 and below (author's bisect; reverting calls answered 502 at the gateway, read as failures; not re-runnable as a check): 364 gas spare against two cold recoveries (+6,200). The dossier's eip8151 replay runs out of gas. No more-gas run exists, so that more gas fixes it rests on the code forwarding all gas to the recovery; the card stays a candidate. Releases continue after the block (0x8d584c4b...0094 at 26,534,111 succeeded); paused() is false at 26,538,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given all but one 64th of the remaining gas (no fixed amount).
- Ruled out: a path closed for good: the bridge is not paused at block 26,538,999 and a release succeeded at block 26,534,111.
- Ruled out: the old card's transaction 0xb3bc1bc8794448071824472e0c859d89c6c7910e5f650acea03f1c23a210da8a: the dossier holds no replay of it, so it is not cited.
- Ruled out: the validators' migration notice: a separate row (bffd7974-rotate-signer-before-migrating), not folded here.
- Ruled out: whose the held ETH and USDT are: the code is unverified, so whose is left open.

### Questions

- Replay 0xf9bdd9079b81cfd5d81d9bbc4545aefa6dc9700f980e489ef2c8e97a7ecb752d with run eip8151_more_gas: the dossier has only today and eip8151, so that more gas fixes it is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
