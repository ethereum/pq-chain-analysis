---
id: contract-82eace5d-fixed-signer
format: 2
title: 'Smart accounts lock if their co-signer''s fixed key takes real code'
status: candidate
severity: CRITICAL
justification: 'If the key takes real code, accounts that rely on it can''t move anything; nobody can replace the key or make it vouch.'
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
impact: funds-locked
unfixed: third-party
action: 'Keep key 0x5e028b8c off real code (an EIP-7702 delegation is fine), and give each account another module first.'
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
- id: "only-module"
  call: "0x3571aab86a72f65ca27b12a6997b23f23372b256"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [["0xba418fa699622de824b258c61eb150ed7a13967b"], "0x0000000000000000000000000000000000000001"]
  says: "a real account has this module enabled and no other"
  for:
  - what
  - justification
  - notes
- id: "owner-refused"
  call: "0x3571aab86a72f65ca27b12a6997b23f23372b256"
  data: "0xb61d27f60000000000000000000000009999999999999999999999999999999999999999000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd23ed73ce22fd6794ef5b16a3262127e8ad33c26"
  reverts_with: "0xe6fce6a5"
  says: "the account refuses its owner's direct call: operations go through the module"
  for:
  - what
  - justification
  - notes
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

This contract co-signs smart accounts' operations through a module that asks it each time. It answers yes only on an ECDSA signature of one key that nobody can replace. If that key's account takes real code, accounts with only this module can't move their funds or change modules.

## Evidence

- [The co-signer](https://etherscan.io/address/0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc#code) calls ecrecover in isValidSignature; its owner is zero.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) branches on a stored mode; in mode 0 (active) it recovers the signature with ecrecover and compares it with the stored verifying signer 0x5e028b8c (an account without code). The signer and mode setters are owner-only and owner() is zero. Module 0xba418fa6 holds this address as a constant, static-calls it in validation and fails when it answers false. Who loses: the holders of accounts that rely on module 0xba418fa6. Account 0x3571aab8 has that module and no other, and its owner's direct call to execute is refused, so it can't leave the module without the co-signer. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: others' funds would lock for good, and no update path exists. The module's own card, contract-ba418fa6-fixed-signer, is still rated INFORMATIONAL.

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
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
