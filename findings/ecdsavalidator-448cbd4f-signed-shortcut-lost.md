---
id: ecdsavalidator-448cbd4f-signed-shortcut-lost
format: 2
title: Kernel owners whose accounts take real code lose signed operations here
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses its signed path but can still call the account directly.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  name: ECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0x448cbd4f6a4b37f6d941c93f389153c90a09e594#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell Kernel owners to act by direct calls to execute, or set a new owner, before moving their own accounts
  to real code.
evidence_level: source
checks:
- id: store
  source: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  file: lib/kernel/src/validator/ECDSAValidator.sol
  line: 37
  has: address owner = ecdsaValidatorStorage[_userOp.sender].owner;
  says: validateUserOp reads the owner stored for the operation's account
  for:
  - what
- id: recover-op
  source: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  file: lib/kernel/src/validator/ECDSAValidator.sol
  lines:
  - 37
  - 44
  has: if (owner == ECDSA.recover(hash, _userOp.signature)) {
  says: validateUserOp passes only when ECDSA recovers the stored owner from the eth-signed or raw hash
  for:
  - evidence-1
  - justification
  - what
- id: recover-sig
  source: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  file: lib/kernel/src/validator/ECDSAValidator.sol
  lines:
  - 47
  - 57
  has: if (owner == ECDSA.recover(hash, signature)) {
  says: validateSignature passes only when ECDSA recovers the calling account's stored owner
  for:
  - evidence-1
  - what
- id: enable
  source: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  file: lib/kernel/src/validator/ECDSAValidator.sol
  lines:
  - 24
  - 29
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: enable stores the owner the calling account gives, replacing the old one
  for:
  - action
- id: validcaller
  source: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  file: lib/kernel/src/validator/ECDSAValidator.sol
  lines:
  - 60
  - 62
  has: return ecdsaValidatorStorage[msg.sender].owner == _caller;
  says: validCaller is true when the caller is the account's stored owner, with no signature
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, so it never asks an owner's code
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  is: '0'
  says: the module holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; delegations
    still recover
  for:
  - what
- id: default
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  fn: getDefaultValidator()(address)
  is: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  says: Kernel account 0x19445902 has this module as its default validator
  for:
  - evidence-2
  - what
- id: kversion
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  fn: version()(string)
  is: 0.2.3
  says: that account runs Kernel 0.2.3
  for:
  - notes
- id: stored-owner
  call: '0x448cbd4f6a4b37f6d941c93f389153c90a09e594'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  is: '0x852858cfe8ceb7bde849cd55bd72585483d1a597'
  says: the module stores 0x852858cf as that account's owner
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x852858cfe8ceb7bde849cd55bd72585483d1a597'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: direct-owner
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x852858cfe8ceb7bde849cd55bd72585483d1a597'
  is: 0x
  says: the owner's direct call to execute (a plain call, no value) succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x7046c88d'
  says: the same call from another sender reverts with NotAuthorizedCaller()
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-448cbd4f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/unfixed: validateSignature serves the Kernel''s ERC-1271, checked in transactions counterparties
    send, so the owner cannot vouch: the card should say unfixed: no-vouch for that path; what-2: ''is refused''
    omits that an owner whose code vouches in a handleOps it sends itself (EntryPoint v0.6 accepts code callers)
    is accepted (the card was edited after this answer)'
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Kernel ECDSA validator; moved from PQ-17 to PQ-19, INFORMATIONAL, unfixed: no-vouch. Reader''s corrections
    after the refuter''s two objections: unfixed: no-vouch added (operations recover in validation, ERC-1271 signatures
    in a counterparty''s transaction), and the flat sentence now says why the owner cannot vouch. The author''s
    open question (who uses the module) is answered: Kernel 0.2.3 account 0x19445902 has it as default validator,
    and the direct calls now run on that account.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and validateSignature compare ECDSA recoveries with the stored owner (37-57); validCaller admits the owner (60-62); account 0x19445902 uses the module."
  claims: "ad07fbc8686c622171c55bef3f6cf0339b9194564dbc7d75dc31b91084ca5bed"
related: []
---

## What happens

This module approves a Kernel account's operations and signatures only when ECDSA recovers the owner it stores for that account. An owner whose account takes real code loses those: the recovery runs before any code of the owner. The owner of an account in use can still call that account directly.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x448cbd4f6a4b37f6d941c93f389153c90a09e594#code) and validateSignature accept only when ECDSA recovers the owner stored for the account.
- [Kernel account 0x19445902](https://etherscan.io/address/0x194459026ea3d0d5b5405bfb842ccb1c96e2adb4) uses this module; its owner's direct execute passes, and the same call from another sender is refused.

## Reviewer notes

### Mechanism

validateUserOp (lines 31-45) reads the owner stored for _userOp.sender and accepts when solady ECDSA.recover returns it from the eth-signed or the raw user operation hash. validateSignature (lines 47-58), the account's ERC-1271 path, does the same with msg.sender's owner. No branch asks an owner with code through ERC-1271. enable (lines 24-29) stores the owner the calling account gives, and disable deletes it, so an account replaces its owner by calling this module (in Kernel 0.2.3 through setDefaultValidator, reached by execute). validCaller (lines 60-62) returns true when the caller is the account's stored owner. Kernel 0.2.3 account 0x19445902 has this module as default validator with owner 0x852858cf (no code at the block): execute asks validCaller, so the owner's direct call returns while another sender gets NotAuthorizedCaller (0x7046c88d). The owner's signed operations are recovered in validation, before its code can vouch, and its ERC-1271 signatures in a transaction the counterparty sends. The owner could also bundle its own operation and vouch in it; whether that counts as a fix is open, so the card stays unfixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the runtime code holds no isValidSignature selector, and validateUserOp and validateSignature only compare ECDSA recoveries (lines 37-57).
- Ruled out: funds held here: the module holds no ETH at the block; accounts that use it hold their own funds.
- Ruled out: a lock: the stored owner calls execute directly through validCaller, a check with no signature (lines 60-62), shown on account 0x19445902.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
