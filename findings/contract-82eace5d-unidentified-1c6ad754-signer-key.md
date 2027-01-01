---
id: contract-82eace5d-unidentified-1c6ad754-signer-key
format: 2
title: Smart-account co-signer trusts one fixed ECDSA key; its owner role is renounced
status: confirmed
severity: MEDIUM
justification: 'Owner renounced: key fixed; the fix is a new co-signer and module that account owners move to.'
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  code: decompiled
  code_url: code/0xeb6efd688307072cfe530e587c1361395929ac91e0befe7e235cb7e0220191ca.sol
  copies: 2
  family: '0xeb6efd688307072cfe530e587c1361395929ac91e0befe7e235cb7e0220191ca'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 100
impact: funds-loss
action: Deploy a post-quantum co-signer and module, and ask account owners to enable it and remove the current module.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  has: 60015afa
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ivs
  selector: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: isValidSignature(bytes32,bytes)
  says: ERC-1271 entry point
  for:
  - evidence-1
  - what
- id: signer
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: getVerifyingSigner()(address)
  is: '0x5e028b8ce6397e8a81f94d80931ee02a8a854cdd'
  says: the stored verifying signer
  for:
  - justification
  - what
- id: signereoa
  code: '0x5e028b8ce6397e8a81f94d80931ee02a8a854cdd'
  is: empty
  says: the signer is a plain key
  for:
  - notes
- id: owner0
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mode0
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: getMode()(uint8)
  is: '0'
  says: mode 0, the ECDSA check, is active
  for:
  - justification
- id: modulecst
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 82eace5d23ef8fc5e825a05e8eacd908289ee4dc
  says: the ownership module holds this co-signer in its code
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (paymaster bytecode, EntryPoint deposit reads, deployer siblings)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
- study: top-callers-classification
  who: Review18 (LiquidityBank bytecode strings and selectors, proxy and paymaster reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
- study: top-callers-classification
  who: Review15 (co-signer bytecode, module immutable, traced user operation)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: Review22 (module bytecode, NAME/VERSION, trace, account enumeration and balances; moved from biconomy-ecdsa-validator)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-82eace5d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Quantum exposure (PQ-4): a co-signer that module 0xba418fa6 staticcalls does plain ecrecover against
    one fixed EOA key in mode 0; owner() is zero, so setMode, setVerifyingSigner and transferOwnership revert for
    everyone and nothing can change it: the fix is a new co-signer and module that account owners move to, MEDIUM.
    Kept MEDIUM. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: with a test key stored as signer its signature passes and another key's fails; both setters are owner-only and the owner is the zero address, so the key is fixed."
  claims: "b86447e440e6268850de9317f97768b26cf7453865dea5d4e8ccb0c475889d08"
related: []
---

## What happens

This contract co-signs smart-account operations for module 0xba418fa6: it recovers an ECDSA signer and accepts only the stored verifying signer. Its owner is renounced, so the key cannot be replaced. A quantum attacker who recovers this key and an account owner's key controls that account.

## Evidence

- [Code](https://etherscan.io/address/0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc#code) has isValidSignature and calls the ecrecover precompile; owner() is zero.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) branches on a stored mode (0..2): mode 1 returns true, mode 2 false, mode 0 recovers the signature with ecrecover (STATICCALL to 0x01) and compares it with the stored verifying signer (slot 1, 0x5e028b8c…4cdd, an EOA). Mode is 0 at the block. The setters for signer (0x05b1737e) and mode (setMode 0x21175b4a) are owner-only; owner() is zero after renounceOwnership and transferOwnership always reverts, so both are fixed. Module 0xba418fa6 holds this address in its code and calls it in validateUserOp next to the account owner's ECDSA check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An owner or admin who could rotate the key or set mode 2: owner() is zero and the code has no other setter.
- Ruled out: Funds held here: none; what is at stake is each account using module 0xba418fa6 (its own card).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
