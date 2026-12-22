---
id: wormcatcore-00000000-rotate-signer-before-migrating
format: 2
title: Message verifier's guardian keys must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a guardian moves its account to real code; the owner can install a new guardian set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000addb6c780beff0899ef8a3619f0d97c0'
  name: WormCatCore
  code: verified
  code_url: https://etherscan.io/address/0x00000000addb6c780beff0899ef8a3619f0d97c0#code
  copies: 2
  family: d2e16cfbb3e4b659c8bfc4729bb4789f
  upgradeable: 'no'
  admin: '0x1af1e1267e16e36faaacf356b16163ea3dbf20a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Install a new guardian set with updateGuardianSet before any guardian moves its account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x00000000addb6c780beff0899ef8a3619f0d97c0'
  has: 6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: verify-sel
  selector: '0x00000000addb6c780beff0899ef8a3619f0d97c0'
  fn: parseAndVerifyVAA(bytes)
  says: the code has a function that parses and verifies signed messages
  for:
  - what
- id: update-sel
  selector: '0x00000000addb6c780beff0899ef8a3619f0d97c0'
  fn: updateGuardianSet(address[])
  says: the code has a function that installs a new guardian set
  for:
  - action
  - evidence-1
  - justification
- id: no1271
  selector: '0x00000000addb6c780beff0899ef8a3619f0d97c0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: set
  call: '0x00000000addb6c780beff0899ef8a3619f0d97c0'
  fn: guardianSet(uint32)(address[],uint32)
  args:
  - 0
  is:
  - - '0x8db547a839181a80a273678f7a5e0778adefdb50'
    - '0xe9dd5fc36e611eeb089aa7984d09183b64133121'
    - '0xaa0dd7155cf107d6cb90fe7b27b9e39e81331700'
    - '0x58e39035071c1abc5da13ebc3f168e32f8c12bf4'
    - '0x30399b02734f99d57b4f52e43c0891b48d8a2e03'
  - 0
  says: the current guardian set holds five keys
  for:
  - what
- id: owner
  call: '0x00000000addb6c780beff0899ef8a3619f0d97c0'
  fn: owner()(address)
  is: '0x1af1e1267E16E36fAAAcF356b16163Ea3dBF20A8'
  says: the owner, who may call updateGuardianSet
  for:
  - action
  - evidence-1
  - justification
- id: owner-eoa
  nonce: '0x1af1e1267e16e36faaacf356b16163ea3dbf20a8'
  min: 23
  says: 'the owner key is live: it has sent transactions'
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f0d97c0-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified code (WormcatCore; the card first said unverified, and the card check found it verified
    on Sourcify or Blockscout), read from bytecode and a decompile. parseAndVerifyVAA (0x600b9aa6) hashes the message
    (vaaDigest) and recovers each signature through the ecrecover precompile, forwarding all remaining gas (GAS
    STATICCALL), and compares signers with the guardian set at the current index; quorum(n) is 2n/3+1. updateGuardianSet
    (owner-only, Ownable2Step) stores a new set, bumps the index and gives the old set one day (86,400 s) before
    expiry. At block 26,438,999 the index is 0 with five guardians, all accounts with no code and nonce 0; the owner
    is an account with no code and nonce 23. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as
    the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's checks pass at the block (ecrecover with all gas, a five-key guardian set, owner-only updateGuardianSet, owner live with nonce 23), and so do the header facts; INFORMATIONAL PQ-17 with liveness impact fits a guardian key rotation, and it stays a candidate while its question on the quorum logic is open."
  claims: "83cb13afc8cd7601bc267666b884fea5777a6159f2ab276cfaef7e0f88974eb7"
related: []
---

## What happens

This contract verifies signed messages against a stored set of five guardian keys, recovered with ECDSA. A guardian whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x00000000addb6c780beff0899ef8a3619f0d97c0#code) calls the ECDSA precompile with all gas and has updateGuardianSet, callable by its owner.

## Reviewer notes

### Mechanism

Verified source; the checks read its bytecode. parseAndVerifyVAA (0x600b9aa6) hashes the message (vaaDigest) and recovers each signature through the ecrecover precompile, forwarding all remaining gas (GAS STATICCALL), and compares signers with the guardian set at the current index; quorum(n) is 2n/3+1. updateGuardianSet (owner-only, Ownable2Step) stores a new set, bumps the index and gives the old set one day (86,400 s) before expiry. At block 26,438,999 the index is 0 with five guardians, all accounts with no code and nonce 0; the owner is an account with no code and nonce 23.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards GAS.
- Ruled out: proxy: the tool reads no proxy and the code has no delegatecall.

### Questions

- The guardian comparison and quorum check inside parseAndVerifyVAA are read from decompiled code only; a reviewer should confirm them against the bytecode or a replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
