---
id: contract-3162894b-signed-shortcut-lost
format: 2
title: Contract's signatures stop if its key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4'
  code: bytecode
  code_url: https://etherscan.io/address/0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through direct calls from the key instead of signatures before moving the key's account to real code.
evidence_level: bytecode
checks:
- id: selector1271
  selector: '0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4'
  fn: isValidSignature(bytes32,bytes)
  says: the code has an isValidSignature(bytes32,bytes) function, the ERC-1271 entry point
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2181511461011b
  says: isValidSignature calls the ecrecover precompile with all remaining gas and compares the result with the
    constant key 0xad71…9b21
  for:
  - evidence-1
  - justification
  - what
- id: signer
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the fixed key's account holds an EIP-7702 delegation, not real code, at the block
  for:
  - what
- id: direct-key-call
  bytecode: '0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146102fb
  says: a code path compares CALLER with the constant key 0xad71...9b21 before its delegatecall
  for:
  - action
  - justification
  - what
- id: direct-selector
  bytecode: '0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4'
  has: 63c89e43611461026a
  says: the dispatcher compares the selector with 0xc89e4361 and jumps to the CALLER-gated delegatecall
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-3162894b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the key calls 0xc89e4361 directly (CALLER == key, then a delegatecall to any target),
    so the same act stays open by a direct call: PQ-19, not PQ-17; action: should tell the key holder to act through
    the direct call 0xc89e4361 rather than signatures, not to redeploy (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract: isValidSignature recovers with all gas and accepts only a key constant in the
    code (0xad7149152a65e6ec97add7b1b1f917dcafcf9b21, an EIP-7702 delegation today); no storage, no proxy. The same
    key runs it directly (0xc89e4361: CALLER == key, then DELEGATECALL), so a migrated key loses only the signed
    path: moved from signer-upgrade-only MEDIUM to signed-shortcut-lost, INFORMATIONAL PQ-19. The refuter''s objection
    (the author had PQ-17 and a redeploy action) is corrected. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: isValidSignature ecrecovers vs constant key 0xad71\u20269b21, key holds only a 7702 delegation, and a CALLER==key path (0xc89e4361) stays open."
  claims: "aeb9e770831a963c2f7c29d9037cd9440bafaa39c4f0379f5fc3edd39504586f"
related: []
---

## What happens

This contract answers signature checks (ERC-1271) for itself by recovering the signer with ECDSA and comparing it with one key written in its code. If that key's account takes real code, no signature validates, and the key can still call the contract directly; its EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4#code) of isValidSignature recovers the signer and compares it with a constant address.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. The dispatcher sends selector 0x1626ba7e to offset 0x88. For 64- or 65-byte signatures it rebuilds v, r, s, rejects high s, calls the ecrecover precompile (address 1) with all remaining gas (GAS before STATICCALL at 0xfb), compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (PUSH20 at 0xfd) and returns the magic value 0x1626ba7e only on a match. The key is a PUSH20 in the runtime code, not a storage slot; the address is not a proxy (the tool found no proxy slots) and no setter for it exists, so only a new deployment changes it. At the block the key's account holds an EIP-7702 delegation, which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade: the tool found the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, and the key is a constant in the runtime code, not in storage.
- Ruled out: a fixed gas amount: the recovery STATICCALL is given all remaining gas (GAS opcode just before it), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the key already has real code: at the block it holds an EIP-7702 delegation (0xef0100 prefix), which still recovers.

### Questions

- Who relies on this contract's ERC-1271 signatures (which protocols accept orders or permits signed for it) is not established; it held nothing at the block and had no calls in the 90 days before it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
