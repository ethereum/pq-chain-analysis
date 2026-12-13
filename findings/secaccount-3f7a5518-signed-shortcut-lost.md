---
id: secaccount-3f7a5518-signed-shortcut-lost
format: 2
title: Smart account loses signed operations if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and the owner can still call the account
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f7a5518227db92a4b0768fed9f3ec3fd3cae11c'
  name: SecAccount
  code: verified
  code_url: https://etherscan.io/address/0x16a90117bcb95a787323023613629730c803380e#code
  proxy_of: '0x16a90117bcb95a787323023613629730c803380e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf66b816656708dd22e1c399f98723a1085fa8634'
value:
  usd: 3
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account once it has real code; signed operations through the entry
  point stop.
evidence_level: source
checks:
- id: validate
  source: '0x16a90117bcb95a787323023613629730c803380e'
  file: samples/v9/SecAccount.sol
  lines:
  - 154
  - 156
  has: if (owner != hash.recover(userOp.signature))
  says: a signed operation is accepted only if ECDSA recovers the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x16a90117bcb95a787323023613629730c803380e'
  file: samples/v9/SecAccount.sol
  lines:
  - 225
  - 229
  has: address signer = ECDSA.recover(_hash, _signature);
  says: ERC-1271 answers compare the ECDSA-recovered address with the owner
  for:
  - what
- id: direct
  source: '0x16a90117bcb95a787323023613629730c803380e'
  file: samples/v9/SecAccount.sol
  lines:
  - 143
  - 146
  has: 'require(msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute accepts a direct call from the owner besides the entry point
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ep
  call: '0x3f7a5518227db92a4b0768fed9f3ec3fd3cae11c'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts the ERC-4337 entry point v0.6
  for:
  - what
- id: owner
  call: '0x3f7a5518227db92a4b0768fed9f3ec3fd3cae11c'
  fn: owner()(address)
  is: '0xf66b816656708dd22e1c399f98723a1085fa8634'
  says: the stored owner whose key signs for the account
  for:
  - what
  - whose
- id: ownercode
  code: '0xf66b816656708dd22e1c399f98723a1085fa8634'
  is: empty
  says: the owner is an account without code at the block
  for:
  - notes
- id: registered
  call: '0x3f7a5518227db92a4b0768fed9f3ec3fd3cae11c'
  fn: isRegister()(bool)
  is: false
  says: the account is not registered with sec, so updateOwner cannot run yet
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f7a5518227db92a4b0768fed9f3ec3fd3cae11c'
  is: 1545465589731402
  says: the account holds 0.0015 ETH of its owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3f7a5518, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to PQ-19 (signed shortcut lost), INFORMATIONAL, as the
    author found. 0x3f7a5518 is the SecAccount ERC-4337 proxy in use (implementation 0x16a9..380e, added as a row
    in this lane): it checks user operations and ERC-1271 signatures only by matching ECDSA recovery to its stored
    owner 0xf66b..8634 (no code), and the owner can still call execute directly; the owner cannot rotate its key
    because only the sec contract may call updateOwner, after registering the account, and isRegister is false.
    It holds 0.0015 ETH plus a small EntryPoint deposit, the owner''s. The refuter agreed with no objections. No
    corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (SecAccount.sol:154-156) and isValidSignature (225-229) need ECDSA to recover the owner; _requireFromEntryPointOrOwner (143-146) lets the owner call execute directly"
  claims: "7f8862d50007bcbe44cb54f59e0a35d5e766acbbf0527a344c435aa1a91c8b2e"
related: []
---

## What happens

This smart account runs signed operations from the ERC-4337 entry point when its stored owner signs them with ECDSA. If the owner's account takes real code, those signatures and its ERC-1271 answers stop matching; the owner can still call execute directly. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x16a90117bcb95a787323023613629730c803380e#code) accepts an operation only if ECDSA recovers the owner, and lets the owner call execute directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to SecAccount. _validateSignature (lines 150-158) recovers userOp.signature over the eth-signed userOpHash and fails unless it equals the stored owner; isValidSignature (lines 213-233) answers ERC-1271 by the same ECDSA comparison. execute and executeBatch pass _requireFromEntryPointOrOwner (lines 143-147), which also admits msg.sender == owner, so the owner keeps a direct path; withdrawDepositTo and upgrades (_onlyOwner, lines 79-85) also accept the owner as caller. The owner can be replaced only by updateOwner (lines 249-257), callable by the sec contract 0xa813...b3b7 after it registers the account; isRegister is false at the block, so no rotation is open until sec registers it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with real code: _validateSignature and isValidSignature compare only the ECDSA-recovered address (lines 150-158, 213-233).
- Ruled out: rotation by the owner itself (PQ-17): updateOwner needs msg.sender == sec and isRegister, and isRegister is false at the block; the direct execute path decides the pattern.
- Ruled out: a fixed gas amount: recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.
- Ruled out: an unused address: the account's nonce is 5 and it holds 0.0015 ETH; the owner EOA has nonce 0 and 0 ETH, so it has acted only through signed operations so far.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
