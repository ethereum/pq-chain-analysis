---
id: operationauthorizationregistry-d4505645-rotate-signer-before-migrating
format: 2
title: Loan operation keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a stored key moves to real code; the owner can replace that key after a 24-hour delay.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4505645b724754f5170a2027804a4265e860d44'
  name: OperationAuthorizationRegistry
  code: verified
  code_url: https://etherscan.io/address/0x493118746840edb2d396e71632d2e774ca14070e#code
  proxy_of: '0x493118746840edb2d396e71632d2e774ca14070e'
  copies: 2
  family: 5ed0d7fcc70ec9c13c6930576c290a8e
  upgradeable: 'yes'
  admin: '0x3030c0414b6d95aa9d5a57269e51a347fcbab472'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 176
impact: liveness
action: Replace each validator key through proposeSetValidator and executeSetValidator before that key's account
  moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x493118746840edb2d396e71632d2e774ca14070e'
  file: src/libraries/OperationAuthorizationRegistry.sol
  lines:
  - 922
  - 927
  has: (address recoveredAddr, ECDSA.RecoverError err, ) = ECDSA.tryRecover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x493118746840edb2d396e71632d2e774ca14070e'
  file: src/libraries/OperationAuthorizationRegistry.sol
  line: 864
  has: if (errorCode != SIG_VERIFY_SUCCESS || recovered != validator.pkpAddress) {
  says: verifyAuthorization reverts unless the recovered address is the selector's stored key
  for:
  - evidence-1
  - justification
  - what
- id: purpose
  source: '0x493118746840edb2d396e71632d2e774ca14070e'
  file: src/libraries/OperationAuthorizationRegistry.sol
  line: 17
  has: Operation types (mint, repay, liquidation, withdrawal, etc.)
  says: the keys authorize users' loan operations
  for:
  - what
  - whose
- id: propose
  source: '0x493118746840edb2d396e71632d2e774ca14070e'
  file: src/libraries/OperationAuthorizationRegistry.sol
  lines:
  - 376
  - 380
  has: function proposeSetValidator( bytes4 selector, address pkpAddress, uint256 version ) external onlyOwner returns
    (bytes32 proposalHash) {
  says: the owner proposes a new key for a selector
  for:
  - action
  - evidence-2
  - justification
- id: execute
  source: '0x493118746840edb2d396e71632d2e774ca14070e'
  file: src/libraries/OperationAuthorizationRegistry.sol
  lines:
  - 451
  - 460
  has: if (block.timestamp < update.proposedAt + VALIDATOR_UPDATE_DELAY) revert TimelockNotMet(); if (update.sigCount
    < requiredSignatures) revert InsufficientSignatures(); update.executed = true; validators[update.selector] =
    Validator({
  says: after the delay and enough approvals, executeSetValidator writes the new key
  for:
  - action
  - evidence-2
  - justification
- id: required
  call: '0xd4505645b724754f5170a2027804a4265e860d44'
  fn: requiredSignatures()(uint256)
  is: 3
  says: a key update needs three approvals
  for:
  - evidence-2
- id: owner
  call: '0xd4505645b724754f5170a2027804a4265e860d44'
  fn: owner()(address)
  is: '0x3030c0414b6d95aa9d5a57269e51a347fcbab472'
  says: the owner is the Safe at 0x3030c041
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x3030c0414b6d95aa9d5a57269e51a347fcbab472'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two of its owners
  for:
  - evidence-2
- id: safe-owners
  call: '0x3030c0414b6d95aa9d5a57269e51a347fcbab472'
  fn: getOwners()(address[])
  is:
  - '0xc1f74834c619cb7878b5c1c6e517036f137c30ac'
  - '0x91632cbbf438babcefa65b84cdf2c0c7c2aa4f76'
  - '0x44b4c503d0a3e18a2dfd3d4e6e594baf67b14b1d'
  - '0x2002827d34a781883ec4c83c36ecc140c3911f2b'
  - '0xf20986f02420ef443ae9be5092fb8a4975cf3aa6'
  says: the owner Safe has five owners
  for:
  - evidence-2
- id: v1
  call: '0xd4505645b724754f5170a2027804a4265e860d44'
  fn: validators(bytes4)(address,uint256,bool)
  args:
  - '0x09d2b0ae'
  is:
  - '0x01480725c1fa026fd4a6bfa3100c691aec955135'
  - 3
  - true
  says: selector 0x09d2b0ae has an active stored key
  for:
  - what
- id: v2
  call: '0xd4505645b724754f5170a2027804a4265e860d44'
  fn: validators(bytes4)(address,uint256,bool)
  args:
  - '0xb1517664'
  is:
  - '0x19c8fee0f8f4b6f9aa8e521d4cc62f4697cf85af'
  - 3
  - true
  says: selector 0xb1517664 has an active stored key
  for:
  - what
- id: v3
  call: '0xd4505645b724754f5170a2027804a4265e860d44'
  fn: validators(bytes4)(address,uint256,bool)
  args:
  - '0x567ff848'
  is:
  - '0x69dcd1204cdb31437caf7114f74422390b472d3a'
  - 3
  - true
  says: selector 0x567ff848 has an active stored key
  for:
  - what
- id: k1
  code: '0x01480725c1fa026fd4a6bfa3100c691aec955135'
  is: empty
  says: the first key's account has no code
  for:
  - notes
- id: k2
  code: '0x19c8fee0f8f4b6f9aa8e521d4cc62f4697cf85af'
  is: empty
  says: the second key's account has no code
  for:
  - notes
- id: k3
  code: '0x69dcd1204cdb31437caf7114f74422390b472d3a'
  is: empty
  says: the third key's account has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d4505645, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OperationAuthorizationRegistry (verified): each keyed loan operation needs an ECDSA signature
    from its stored key (three active, none with code), no ERC-1271; the owner, a 2-of-5 Safe 1.4.1, can replace
    a key with a 24-hour delay and co-signer approvals (it may first need to add co-signers with addAuthorizedSigner).
    PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAuthorization (line 864) only accepts the tryRecover address equal to the stored pkpAddress; owner Safe rotates via propose/executeSetValidator (24h, 3 sigs), all checks pass"
  claims: "af5a6435c98205d7add3b04e36ecf2d11f8592ccae3b5adde007ef8979e89b9f"
related: []
---

## What happens

This registry checks loan operations, such as mints and liquidations, against an ECDSA signature from the key stored for each operation. If a stored key's account moves to real code, its signatures stop matching and those operations revert; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAuthorization](https://etherscan.io/address/0x493118746840edb2d396e71632d2e774ca14070e#code) recovers the signature with ECDSA and reverts unless it matches the operation's stored key.
- [proposeSetValidator](https://etherscan.io/address/0x493118746840edb2d396e71632d2e774ca14070e#code) lets the owner, a 2-of-5 Safe, replace a key after 24 hours with three approvals.

## Reviewer notes

### Mechanism

verifyAuthorization (lines 846-878) reads the Validator stored for a function selector, reverts if it is inactive, recovers the 65-byte signature with OpenZeppelin ECDSA.tryRecover (lines 922-927) and reverts with SignatureVerificationFailed unless the recovered address equals validator.pkpAddress (line 864). Under EIP-8151 a key whose account has real code recovers nothing, so tryRecover reports InvalidSignature and the call reverts. At the block three selectors hold active keys (0x09d2b0ae, 0xb1517664, 0x567ff848), each a different account with no code. Replacing a key: the owner calls proposeSetValidator (lines 376-380, onlyOwner), co-signers call signSetValidator, and after 24 hours executeSetValidator (lines 446-460) writes the new key once requiredSignatures (3 at the block) approvals are in. The owner counts as one and can add co-signers itself with addAuthorizedSigner (lines 347-351). The owner is a Safe 1.4.1 with threshold 2 of 5 owners. deactivateValidator (lines 535-538) switches a key off at once. The AdminModule proxy can also replace the implementation (lines 290-292).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a key with code: verifyAuthorization only compares the ECDSA-recovered address with the stored key (lines 864, 922-927).
- Ruled out: a key that is already a contract or unset: the three stored keys are set, active and have no code at the block.
- Ruled out: a dead owner: the owner is a Safe 1.4.1 with 2 of 5 owners at the block, so the rotation path is live.
- Ruled out: replays not cited: the dossier's replays fail under EIP-8151 alone at the sender's gas limit, which is the separate sender-gas-limits row on this address, so they do not isolate this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
