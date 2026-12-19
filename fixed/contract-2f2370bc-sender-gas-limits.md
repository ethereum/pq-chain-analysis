---
id: contract-2f2370bc-sender-gas-limits
format: 2
title: Root submissions with tight gas limits fail once signature checks cost more
status: candidate
severity: LOW
justification: A real submission runs out of gas under EIP-8151; its sender can raise the gas limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  code: decompiled
  code_url: code/0xe142d76965e23ca5f989c91e04ee9984e10e3a97f81564b451df4c621bbac4dc.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 406
impact: liveness
action: Re-estimate the gas limit of every root submission under EIP-8151 before it activates, and leave a margin.
evidence_level: executed
checks:
- id: allgas
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 1 with GAS, all remaining gas, not a fixed amount
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sel-state
  selector: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  fn: getStateRoot(uint256)
  says: the code has getStateRoot(uint256)
  for:
  - what
- id: sel-receipts
  selector: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  fn: getReceiptsRoot(uint256)
  says: the code has getReceiptsRoot(uint256)
  for:
  - what
- id: str-receipts
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 726563656970747320726f6f74206e6f742073746f726564
  says: the code holds the text 'receipts root not stored'
  for:
  - what
- id: tx1
  tx: '0xf7833708c2d6727cfd2821b6120c04e2fc48a74c161d2aebef27bb363d614771'
  to: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  ok: true
  says: a real submission to this contract succeeded
  for:
  - evidence-1
  - what
- id: tx2
  tx: '0x395789a0d10f67f179dd6d58fd4cd5fa26f477c602172062d2d5d5fbd26f542e'
  to: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  ok: true
  says: another real submission to this contract succeeded
  for:
  - evidence-2
- id: today1
  replay: '0xf7833708c2d6727cfd2821b6120c04e2fc48a74c161d2aebef27bb363d614771'
  run: today
  ok: true
  says: the replay reproduces the submission today
  for:
  - evidence-1
  - justification
  - what
- id: fail1
  replay: '0xf7833708c2d6727cfd2821b6120c04e2fc48a74c161d2aebef27bb363d614771'
  run: eip8151
  ok: false
  says: under EIP-8151 the same submission fails (out of gas)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: today2
  replay: '0x395789a0d10f67f179dd6d58fd4cd5fa26f477c602172062d2d5d5fbd26f542e'
  run: today
  ok: true
  says: the replay reproduces the second submission today
  for:
  - evidence-2
  - what
- id: fail2
  replay: '0x395789a0d10f67f179dd6d58fd4cd5fa26f477c602172062d2d5d5fbd26f542e'
  run: eip8151
  ok: false
  says: under EIP-8151 the second submission fails (out of gas)
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f2370bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified header store: under EIP-8151 two real root submissions (0xf7833708, 0x395789a0) run out
    of gas at the sender''s limit, about 3,600 short each; the code forwards all gas to ecrecover, so the relayer
    raising its gas limit fixes it. LOW PQ-18, candidate (no more-gas replay). Submissions continue (tip 973671).
    Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both txs carry 12 signatures with ~3,600 gas margin (310,230/306,629; 309,230/305,637); the only ecrecover STATICCALL passes GAS, so a higher sender limit fixes it"
  claims: "22ff599049a5d2e61105a642b2267fe6ec1ac75d8aed78020222608d99e24195"
related: []
---

## What happens

This contract stores state and receipts roots by block number, accepted with ECDSA signatures. Under EIP-8151 each recovery costs more, and real submissions run out of gas at their sender's limit. The contract fixes no gas amount itself.

## Evidence

- [A real submission](https://etherscan.io/tx/0xf7833708c2d6727cfd2821b6120c04e2fc48a74c161d2aebef27bb363d614771) succeeds today and runs out of gas under EIP-8151 with the same gas limit.
- [Another submission](https://etherscan.io/tx/0x395789a0d10f67f179dd6d58fd4cd5fa26f477c602172062d2d5d5fbd26f542e) fails the same way under EIP-8151.
- [The contract's code](https://etherscan.io/address/0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e#code) calls the recovery precompile with all remaining gas.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler's output. Selector 0x2a940fa0 parses RLP data and recovers signatures; the only STATICCALL in the code (offset 0x189c) targets precompile 1 with GAS, i.e. all remaining gas, and reverts with the return data if the call fails. The stored roots are read through getStateRoot (0xc3801938) and getReceiptsRoot (0x1f17825f), which revert when no root is stored (the code holds 'receipts root not stored'). Both replayed submissions come from EOA 0x4895710f64a3ba477ad4224b889e90d9f92ffc0e straight to this address, with no other call in them. Their gas limits sit about 3,600 above what they used today (310,230 limit vs 306,629 used; 309,230 vs 305,637), so the extra cost of a dozen recoveries exceeds the margin and the transaction runs out of gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the single STATICCALL passes GAS (all remaining gas), so this is not a fixed-gas finding.
- Ruled out: a bundled step that checks the same signer: both replayed transactions call this address directly from an EOA and emit only this contract's own event.
- Ruled out: an upgrade path: the code has no DELEGATECALL, and the tool reads it as not upgradeable.
- Ruled out: a separate notice beside this one: the replay with code at a signer reverts, so the recovered addresses are compared with keys the contract trusts; whether that key set can be replaced is a question for a separate migration notice, not this card.

### Questions

- No replay with more gas is in the record: that a higher gas limit fixes the failing submissions rests on the code passing all remaining gas to each recovery.
- Which team runs this contract and its submitting account 0x4895710f64a3ba477ad4224b889e90d9f92ffc0e is not established from unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
