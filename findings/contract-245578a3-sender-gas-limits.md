---
id: contract-245578a3-sender-gas-limits
format: 2
title: Tight-limit sweeps through this wallet factory run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A sweep sent with little spare gas fails once the recovery costs more; its sender can raise the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x245578a375b1eac852538ed289a709098354bd18'
  code: decompiled
  code_url: code/0xfa4c48809114ede2d0dd3e68fbda580c080049fcd7d96e1433214d14341f1ec2.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 141
impact: liveness
action: Re-estimate under EIP-8151 the gas limit of signed sweep transactions sent to this factory, before the fork.
evidence_level: executed
checks:
- id: tx
  tx: '0x2ed61067516436bde0bcc5537b2466b4fbbf4766d47514cb380f3f890b163c04'
  to: '0x245578a375b1eac852538ed289a709098354bd18'
  ok: true
  says: 'the sweep calls this factory and succeeded: limit 107,039, used 98,647; least that passes 106,323 by eth_call
    bisect at block 26,409,446'
  for:
  - action
  - evidence-1
  - what
- id: replay-today
  replay: '0x2ed61067516436bde0bcc5537b2466b4fbbf4766d47514cb380f3f890b163c04'
  run: today
  ok: true
  says: the replay of the sweep today reproduces its receipt
  for:
  - evidence-1
  - justification
  - what
- id: replay-8151
  replay: '0x2ed61067516436bde0bcc5537b2466b4fbbf4766d47514cb380f3f890b163c04'
  run: eip8151
  ok: false
  says: under EIP-8151 the sweep runs out of gas at its sender's limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-gas
  bytecode: '0x245578a375b1eac852538ed289a709098354bd18'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the call to the recovery precompile 0x01 takes GAS: no fixed amount'
  for:
  - evidence-2
  - justification
  - what
- id: sel
  bytecode: '0x245578a375b1eac852538ed289a709098354bd18'
  has: 63766ef503
  says: the sweep's function selector 0x766ef503 is in the factory's dispatcher
  for:
  - what
- id: domain
  bytecode: '0x245578a375b1eac852538ed289a709098354bd18'
  has: 57616c6c6574466163746f7279
  says: the EIP-712 domain name in the code is WalletFactory
  for:
  - what
- id: role-str
  bytecode: '0x245578a375b1eac852538ed289a709098354bd18'
  has: 2ba0a62622aa2fa320a1aa27a92cafa7a822a920aa27a9
  says: the code builds the role name WALLET_FACTORY_OPERATOR (shifted left 73 bits) for its hasRole check
  for:
  - what
- id: role
  call: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  fn: hasRole(address,bytes32)(bool)
  args:
  - '0x945639cd3ca6b237d7269ee209580d3ad9bc1f1a'
  - '0xee133473a313a32d7c26f57df77565582ee3801223b137ef026ae3a9138b9495'
  is: 'true'
  says: the recovered signer holds keccak256(abi.encode("WALLET_FACTORY_OPERATOR")) in the role store
  for:
  - what
- id: transfer-sel
  bytecode: '0x245578a375b1eac852538ed289a709098354bd18'
  has: 639a242657
  says: the factory calls transferNative(address,address,uint256) on the wallet
  for:
  - what
- id: sweep-log
  logs: '0x245578a375b1eac852538ed289a709098354bd18'
  topic: '0xa114c9472a08cd924cd4d329987bc478f2444e4767df9a81d818512656e73aa4'
  from: 26409447
  to: 26409447
  count: 1
  says: the factory logged one sweep in the failing transaction's block
  for:
  - what
- id: signer-code
  code: '0x945639cd3ca6b237d7269ee209580d3ad9bc1f1a'
  is: empty
  says: the recovered signer has no code, so EIP-8151 still recovers it, at 3,100 more gas
  for:
  - what
- id: sender-code
  code: '0x98a8c50e449d40501a839e951960d33fe65178c3'
  is: empty
  says: the sweep's sender is a plain account that sets its own gas limit
  for:
  - action
  - justification
- id: unpaused
  call: '0x245578a375b1eac852538ed289a709098354bd18'
  fn: paused()(bool)
  is: 'false'
  says: the factory is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-245578a3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: WalletFactory (unverified): sweeps need an operator-role ECDSA signature, recovered with all remaining
    gas; real sweep 0x2ed61067 runs out of gas under EIP-8151 at its sender''s limit in the study''s replay; LOW
    PQ-18, candidate until a more-gas replay is recorded. The operator-key notice is a separate row, added. Refuter
    agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode passes all gas to the ecrecover precompile (rec-gas); sweep 0x2ed61067 succeeded from a plain sender; the study's replay runs out under EIP-8151 at its limit; signer has no code"
  claims: "1d0abde0acce1cd61ceda092178af642d322b730fe4204d7fbcf037fcb837c90"
related: []
---

## What happens

This wallet factory sweeps ETH from a deposit wallet to its bankroll when a key holding its operator role signs; it recovers that key with ECDSA and gives the recovery all remaining gas. A real sweep with little spare gas runs out under EIP-8151.

## Evidence

- [This sweep](https://etherscan.io/tx/0x2ed61067516436bde0bcc5537b2466b4fbbf4766d47514cb380f3f890b163c04) succeeds today and runs out of gas under EIP-8151 with the limit its sender set.
- The [factory's code](https://etherscan.io/address/0x245578a375b1eac852538ed289a709098354bd18#code) calls the recovery precompile with all remaining gas; no amount is fixed.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode (decompiled names as leads). Selector 0x766ef503 (wallet, amount, deadline, signature) checks the wallet was created by this factory and the deadline, hashes an EIP-712 message under the domain WalletFactory, recovers it with an OpenZeppelin-style ECDSA routine (STATICCALL to 0x01 with GAS), and asks the role store 0x693aef0b...e281 hasRole(recovered, keccak256(abi.encode("WALLET_FACTORY_OPERATOR"))). It then calls the wallet's transferNative (0x9a242657), takes a fee and transfers the rest to bankroll 0x6fb5...3a9a. The recovered signer 0x9456...1f1a holds that role and has no code, so EIP-8151 still recovers it at 3,100 more gas (cold). Sweep 0x2ed61067 (block 26,409,447) from 0x98a8...78c3, a plain account without the role (a relayer), set a 107,039 limit and used 98,647 after refunds; an eth_call bisection at block 26,409,446 from the same sender found 106,323 the least that passes, 716 spare, less than 3,100. The study's replay: ok today, out of gas under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery STATICCALL takes GAS (bytecode 60019060a0016020604051602081039080840390855afa), so this is the sender's limit, not code.
- Ruled out: Other signed steps in the failing transaction: the deposit wallet 0xfc05...00c4 has no recovery in its code; this factory's recovery is the only one the dossier's traces record (one recovered address per call).
- Ruled out: Replay 0x5c3337cf (selector 0x0dc4c794, block 26,422,436) passes under EIP-8151: not every transaction is tight; how many of the 141 calls in 90 days are tight was not measured.
- Ruled out: The replay with real code at the signer reverts: that is the operator key's separate migration notice (the role store can grant the role to another key), not this card.
- Ruled out: Paused: paused() is false at block 26,438,999.

### Questions

- No eip8151_more_gas replay of 0x2ed61067 is in the dossier: that a higher limit fixes it rests on the code forwarding all gas to the recovery (bytecode, unverified) and on an eth_call bisection, not on a replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
