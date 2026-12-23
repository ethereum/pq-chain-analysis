---
id: sessionkeyvalidator-5c06ce2b-rotate-signer-before-migrating
format: 2
title: Kernel session keys stop working once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a key's account takes real code; the owner replaces the key with a plain call first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  name: SessionKeyValidator
  project: zerodev
  code: verified
  code_url: https://etherscan.io/address/0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the account owner disable the session key and enable a fresh one before that key's account takes real
  code.
evidence_level: source
checks:
- id: code
  code: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  is: contract
  bytes: 5883
  says: the address holds 5,883 bytes of runtime code at the block
  for:
  - notes
- id: strings
  bytecode: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  has: '0x53657373696f6e4b657956616c696461746f723a2073657373696f6e206b6579'
  says: the deployed code holds this validator's own revert strings, so the verified source is the code that runs
  for:
  - evidence-1
- id: sel-validate
  selector: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the deployed code takes validateUserOp, the ERC-4337 operation check
  for:
  - notes
- id: sel-enable
  selector: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  fn: enable(bytes)
  says: the deployed code takes enable, which stores a new session key
  for:
  - action
- id: sel-disable
  selector: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  fn: disable(bytes)
  says: the deployed code takes disable, which removes an enabled key
  for:
  - action
- id: src-enable
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 21
  - 29
  has: sessionData[sessionKey][msg.sender] = SessionData(merkleRoot, validAfter, validUntil, paymaster, nonce);
  says: enable stores the key's session data (rules, window, paymaster, nonce) under the calling account
  for:
  - action
  - justification
  - what
- id: src-disable
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 38
  - 51
  has: delete sessionData[sessionKey][msg.sender];
  says: disable removes one enabled key for the calling account, or invalidates the nonce so earlier sessions fail
  for:
  - action
  - justification
  - what
- id: src-read
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 143
  - 146
  has: SessionData storage session = sessionData[sessionKey][msg.sender];
  says: validateUserOp takes the key from the operation's signature and reads that key's session under the calling
    account
  for:
  - what
- id: src-require
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 146
  - 148
  has: 'require(session.nonce > nonces[msg.sender].invalidNonce, "SessionKeyValidator: session key not enabled");'
  says: the operation fails unless the key's session is enabled and not invalidated
  for:
  - what
- id: src-recover
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 103
  - 106
  has: if (_sessionKey != ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), signature))
  says: the operation is accepted only when recovery of the eth-signed hash returns the enabled key
  for:
  - evidence-1
  - justification
  - what
- id: src-call
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/Kernel.sol
  lines:
  - 347
  - 361
  has: IKernelValidator(validator).validateUserOp(op, _opHash, _missingFunds);
  says: the account's operation check is a plain external call to the validator, so the account is the caller whose
    key the validator reads
  for:
  - what
- id: src-exec
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/Kernel.sol
  lines:
  - 62
  - 64
  has: msg.sender != address(entryPoint) && msg.sender != address(this) && !_checkCaller()
  says: the account's execute, the call that reaches enable and disable, is open to a signed operation, the account
    itself or an authorised caller
  for:
  - action
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: recovery returns empty output for an account with real code that has not vouched; an EIP-7702 delegation
    still recovers
  for:
  - evidence-2
  - justification
  - what
- id: team
  ref: https://github.com/zerodevapp/kernel/blob/62e282972ae6e456ce663010474fcd260c243ca4/README.md
  says: ZeroDev's own repository lists this address as the SessionKeyValidator of its Kernel v2.1 to v2.4 deployments
  for:
  - project
- id: team-kernel
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  line: 158
  has: Kernel.execute.selector
  says: 'the validator is written for the Kernel account: it checks calls against Kernel''s own functions'
  for:
  - project
- id: team-kernel-impl
  call: '0x5de4839a76cf55d0c90e2061ef4386d962e15ae3'
  fn: isAllowedImplementation(address)(bool)
  args:
  - '0xf048ad83cb2dfd6037a43902a2a5be04e53cd2eb'
  is: true
  says: Kernel's factory allows the verified Kernel account 0xf048ad83
  for:
  - project
- id: team-source
  source: '0x5de4839a76cf55d0c90e2061ef4386d962e15ae3'
  file: src/factory/AdminLessERC1967Factory.sol
  line: 7
  has: https://github.com/zerodevapp/kernel
  says: that factory's verified source gives ZeroDev's repository, zerodevapp/kernel, as Kernel's home
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c06ce2b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZeroDev''s Kernel session-key validator (verified source, deployed code matches) takes a session
    key''s operation only when the recovery of the eth-signed hash returns the key the account owner enabled; disable
    removes it and enable stores a fresh one, both plain calls from the account. PQ-17, INFORMATIONAL: a migration
    notice with no unfixed reason — the owner replaces the key with plain calls, so the amended text covers the
    contract and the card is on the sweep''s path to fixed/. The census''s no-vouch claim was corrected per patterns.md
    PQ-17''s owner rulings. The author''s draft was accepted, with an open question kept on the card (which accounts
    have an enabled session key at the block is not established and the validator emits no events), so the card
    stays a candidate; the project field rests on ZeroDev''s own README at a pinned commit. The refuter agreed after
    re-proving the enable/disable flow, the missing ERC-1271 magic and the code match; the model check accepted.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the deployed code matches the verified SessionKeyValidator source, enable stores the session under the account's own call and disable removes it, the recovery is a plain ecrecover with no ERC-1271 magic in the deployed code, and the owner-side plain-call rotation supports the covered reading with no unfixed"
  claims: "f08e83685fcebf26ec8d1444790b457ac94f1283b4e41fd8fd488b2c23483f67"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team name now rests on Kernel's verified factory, which names zerodevapp/kernel as Kernel's repository, and on the validator's use of Kernel; every check passes again and no other claim changed."
  claims: "cad5ac184c013fb3099a23ca33f74db2d3e0c87def963ac09e97baa05911aa4b"
related: []
---

## What happens

The account owner enables a session key by a call from the account; disable removes it. A session key's operation passes only when recovery of the hash returns the enabled key. A key whose account takes real code stops passing until the owner replaces it; a 7702 delegation still recovers.

## Evidence

- The [operation check](https://etherscan.io/address/0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5#code) recovers the eth-signed hash and requires the enabled key.
- [Amended EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code; a 7702 delegation still recovers.

## Reviewer notes

### Mechanism

enable(bytes) (selector 0x0c959556) stores SessionData(merkleRoot, validAfter, validUntil, paymaster, nonce) under sessionData[sessionKey][msg.sender]; the caller is the Kernel account, which reaches it through its execute (gate: the entry point, the account itself, or a caller an execution detail authorises). disable(bytes) (0x8fc925aa) deletes one key, or raises the invalid nonce so earlier sessions fail the nonce check. validateUserOp (0x3a871cdd) reads the key address from the first 20 bytes of userOp.signature, reads that key's session under the calling account and requires session.nonce > invalidNonce; with a merkle root set it verifies each call's target, value and selector against the permission and its merkle proof, then recovers. _verifyUserOpHash recovers the eth-signed userOpHash with solady's ECDSA.recover and returns SIG_VALIDATION_FAILED unless the recovered address equals the key; the account calls the validator with a plain external call, so the account is msg.sender in both enable and validateUserOp. The recovery staticcalls the precompile with all gas and reverts InvalidSignature when the precompile returns nothing. Under the amended EIP-8151 an account with real code returns no address unless its own code vouched earlier in the same transaction; the signer's code does not run in the account's validation. So a key whose account takes real code stops passing until the account owner replaces it: disable, then enable a fresh key, calls from the account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the only signature check recovers against the stored key; validateSignature and validCaller revert NotImplemented.
- Ruled out: The recovery forwards all gas to the precompile; no gas amount is fixed here, and nothing fails with nobody migrating.
- Ruled out: Not implementation code behind a proxy: the address is a standalone validator holding its own mappings; the scaffold found no proxy pattern and no delegate.
- Ruled out: A key that the owner authorised for the validator's own disable or enable selector could rotate itself; the owner's call is the normal path.
- Ruled out: State at the block: the address holds 0 ETH and no priced tokens (the tool's read); the enabled keys are per-account state these reads cannot enumerate without account addresses, so whether any session is live is left as a question.

### Questions

- No call to this address appears in the study's tables and the validator emits no events: which accounts have an enabled session key at the block is not established here.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4840: the team name backed by Kernel's verified factory.
