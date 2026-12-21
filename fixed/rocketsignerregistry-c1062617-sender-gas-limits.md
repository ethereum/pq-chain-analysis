---
id: rocketsignerregistry-c1062617-sender-gas-limits
format: 2
title: Transactions to this contract can run out of gas once EIP-8151 activates
status: candidate
severity: LOW
justification: A real transaction used 85,570 of its 86,492 gas; under the change it runs out at the same limit.
  The sender sets it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1062617d10ae99e09d941b60746182a87eab38f'
  name: RocketSignerRegistry
  code: verified
  code_url: https://etherscan.io/address/0xc1062617d10ae99e09d941b60746182a87eab38f#code
  copies: 1
  upgradeable: 'no'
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
  replay: '0xc32848a16bede5542f18726be73bd65895b3396cf8b00b406a896bfac85bf114'
  run: today
  ok: true
  says: the real transaction succeeds today
  for:
  - action
  - evidence-1
  - justification
  - what
- id: run-change
  replay: '0xc32848a16bede5542f18726be73bd65895b3396cf8b00b406a896bfac85bf114'
  run: eip8151
  ok: false
  says: the same transaction runs out of gas with the change
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code-here
  code: '0xc1062617d10ae99e09d941b60746182a87eab38f'
  is: contract
  bytes: 2483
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
- who: r-gas-0xc10626, the row's refuter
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
  claims: "be333fabcd740b2257cc3b104526885d9c840691068b5458bae5de8aaef77f32"
related: []
---

## What happens

RocketSignerRegistry checks a signature on the transaction a real user sent. That transaction used 85,570 of its 86,492 gas; with the change it runs out of gas at the same limit. The sender fixes it by sending more gas.

## Evidence

- A [real transaction](https://etherscan.io/tx/0xc32848a16bede5542f18726be73bd65895b3396cf8b00b406a896bfac85bf114) used 85,570 of its 86,492 gas and succeeds today.
- The same transaction, replayed with the change, [runs out of gas](https://etherscan.io/address/0xc1062617d10ae99e09d941b60746182a87eab38f#code) at that limit.

## Reviewer notes

### Mechanism

The study replayed the real transaction 0xc32848a16bede5542f18726be73bd65895b3396cf8b00b406a896bfac85bf114: with today's prices it succeeds and uses 85,570 gas of its 86,492 limit; with EIP-8151 active the same transaction at the same limit runs out of gas. The contract's code is unchanged; the extra gas per recovery is what the limit lacks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the scan records no constant gas for the recovery; the limit that fails is the sender's.
- Ruled out: A signature the contract checks again later: the transaction is a single call that spends its signatures.
- Ruled out: A fund loss: the transaction only fails; the sender can resend it with a higher limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
