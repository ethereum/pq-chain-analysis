---
id: kineexchangetreasury-545a25cb-sender-gas-limits
format: 2
title: Transactions to this contract can run out of gas once EIP-8151 activates
status: confirmed
severity: LOW
justification: A real transaction used 105,443 of its 110,996 gas; under the change it runs out at the same limit.
  The sender sets it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  name: KineExchangeTreasury
  code: verified
  code_url: https://etherscan.io/address/0x545a25cbbcb63a5b6b65af7896172629ca763645#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6e17ae4b683ed2ee7cb7414a92bd8316f330191'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Re-estimate claim gas limits before EIP-8151 activates, or the claim runs out of gas at its old limit.
evidence_level: executed
checks:
- id: run-today
  replay: '0xc71ca2d5dbbde0aad2ee9707fa55b162c53909979da611e2f308c1032dc453fa'
  run: today
  ok: true
  says: the real transaction succeeds today
  for:
  - action
  - evidence-1
  - justification
  - what
- id: run-change
  replay: '0xc71ca2d5dbbde0aad2ee9707fa55b162c53909979da611e2f308c1032dc453fa'
  run: eip8151
  ok: false
  says: the same transaction runs out of gas with the change
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code-here
  code: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  is: contract
  bytes: 6313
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
- who: r-545a25cb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-2: the 105,443 is after a 4,800 refund; the claim needs 110,243 of its 110,996, so 753 are
    left and the 3,100 increase overruns it — say the refund, or the 5,553 gap reads as too wide for the failure.;
    action: it starts with the noun ''Senders''; AGENTS.md wants a verb — ''Re-estimate claim gas limits before
    EIP-8151 activates.''; evidence_level: the card rests on a replayed real transaction, so the level is executed,
    not bytecode, which also leaves the card a candidate. (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: KineExchangeTreasury''s claim 0xc71ca2d5 calls claim, which recovers the truthHolder 0x40db09fe with
    ecrecover at line 89 and compares it at line 74; the transaction used 105,443 of its 110,996 gas after a 4,800
    refund, so it needs 110,243 and only 753 are left, while the change adds about 3,100 for the cold recovery.
    PQ-18, LOW: the sender can send more gas, so nothing is locked with an update path. Corrections from the refuter:
    the gas sentence now states the refund and the 753 left, the action starts with a verb, and the evidence level
    is executed because a real transaction was replayed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The real claim 0xc71ca2d5 calls claim, which recovers the truthHolder with ecrecover and compares it; the transaction used 105,443 of its 110,996 gas after a 4,800 refund (needs 110,243, leaving 753), and the replay record shows the same call running out of gas under EIP-8151 while it reproduces the receipt today. The sender can raise the gas limit, so PQ-18 LOW."
  claims: "40208f1ff89c38a0b5839ae3db4df38f1633f38f41a8673e3fd8ed674dfca837"
related: []
---

## What happens

KineExchangeTreasury checks a signature on the transaction a real user sent. That transaction used 105,443 of its 110,996 gas after a 4,800 refund: it needs 110,243, leaving 753, and the change adds about 3,100. The sender fixes it by sending more gas.

## Evidence

- A [real transaction](https://etherscan.io/tx/0xc71ca2d5dbbde0aad2ee9707fa55b162c53909979da611e2f308c1032dc453fa) used 105,443 of its 110,996 gas and succeeds today.
- The same transaction, replayed with the change, [runs out of gas](https://etherscan.io/address/0x545a25cbbcb63a5b6b65af7896172629ca763645#code) at that limit.

## Reviewer notes

### Mechanism

The study replayed the real transaction 0xc71ca2d5dbbde0aad2ee9707fa55b162c53909979da611e2f308c1032dc453fa: with today's prices it succeeds and uses 105,443 gas of its 110,996 limit; with EIP-8151 active the same transaction at the same limit runs out of gas. The contract's code is unchanged; the extra gas per recovery is what the limit lacks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the scan records no constant gas for the recovery; the limit that fails is the sender's.
- Ruled out: A signature the contract checks again later: the transaction is a single call that spends its signatures.
- Ruled out: A fund loss: the transaction only fails; the sender can resend it with a higher limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
