---
id: contract-3f51cbfa-sender-gas-limits
format: 2
title: Task transactions with tight gas limits revert once signature checks cost more
status: candidate
severity: LOW
justification: Real task transactions sent with today's tight limits revert under EIP-8151; the code fixes no gas
  amount.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8'
  code: decompiled
  code_url: code/0x763dc7b7b6470eba54f9a2ec28361a3853f5f9bd665ea501fdc06233495ebcf9.sol
  proxy_of: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  copies: 2
  family: a4bc488ceb8df0078bfa5c20ab6a731f
  upgradeable: 'yes'
  admin: '0x3c5a430443b463241678d33d781dc69b349af7df'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Re-estimate the gas limit of task transactions under EIP-8151 before it activates, instead of keeping today's
  margins.
evidence_level: executed
checks:
- id: signer
  call: '0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8'
  fn: signer()(address)
  is: '0x323a36488f92c545c177808f0752494ce6b9ca4c'
  says: the stored signer key is 0x323a36488f92c545c177808f0752494ce6b9ca4c
  for:
  - what
- id: signer-eoa
  code: '0x323a36488f92c545c177808f0752494ce6b9ca4c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: ecr-gas
  bytecode: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  has: 60015afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-3000
  bytecode: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  has: 610bb8
  absent: true
  says: the implementation pushes no constant 3,000
  for:
  - evidence-2
- id: tx5c
  tx: '0x5c28683aef29bee48d6a43de85d2876e070d3e28a7dc798693177f26b4845b19'
  to: '0x62c7a9d458ddff45780acd60c25a5cc2d21c47dd'
  ok: true
  says: a real task transaction through the executors' multicall succeeded
  for:
  - evidence-1
  - what
- id: txae
  tx: '0xae7ded155d06c7381e448cfde275ded077384238991db3eef58f5b630b134d27'
  to: '0x62c7a9d458ddff45780acd60c25a5cc2d21c47dd'
  ok: true
  says: a second real task transaction succeeded
  for:
  - what
- id: rep-today
  replay: '0x5c28683aef29bee48d6a43de85d2876e070d3e28a7dc798693177f26b4845b19'
  run: today
  ok: true
  says: the replay under today's rules succeeds as on chain
  for:
  - evidence-1
  - what
- id: rep-8151
  replay: '0x5c28683aef29bee48d6a43de85d2876e070d3e28a7dc798693177f26b4845b19'
  run: eip8151
  ok: false
  says: the same transaction reverts under EIP-8151 with its own gas limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rep-signer-code
  replay: '0x5c28683aef29bee48d6a43de85d2876e070d3e28a7dc798693177f26b4845b19'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the task is refused, so the signature gates the task
  for:
  - what
- id: rep2-today
  replay: '0xae7ded155d06c7381e448cfde275ded077384238991db3eef58f5b630b134d27'
  run: today
  ok: true
  says: the second transaction's replay succeeds under today's rules
  for:
  - what
- id: rep2-8151
  replay: '0xae7ded155d06c7381e448cfde275ded077384238991db3eef58f5b630b134d27'
  run: eip8151
  ok: false
  says: the second transaction reverts under EIP-8151 with its own gas limit
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f51cbfa, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified task contract behind a proxy (implementation 0x64f6...): two real task transactions that
    succeed today revert when replayed under EIP-8151 with their senders'' gas limits (about 240,000), with the
    signer 0x323a... an account without code. Every call on the path forwards all gas and none fixes 3,000, so the
    sender''s limit decides: PQ-18, LOW, a candidate until an eip8151_more_gas replay shows the same transactions
    succeed with more gas. The stored signer the owner can replace belongs in a separate rotation notice (ruled_out).
    Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; the card's pattern and rating follow from its checks"
  claims: "1769a532f40dbe16020343b15b3df0baf3531164a4cf20a8cd82d46bed313066"
related: []
---

## What happens

This contract carries out a task only when it bears a valid signature of its stored signer key. Two real task transactions that succeed today revert under EIP-8151 with the gas their senders gave, although the signer's account has no real code.

## Evidence

- [This task transaction](https://etherscan.io/tx/0x5c28683aef29bee48d6a43de85d2876e070d3e28a7dc798693177f26b4845b19) succeeds today and reverts when replayed under EIP-8151 with the same gas limit.
- The [code](https://etherscan.io/address/0x64f6d0574633921fb00577ae332e2610f6ae320b#code) gives the signature check all remaining gas, so no gas amount is fixed in the contract.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation (unverified, read from bytecode and a decompiler's output) has a task function (selector 0xf88ffe53) that executors call through a whitelisted multicall (0x62c7a9d4...). It recovers the task signature with a staticcall to the ecrecover precompile that forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL) and compares the result with the stored signer (signer() returns 0x323a36488f..., an account with no code), then calls the task's target with all remaining gas. Replays of two real task transactions (0x5c28..., 0xae7d...) succeed under today's rules (229,156 and 229,144 gas used, limits 240,006 and 239,993) and revert under EIP-8151 with the same limits while the signer has no code, so the change in recovery cost is what differs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the precompile call takes GAS (bytes 60015afa in the implementation) and no constant 3,000 (610bb8) is pushed anywhere in it.
- Ruled out: a failure caused by the signer having code: the signer account is empty at the block; the replay with a signer that has real code reverts much earlier (56,343 gas), which is a separate migration notice for the stored signer key (setSigner by the owner), not this issue.
- Ruled out: copies: the dossier counts 2 addresses for this code but lists no other copy; this card covers only 0x3f51cbfa.

### Questions

- No replay with more gas is in the dossier: does 0x5c28683a... succeed under EIP-8151 with a higher gas limit, and how much more gas does it use? The EIP-8151 run reverted at 233,817 gas, below the 240,006 limit, so a reader should confirm the revert is an out-of-gas (for instance in an inner call, by the 63/64 rule) and not another cause.
- Does the task's target (0x00739d7b..., an EIP-1967 proxy) also recover a signature in these transactions, adding to the extra gas?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
