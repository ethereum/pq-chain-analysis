---
id: contract-7cff2232-rotate-signer-before-migrating
format: 2
title: PT looper's checker key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the checker moves to real code without ERC-1271; the owner can install another checker
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  code: bytecode
  code_url: https://etherscan.io/address/0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448#code
  proxy_of: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc4b6829c45cc46b0600d7041cd587e79929c8418'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new checker with setChecker before the checker account moves to real code, unless its new code
  answers ERC-1271.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  says: the proxy runs the code at 0xd9d78c80
  for:
  - what
- id: domain
  call: '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Pendle PT Looper
  - '1'
  - 1
  - '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's own EIP-712 domain names it Pendle PT Looper
  for:
  - what
- id: exec-sel
  selector: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  fn: execute((bytes[],uint256),bytes)
  says: the code has the signed execute function
  for:
  - evidence-1
  - what
- id: exec-gate
  bytecode: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  has: 6066546001600160a01b031690565b6001600160a01b031690565b331461
  says: execute loads slot 0x66 (the executor) and compares it with the caller
  for:
  - evidence-1
  - what
- id: checker-sig
  bytecode: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  has: 6067546001600160a01b031690565b92612d0c6116ec88614aa3565b9236916106d9565b91612f98
  says: execute loads slot 0x67 (the checker) and passes it with the batch hash and signature to the signature routine
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  has: 82805260015afa15
  says: the routine calls the ecrecover precompile with all remaining gas
  for:
  - justification
  - what
- id: compare
  bytecode: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  has: 5b6001600160a01b03848116911614
  says: the recovered address is compared with the expected signer
  for:
  - what
- id: erc1271
  bytecode: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  has: 7f1626ba7e0000000000000000000000000000000000000000000000000000000014
  says: when ECDSA does not match, the signer is asked through ERC-1271 and must return 0x1626ba7e
  for:
  - justification
  - what
- id: setchecker
  bytecode: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  has: 5f54163314611cac565b16807fffffffffffffffffffffffff00000000000000000000000000000000000000006067541617606755
  says: setChecker requires the caller to be the owner in slot 0 and writes the new checker into slot 0x67
  for:
  - action
  - evidence-2
  - justification
- id: set-sel
  selector: '0xd9d78c80b70bb432caf6920f8a0575cd7079a396'
  fn: setChecker(address)
  says: the code has setChecker
  for:
  - action
  - evidence-2
- id: slot67
  storage: '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  slot: '0x67'
  is: '0x706b326b34e0b68c3da01106930eb8b535111dad'
  says: slot 0x67 of the proxy holds the checker
  for:
  - evidence-1
- id: checker
  call: '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  fn: checker()(address)
  is: '0x706b326b34e0b68c3da01106930eb8b535111dad'
  says: the checker key is set
  for:
  - what
- id: checker-code
  code: '0x706b326b34e0b68c3da01106930eb8b535111dad'
  is: empty
  says: the checker account has no code today
  for:
  - what
- id: executor
  call: '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  fn: executor()(address)
  is: '0x906d162aa04d1d7c3aff74b361c2ae1b65fe4da7'
  says: the executor is set
  for:
  - what
- id: owner
  call: '0x7cff22327b1f1136a8f0f81d5cd19a14cfa26448'
  fn: owner()(address)
  is: '0xe45a21b0b9bcfd480a4ef4ef7c1ed2fd62898d14'
  says: the owner who can call setChecker
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xe45a21b0b9bcfd480a4ef4ef7c1ed2fd62898d14'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xe45a21b0b9bcfd480a4ef4ef7c1ed2fd62898d14'
  is: 301
  says: the owner has sent 301 transactions, so its key is live
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7cff2232, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle PT Looper proxy: execute needs a signature from the stored checker, checked ECDSA first then
    ERC-1271 (a migration notice per LESSONS 2026-12-09); the live owner can replace it with setChecker. INFORMATIONAL
    PQ-17, candidate from bytecode. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is executor-gated and checks the slot-0x67 checker by ecrecover then ERC-1271; owner-only setChecker writes slot 0x67; owner is a live EOA (nonce 301)"
  claims: "993e6f673eba4e2923aea9d0b0d0529793461388e23b5653b9dbad9c1e6e89b9"
related: []
---

## What happens

This Pendle PT looper runs batches of calls its executor sends when a stored checker key signed them. It tries ECDSA first, then asks the checker through ERC-1271. If the checker's account moves to real code without ERC-1271, batches are refused; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xd9d78c80b70bb432caf6920f8a0575cd7079a396#code) requires the executor as caller and checks the batch signature against the checker kept in storage slot 0x67.
- [setChecker](https://etherscan.io/address/0xd9d78c80b70bb432caf6920f8a0575cd7079a396#code) writes a new checker and requires the caller to be the owner, an account without code.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0xd9d78c80. execute((bytes[],uint256),bytes) loads the executor from slot 0x66 and requires it to be the caller (0x2cb9-0x2cd5), requires the deadline not to have passed, hashes the batch (EIP-712, domain Pendle PT Looper), loads the checker from slot 0x67 and calls the signature routine at 0x2f98 with it (0x2cf1-0x2d16). That routine is OpenZeppelin SignatureChecker in its ECDSA-first form: tryRecover (0x3da8, 65-byte signatures, precompile 0x01 called with all gas at 0x4b92) and a comparison of the recovered address with the checker (0x308e); only when that fails it calls isValidSignature(bytes32,bytes) on the checker and accepts the magic 0x1626ba7e (0x2fc5-0x307a). Under EIP-8151 a checker with real code recovers nothing, so its signature counts only if that code answers ERC-1271. setChecker (0x187c) requires the caller to equal slot 0 (owner) and writes slot 0x67. At the block the owner 0xe45a..8d14 is an account without code with 301 transactions, the checker 0x706b..1dad has no code and has never sent a transaction, and the executor is 0x906d..4da7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a checker with code: it exists, but only after ECDSA fails (0x2fc5-0x307a), so it saves the checker only if its new code answers ERC-1271; this is why the card is a notice and not a removal.
- Ruled out: A fixed gas amount: the precompile call at 0x4b92 forwards all remaining gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: approveRequest(address,bytes32,bytes) checks the named box owner's signature through the same routine (revert text 'PTLooper: invalid owner signature'), and accepts a direct call from that owner (CALLER EQ at 0x77b); that is a separate signed-shortcut question, not this card.
- Ruled out: The implementation 0xd9d78c80 itself was settled as not affected (zero owner and executor); this proxy has its own owner, executor and checker, read through the proxy.
- Ruled out: The checker 0x706b..1dad has never sent a transaction (nonce 0); it is presumed live, as a signing key need not send transactions.

### Questions

- Whose money do the executor's batches move: the users' position boxes or the operator's own? No check here shows it, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
