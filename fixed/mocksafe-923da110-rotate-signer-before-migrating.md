---
id: mocksafe-923da110-rotate-signer-before-migrating
format: 2
title: Minimal Safe stops executing if its sole owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can add another owner key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  name: MockSafe
  code: verified
  code_url: https://etherscan.io/address/0x923da110ac4c93d7914aafcd5ca86a19b4387fa8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new owner key with addOwnerWithThreshold, via a signed execTransaction, before moving the owner's
  account to real code.
evidence_level: source
checks:
- id: demo
  source: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  file: src/mocks/MockSafe.sol
  line: 4
  has: MockSafe
  says: the source describes the contract as a minimal Safe written to reproduce an attack for a demonstration
  for:
  - what
- id: ecdsa
  source: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  file: src/mocks/MockSafe.sol
  lines:
  - 62
  - 63
  has: address recovered = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and accepted only if the recovered address is an owner
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  file: src/mocks/MockSafe.sol
  line: 77
  has: if (this.isValidSignature(digest, signatures) != EIP1271_MAGIC) revert InvalidSig();
  says: execTransaction runs the call only if the signature is valid
  for:
  - action
  - evidence-1
  - what
- id: add
  source: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  file: src/mocks/MockSafe.sol
  lines:
  - 87
  - 88
  has: if (msg.sender != address(this)) revert NotOwner();
  says: addOwnerWithThreshold adds an owner and is callable only by the contract itself, through execTransaction
  for:
  - action
  - justification
- id: owner0
  call: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x394b8dd0fa90ee451f2cae0863cf707d8f552d65'
  says: the first owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner1
  call: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  fn: owners(uint256)(address)
  args:
  - 1
  reverts: true
  says: there is no second owner
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x394b8dd0fa90ee451f2cae0863cf707d8f552d65'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  fn: threshold()(uint256)
  is: 1
  says: the threshold is 1
  for:
  - evidence-2
- id: nonce0
  call: '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  fn: nonce()(uint256)
  is: 0
  says: no transaction has been executed through execTransaction
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x923da110ac4c93d7914aafcd5ca86a19b4387fa8'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-923da110, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: MockSafe checks its one owner''s signature with plain ECDSA (no ERC-1271),
    so if the owner''s account takes real code no transaction can run; the owner can add a second owner key with
    addOwnerWithThreshold first. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execTransaction (MockSafe.sol:77) needs isValidSignature, which accepts only an ecrecover'd owner (62-63); one codeless owner, threshold 1, nonce 0, 0 ETH read at the block"
  claims: "4b94ed4f197f413426482ebc5cc4615fc371fa84324eb9df94473cb174742e8d"
related: []
---

## What happens

This minimal Safe, written for a demonstration, runs a transaction when an owner's ECDSA signature matches. It has one owner, holds no ETH and has run no transaction. If that owner moves its account to real code, its signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x923da110ac4c93d7914aafcd5ca86a19b4387fa8#code) recovers the signature with ECDSA and accepts an owner; execTransaction requires it.
- The [contract](https://etherscan.io/address/0x923da110ac4c93d7914aafcd5ca86a19b4387fa8#readContract) lists one owner, an account without code, with a threshold of 1.

## Reviewer notes

### Mechanism

execTransaction (lines 69-84) hashes the call with the stored nonce and calls this.isValidSignature, which (lines 52-65) takes a 65-byte signature, recovers it with ecrecover and returns the ERC-1271 magic value only when the recovered address is an owner. addOwnerWithThreshold (lines 87-95) can only be called by the contract itself, so through a signed execTransaction; it adds an owner and sets the threshold. There is no function to remove an owner. At the block the only owner is 0x394b8dd0fa90ee451f2cae0863cf707d8f552d65, an account without code that has sent 11 transactions, the threshold is 1 and the nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the contract exposes isValidSignature itself but never asks an owner through ERC-1271; owners are matched only through ecrecover (lines 62-63).
- Ruled out: a direct path: no function lets an owner act by calling directly; addOwnerWithThreshold requires msg.sender to be the contract (line 88).
- Ruled out: a proxy or upgrade path: the tool read no proxy slots, no DELEGATECALL and no owner; the code is not upgradeable.
- Ruled out: breaks by itself: the recovery forwards all gas (plain ecrecover in Solidity), so no fixed gas amount; no transaction has run (nonce 0) to replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
