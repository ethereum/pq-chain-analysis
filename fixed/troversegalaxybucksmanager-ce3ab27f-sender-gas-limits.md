---
id: troversegalaxybucksmanager-ce3ab27f-sender-gas-limits
format: 2
title: Transactions to this contract can run out of gas once EIP-8151 activates
status: candidate
severity: LOW
justification: A real transaction used 71,082 of its 76,602 gas; under the change it runs out at the same limit.
  The sender sets it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce3ab27f003fda9aa4187288549e8978cd33b6b5'
  name: TroverseGalaxyBucksManager
  code: verified
  code_url: https://etherscan.io/address/0xce3ab27f003fda9aa4187288549e8978cd33b6b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1d29d8970d8333d22f59775d22af22200d6ba13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Re-estimate gas limits for this contract before EIP-8151 activates.
evidence_level: bytecode
checks:
- id: run-today
  replay: '0x56b32c67bcd6d78ce0c71cb81a39a17b9e17b11166e662b1a0954a45e6c0a0ba'
  run: today
  ok: true
  says: the real transaction succeeds today
  for:
  - action
  - evidence-1
  - justification
  - what
- id: run-change
  replay: '0x56b32c67bcd6d78ce0c71cb81a39a17b9e17b11166e662b1a0954a45e6c0a0ba'
  run: eip8151
  ok: false
  says: the same transaction runs out of gas with the change
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code-here
  code: '0xce3ab27f003fda9aa4187288549e8978cd33b6b5'
  is: contract
  bytes: 8796
  says: the address runs its own code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-gas-0xce3ab2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: A real transaction to this contract has almost no gas headroom: the published replay reproduces its
    receipt today and runs out of gas under EIP-8151 at the same limit, because a signature check costs more. PQ-18,
    LOW: the sender sets the gas limit and can raise it. Correction by the reader before the refuter: the action
    now starts with a verb. The refuter (run by the reader after sub-agent timeouts) agreed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published replay reproduces the real transaction's receipt today and runs out of gas under EIP-8151 at the same sender-set limit, because the signature check costs more; the sender can raise the limit, so PQ-18 LOW. The address runs its own code."
  claims: "673cf2d2d74f44075cb81fed7023848da1595d9413b0b26d565979c140b2736d"
related: []
---

## What happens

TroverseGalaxyBucksManager checks a signature on the transaction a real user sent. That transaction used 71,082 of its 76,602 gas; with the change it runs out of gas at the same limit. The sender fixes it by sending more gas.

## Evidence

- A [real transaction](https://etherscan.io/tx/0x56b32c67bcd6d78ce0c71cb81a39a17b9e17b11166e662b1a0954a45e6c0a0ba) used 71,082 of its 76,602 gas and succeeds today.
- The same transaction, replayed with the change, [runs out of gas](https://etherscan.io/address/0xce3ab27f003fda9aa4187288549e8978cd33b6b5#code) at that limit.

## Reviewer notes

### Mechanism

The study replayed the real transaction 0x56b32c67bcd6d78ce0c71cb81a39a17b9e17b11166e662b1a0954a45e6c0a0ba: with today's prices it succeeds and uses 71,082 gas of its 76,602 limit; with EIP-8151 active the same transaction at the same limit runs out of gas. The contract's code is unchanged; the extra gas per recovery is what the limit lacks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the scan records no constant gas for the recovery; the limit that fails is the sender's.
- Ruled out: A signature the contract checks again later: the transaction is a single call that spends its signatures.
- Ruled out: A fund loss: the transaction only fails; the sender can resend it with a higher limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
