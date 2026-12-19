---
id: contract-d39f1811-signed-shortcut-lost
format: 2
title: Bot contract's signatures stop if its key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd39f18119b3c2d3431feca1f7531cf6e70d246f5'
  code: bytecode
  code_url: https://etherscan.io/address/0xd39f18119b3c2d3431feca1f7531cf6e70d246f5#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through direct calls from the key instead of signatures before moving the key's account to real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0xd39f18119b3c2d3431feca1f7531cf6e70d246f5'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xd39f18119b3c2d3431feca1f7531cf6e70d246f5'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2186511415
  says: the code calls the ecrecover precompile with all gas and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21
  for:
  - evidence-1
  - justification
  - what
- id: owner-direct
  bytecode: '0xd39f18119b3c2d3431feca1f7531cf6e70d246f5'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: the same constant key gates the contract's direct calls, so it is the operator's
  for:
  - whose
- id: signer-code
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the signer key holds an EIP-7702 delegation, not real code
  for:
  - what
- id: key-deleg
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the key holds an EIP-7702 delegation
  for:
  - notes
- id: direct-delegatecall
  bytecode: '0xd39f18119b3c2d3431feca1f7531cf6e70d246f5'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b60171936018060188537838482868660401c6001600160a01b03165af4
  says: CALLER == the key gates a DELEGATECALL to an address taken from the calldata
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-destroy
  bytecode: '0xd39f18119b3c2d3431feca1f7531cf6e70d246f5'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b33ff
  says: CALLER == the key gates SELFDESTRUCT to the caller
  for:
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
- who: r-d39f1811, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19, not PQ-17. ''Choosing between patterns'' rule 3, ''if the holder can still do
    the same act by a direct call ...: PQ-19'', applies: CALLER == 0xad71...9b21 gates a DELEGATECALL of arbitrary
    code, so the key keeps every act directly and loses only the ERC-1271 shortcut; justification and action: say
    the key keeps full control by direct call, and to act by direct calls instead of signatures before migrating
    the key (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot contract: isValidSignature recovers with all gas and accepts only a key constant
    in the code (0xad7149152a65e6ec97add7b1b1f917dcafcf9b21, an EIP-7702 delegation today); no SSTORE, no proxy,
    so nothing replaces it. The same key calls the contract directly (DELEGATECALL and SELFDESTRUCT gated on CALLER),
    so a migrated key loses only the signed path: moved from signer-upgrade-only MEDIUM to signed-shortcut-lost,
    INFORMATIONAL PQ-19. The refuter''s objection (the author had PQ-17, no action) is corrected. Stays a candidate
    (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show isValidSignature with ecrecover against constant 0xad71\u20269b21 and the same key gating a direct DELEGATECALL; no SSTORE in the code; the key is 7702-delegated"
  claims: "a5373736a4100f0adac9d3492612a92629af97d1091cd42997b9ed4a8998e4b2"
related: []
---

## What happens

This unverified bot contract answers ERC-1271 checks by recovering the signer and comparing it with one address in its code. If that key's account takes real code, its signatures stop counting; a 7702 delegation keeps working, and the key can still call the contract directly.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd39f18119b3c2d3431feca1f7531cf6e70d246f5#code) recovers the signer and compares it with a constant address; the same address alone may call the contract directly.

## Reviewer notes

### Mechanism

isValidSignature (selector 0x1626ba7e, at 0x385) takes a 65- or 64-byte signature, calls the ecrecover precompile with all remaining gas (STATICCALL at 0x3ef and 0x481), and returns the magic value 0x1626ba7e only if the recovered address equals the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (PUSH20 at 0x3f1 and 0x483). The code has no SSTORE, so the signer cannot be stored or replaced; it is not a proxy. The same key gates the direct-call paths (CALLER == constant at 0xe5 for SELFDESTRUCT and at 0x1d0 for a DELEGATECALL to an address taken from calldata), which keep working for that key whatever its account holds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or replaceable signer: the EIP-1967 and related slots are empty and the signer is a PUSH20 constant compared directly with the recovered address.
- Ruled out: a fixed gas amount: both precompile calls pass GAS, so the new price does not break them.
- Ruled out: funds at stake: the address holds no ETH and no priced tokens at the block, and the dossier shows no calls in the 90 days before it.

### Questions

- Which contracts or off-chain services ask this address for ERC-1271 signatures (needs logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
