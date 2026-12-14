---
id: contract-5f1314cf-rotate-signer-before-migrating
format: 2
title: Aggregator swaps stop if the owner's signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  code: bytecode
  code_url: https://etherscan.io/address/0x5f1314cf2c13517d79a828c6aab4b173de47462d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25c3273186e9fde74ab025a7ea8d0c159c0708ee'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: signed
  call: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb386eafc000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: CALL_DATA_MUST_SIGNED_BY_OWNER
  says: a signed swap whose signature recovers to a key other than the owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  has: 43414c4c5f444154415f4d5553545f5349474e45445f42595f4f574e4552
  says: the code carries the revert reason CALL_DATA_MUST_SIGNED_BY_OWNER
  for:
  - evidence-1
  - what
- id: owner
  call: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  fn: owner()(address)
  is: '0x25c3273186e9fde74ab025a7ea8d0c159c0708ee'
  says: the owner, whose signature the swaps require
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x25c3273186e9fde74ab025a7ea8d0c159c0708ee'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0x25c3273186e9fde74ab025a7ea8d0c159c0708ee'
  min: 204
  says: the owner key has sent transactions and is live
  for:
  - action
  - what
- id: rotate
  call: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  fn: transferOwnership(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: transferOwnership exists and only the owner can call it
  for:
  - action
  - justification
- id: no1271
  selector: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call to ask a signer with code
  for:
  - what
- id: sweep
  call: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  fn: withdraw(address,address,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can withdraw tokens the contract holds
  for:
  - whose
- id: sweep-tx
  tx: '0x28bcb1b4f304f2fed9d0bf87bf82d48e4520772f9679c84198bc286d8f316f87'
  to: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  ok: true
  says: the owner withdrew the contract's ETH with withdrawETH
  for:
  - what
  - whose
- id: user-tx
  tx: '0x1c82763982a50b232fb79ba0bbada6b2693c770a9786762593d3fa09b1520f75'
  to: '0x5f1314cf2c13517d79a828c6aab4b173de47462d'
  ok: true
  says: a user's swapFromEthWithDex call, which carries the owner's signature, succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f1314cf, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the Aggregator V1 contract
    runs its six signed swaps only when ecrecover returns the owner in slot 1 (no ERC-1271 path); the owner, a live
    account, can move to a new key with transferOwnership. Holds about $1. Refuter agreed; it noted whose operator
    rests on owner-only withdraw while users can deposit.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: signed swaps require ecrecover to return the owner, a swap signed by another key reverts, and the live owner can transferOwnership. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "b924d98c78b3ba7fa6976bb4b9b9041840e2cf55b680883a989ebd1c5c7d53a1"
related: []
---

## What happens

This swap aggregator runs a DEX swap only when the call data carries the owner's ECDSA signature. If the owner's account takes real code, every signed swap reverts; an EIP-7702 delegation keeps working. The owner has swept most of its holdings, but can still sign swaps.

## Evidence

- A [signed swap](https://etherscan.io/address/0x5f1314cf2c13517d79a828c6aab4b173de47462d#code) with another key's signature reverts with CALL_DATA_MUST_SIGNED_BY_OWNER.
- A user's [signed swap](https://etherscan.io/tx/0x1c82763982a50b232fb79ba0bbada6b2693c770a9786762593d3fa09b1520f75) passed through it.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The six signed swap functions (swapTokenToToken, swapETHToToken, swapTokenToETH, swapWithDex, swapFromEthWithDex, swapToETHWithDex) hash their struct, recover the signer with OpenZeppelin-style ECDSA (precompile 0x01 called with all remaining gas), compare it with owner() (slot 1) and revert with CALL_DATA_MUST_SIGNED_BY_OWNER otherwise, before any amount check. A call with a valid signature from another key reverts with that message, also when sent by the owner itself. transferOwnership and renounceOwnership are owner-only (Ownable); the owner is an EOA with 204 transactions, so it can install a new signing key. withdraw and withdrawETH are owner-only sweeps; the owner used both in the last 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC-1271 selector is absent from the code.
- Ruled out: a direct path: the owner calling a signed swap with another key's signature also reverts with CALL_DATA_MUST_SIGNED_BY_OWNER.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS, all remaining gas.
- Ruled out: swap and swapFromEth take no signature parameter and are not the signed DEX swaps; they were not judged here.
- Ruled out: unused address: users called signed swaps on this address itself; it is no proxy or clone, and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
