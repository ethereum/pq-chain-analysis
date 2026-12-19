---
id: contract-82eace5d-fixed-signer
format: 2
title: Account co-signer stops if its fixed key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves key 0x5e028b8c to real code; nobody can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  code: bytecode
  code_url: https://etherscan.io/address/0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep key 0x5e028b8c off real code (an EIP-7702 delegation is fine), or move accounts to a new module first.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  has: 60015afa
  says: the co-signer calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ivs
  selector: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: isValidSignature(bytes32,bytes)
  says: the co-signer answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: signer
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: getVerifyingSigner()(address)
  is: '0x5e028b8ce6397e8a81f94d80931ee02a8a854cdd'
  says: the stored verifying signer is 0x5e028b8c
  for:
  - action
  - justification
  - what
- id: signereoa
  code: '0x5e028b8ce6397e8a81f94d80931ee02a8a854cdd'
  is: empty
  says: the signer key's account has no code
  for:
  - what
- id: owner0
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the co-signer's owner is renounced, so its owner-only setters cannot run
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
  - what
- id: co-const
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 82eace5d23ef8fc5e825a05e8eacd908289ee4dc165afa
  says: the module static-calls the constant co-signer 0x82eace5d
  for:
  - action
  - what
- id: mod-cosign-required
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 82eace5d23ef8fc5e825a05e8eacd908289ee4dc165afa908115610a05576000916109d8575b5015
  says: after the co-signer call a false result jumps to the failure return
  for:
  - what
- id: acct-enabled
  call: '0x3571aab86a72f65ca27b12a6997b23f23372b256'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xba418fa699622de824b258c61eb150ed7a13967b'
  is: true
  says: that account has this module enabled
  for:
  - what
  - whose
- id: acct-owner
  call: '0xba418fa699622de824b258c61eb150ed7a13967b'
  fn: getOwner(address)(address)
  args:
  - '0x3571aab86a72f65ca27b12a6997b23f23372b256'
  is: '0xd23ed73ce22fd6794ef5b16a3262127e8ad33c26'
  says: account 0x3571aab8 has an EOA owner stored here
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82eace5d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account co-signer stops if its fixed key''s account moves to real code. This co-signer approves
    smart-account operations for module 0xba418fa6 only when its stored ECDSA key, 0x5e028b8c…, signs; its owner
    is renounced, so the key is fixed. If that key''s account takes real code, the co-signer refuses every operation,
    and the module rejects them for each account using it. Keep key 0x5e028b8c off real code (an EIP-7702 delegation
    is fine), or move accounts to a new module first. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated
    entry. Refuter agreed.'
related: []
---

## What happens

This co-signer approves smart-account operations for module 0xba418fa6 only when its stored ECDSA key, 0x5e028b8c…, signs; its owner is renounced, so the key is fixed. If that key's account takes real code, the co-signer refuses every operation, and the module rejects them for each account using it.

## Evidence

- [The co-signer](https://etherscan.io/address/0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc#code) calls ecrecover in isValidSignature; its owner is zero.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) branches on a stored mode; in mode 0 (active) it recovers the signature with ecrecover and compares it with the stored verifying signer 0x5e028b8c (an account without code). The signer and mode setters are owner-only and owner() is zero. Module 0xba418fa6 holds this address as a constant, static-calls it in validation and fails when it answers false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the key: the co-signer recovers it with ecrecover and compares it with the stored address.
- Ruled out: breaks by itself (gas): the recovery forwards all gas; no fixed amount.
- Ruled out: a live owner who could replace the key or switch mode: owner() is zero.

### Questions

- Can an account that enabled module 0xba418fa6 still act (disable the module, move funds) when the co-signer refuses every signature, for example through another enabled module? This decides whether the accounts' funds lock (impact) or only this module stops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
