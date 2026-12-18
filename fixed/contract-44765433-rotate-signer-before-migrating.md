---
id: contract-44765433-rotate-signer-before-migrating
format: 2
title: Signed requests fail if a listed signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: This signer check fails only once a listed signer moves to real code, and the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  code: bytecode
  code_url: https://etherscan.io/address/0x447654338fba13ce25988cc576b2903ac7cdcec3#code
  copies: 2
  family: 0b29091f20cc4f24a9c1992e52d16dd8
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 233103
impact: liveness
action: Replace a signer key in the stored list before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  has: 5b6001600160a01b03611285828461109c565b511683146112955760010161125d56
  says: the recovered address is compared with each element of a stored address list
  for:
  - evidence-1
  - justification
  - what
- id: listlen
  storage: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  slot: '0xa'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the signer list in slot 10 holds two addresses
  for:
  - evidence-1
  - what
- id: signer1
  storage: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  slot: '0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a9'
  is: '0x00000000000000000000000045f81d55b59ff3b2213f387e0677906aa5c16c87'
  says: the second listed signer is 0x45f81d55..., the address recovered in real transactions
  for:
  - what
- id: flag
  storage: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signature check flag in slot 11 is on
  for:
  - what
- id: flagread
  bytecode: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  has: 60ff600b5416
  says: the code reads the flag in slot 11
  for:
  - what
- id: setter
  bytecode: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  has: 600a548a600a55
  says: a function rewrites the signer list in slot 10
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  bytecode: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  has: 88526109e16110fe565b
  says: that function first runs the owner check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercheck
  bytecode: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  has: 5f546001600160a01b031633036111115756
  says: the owner check compares slot 0 with the caller
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x447654338fba13ce25988cc576b2903ac7cdcec3'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the owner is 0x9287b8e8...
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - what
- id: signercode
  code: '0x45f81d55b59ff3b2213f387e0677906aa5c16c87'
  is: empty
  says: the signer has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44765433, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks unless a listed signer moves to real code'' is false; the replay
    of tx 0x466d47fa... succeeds today and reverts under EIP-8151 alone, so the card must not claim that and a separate
    gas-limit (PQ-18) finding for this address is missing (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code whose signed request (0xa4de4f30, enabled by a flag that is on at the block) passes
    only if ECDSA recovers one of two stored signers; the owner, a 3-of-5 Safe, replaces them with 0x3d5ebf4d. Kept
    as an INFORMATIONAL PQ-17 migration notice on bytecode evidence, a candidate. Correction by the reader on the
    refuter''s objection: the justification said nothing breaks unless a signer migrates, but replay 0x466d47fa
    fails under EIP-8151 alone; that transaction is sent to 0x8c8ee39660c6d96217a2118557ab294ffe23fde4 (a separate
    contract, not a proxy, read at the block) on a tight sender gas limit, so it is that contract''s sender-gas-limits
    issue, already named in ruled_out. The justification now speaks of this signer check only; 0x8c8ee396 gets a
    row of its own.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: all 12 node checks ok: ecrecover with all gas, compare loop over slot-10 list of 2, flag on, owner-only setter, owner 3-of-5 Safe, signer codeless \u2014 fits PQ-17"
  claims: "377025e58af1298a091d51f63b38e65204f5a1c157e0fe0c336c56eb58769968"
related: []
---

## What happens

This contract accepts a signed request only if ECDSA recovers one of two addresses its owner stored; the check is on. If that signer's account takes real code, requests revert until the owner, a 3-of-5 Safe, replaces the key. An EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x447654338fba13ce25988cc576b2903ac7cdcec3#code) recovers the signer with ECDSA, compares it with a stored list of two addresses, and lets only the owner rewrite that list.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xa4de4f30 loads the stored config (slots 4-11); when the flag in slot 11 is set (it is 1), it marks a nonce bit in the mapping at slot 3, hashes the arguments with chainid and address(this) under the eth_sign prefix, and recovers the signer with a STATICCALL to precompile 1 that forwards all gas (bytes 60015afa). It then loops over the address array in slot 10 and reverts with a custom error when no element equals the recovered address (bytes at 0x1273). Slot 10 holds two addresses at the block: 0x28d50aee... and 0x45f81d55..., the one recovered in every real transaction of the study's window. Selector 0x3d5ebf4d rewrites slots 4-11, including the slot 10 array and the flag; it first jumps to the owner check at 0x10fe, which compares slot 0 with CALLER. owner() is 0x9287b8e8..., a Safe whose threshold is 3. There is no ERC-1271 call: the only external calls are the precompile and token transfers in the rescue functions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the signature path makes no call other than the ecrecover STATICCALL; the selector 0x1626ba7e does not appear.
- Ruled out: fixed gas: the recovery forwards all gas (GAS STATICCALL), so no gas amount is fixed here.
- Ruled out: replay 0x466d47fa... fails under EIP-8151 alone with a tight sender gas limit; it calls 0x8c8ee396..., whose sender sets the limit, so any sender-gas-limits card belongs there, not in this notice.
- Ruled out: replay 0x47392e33... reverts with code at the signer, but its input carries 130 bytes of signatures and I could not trace whether another step checks the same signer, so it is not cited.
- Ruled out: key state: the signer 0x45f81d55... has no code and nonce 0 at the block; the owner Safe has code and a threshold of 3, so the setter is callable.
- Ruled out: the owner can also switch the check off through the same setter (the slot 11 flag).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
