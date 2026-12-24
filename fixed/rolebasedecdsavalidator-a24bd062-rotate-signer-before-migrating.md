---
id: rolebasedecdsavalidator-a24bd062-rotate-signer-before-migrating
format: 2
title: A signer key stops working here once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a key's account takes real code; that key can send the operation itself, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  name: RoleBasedECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 370
impact: liveness
action: Rotate each admin, cosigner and session key to a key that has no real code before moving that signer's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  line: 232
  has: address signer = ECDSA.recover(
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 325
  - 337
  has: if (signer == validatorStorage[_smartAccount].cosigner) {
  says: each recovered address is compared with the account's stored admin, cosigner and session keys
  for:
  - evidence-1
  - what
- id: needs
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  line: 364
  has: return signedByCoSigner && signedBySessionKey;
  says: a normal user operation passes only with the cosigner and a session key among the recovered addresses
  for:
  - what
- id: install
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 124
  - 135
  has: validatorStorage[msg.sender].userAdmin = _signers[i];
  says: each installing account sets its own admin, cosigner and session keys
  for:
  - what
- id: perm
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 340
  - 360
  has: selector == this.rotateCosignerWithCosigner.selector
  says: the rotate and session-key calls are allowed by the admin or the cosigner
  for:
  - action
- id: zero
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 147
  has: if (signer == address(0)) {
  says: a recovery that yields no address is turned into an error
  for:
  - what
- id: revert
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on that error, so the validation that called it reverts
  for:
  - what
- id: no1271
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  line: 526
  has: return ERC1271_INVALID;
  says: the validator answers every ERC-1271 request as invalid
  for:
  - evidence-3
- id: rotate
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 435
  - 458
  has: validatorStorage[msg.sender].cosigner = _newCosigner;
  says: rotateCosignerWithCosigner writes a new cosigner
  for:
  - action
  - evidence-3
  - justification
- id: adminrot
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 418
  - 433
  has: function rotateCosignerWithAdmin(
  says: the admin starts a cosigner rotation that takes 24 hours
  for:
  - action
- id: rotateadmin
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 509
  - 518
  has: validatorStorage[msg.sender].userAdmin = _newAdmin;
  says: rotateAdmin writes a new admin
  for:
  - action
  - evidence-3
  - justification
- id: guard
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 99
  - 103
  has: if (!validatorStorage[msg.sender]._isInitialized)
  says: the setters require the caller to be an initialized smart account
  for:
  - notes
- id: rage
  source: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  file: contracts/validator/RoleBasedECDSAValidator.sol
  lines:
  - 111
  - 115
  has: revert AlreadyRageQuit(msg.sender);
  says: the rage-quit flag blocks a re-install and nothing else
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: initialized
  call: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  fn: isInitialized(address)(bool)
  args:
  - '0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46'
  is: true
  says: the account has this validator installed at the block
  for:
  - evidence-2
- id: admin
  call: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  fn: getUserAdmin(address)(address)
  args:
  - '0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46'
  is: '0x1001c7495039614e42e889b9bca9ad857d1fb30d'
  says: the account's stored admin at the block
  for:
  - evidence-2
- id: keys
  call: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  fn: getCosigner(address)(address)
  args:
  - '0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46'
  is: '0x1001c7495039614e42e889b9bca9ad857d1fb30d'
  says: the account's stored cosigner at the block
  for:
  - evidence-2
- id: sessionkey
  call: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  fn: getSessionKeys(address)(address[])
  args:
  - '0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46'
  is:
  - '0x1001c7495039614e42e889b9bca9ad857d1fb30d'
  says: the account's stored session keys at the block
  for:
  - evidence-2
- id: keycode
  code: '0x1001c7495039614e42e889b9bca9ad857d1fb30d'
  is: empty
  bytes: 0
  says: the stored key is a plain address, not a contract, at the block
  for:
  - notes
- id: other-init
  call: '0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa'
  fn: isInitialized(address)(bool)
  args:
  - '0x1f9c99f13a6c765b9b0e1867ac3499d28819090b'
  at: 26362289
  is: false
  says: the other account in the replay transaction never installed this validator
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  tx: '0x9aac975e1a8f968e8d8e185a7fb87a6fd6b78ba48683710f3968209ce35fd9aa'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: "an operation of account 0xa25990a6..., validated by this module, went through EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a24bd062, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-7579 RoleBasedECDSAValidator, verified. It approves a smart account''s user operation only by
    ECDSA signatures recovering to that account''s stored admin, cosigner and session keys (line 232, comparisons
    at 325-337 and 340-364), so a key whose account takes real code stops counting and its operations fail; the
    setters are onlyInitialized on msg.sender, so the account must rotate the key before it migrates. At the block
    account 0x8c138c6f has one key serving all three roles. PQ-17, INFORMATIONAL. The study''s replay is not cited:
    it bundles a second operation from an account that never installed this validator, so the failing check is not
    proven to be this one; the card rests on source and state reads, and the refuter''s own replay of that account''s
    operation fails with code at its key and passes under EIP-8151 alone and with a delegation. Refuter agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The validator compares every recovered signer with the account's stored admin, cosigner and session keys and answers every ERC-1271 request as invalid (RoleBasedECDSAValidator.sol:232, 364, 526), so a key whose account takes code stops approving operations."
  claims: "88d0c6b77e672abc07b8bd6585c17b6e910317d6ff092ca012d0364101f6b4e9"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "78c4b41f304384b8d43f5b44a9e5b28723d52db35a21adc4a1f7c4d567889d0b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "e1458cec9a2c18a55e04cd6822e75d26502bf508b24df440461f80aadd630a43"
related: []
---

## What happens

Each smart account stores its admin, cosigner and session keys here; a user operation passes only with their ECDSA signatures. If a key's account takes real code, it can send the operation to EntryPoint v0.7 itself, so its wallet vouches first. On most accounts read, one key holds all roles.

## Evidence

- The [verified source](https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code) recovers each signature with ECDSA and matches it against the account's stored keys.
- Smart account [0x8c13…8a46](https://etherscan.io/address/0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46) has one key, 0x1001…b30d, as its admin, cosigner and session key at block 26,438,999.
- The [code](https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code) writes a new key with rotateAdmin or rotateCosignerWithCosigner and answers ERC-1271 as invalid.

## Reviewer notes

### Mechanism

validateUserOp (lines 176-313) decodes userOp.signature into SignaturesWithExpiry entries and recovers each one with ECDSA.recover (line 232). _checkPermissions (lines 315-365) compares every recovered address with validatorStorage[_smartAccount].userAdmin (line 328), .cosigner (line 331) and sessionKeyExists[signer] (line 334): a normal call needs the cosigner and a session key (line 364), and the rotate and session-key selectors need the admin, or the cosigner with a session key (lines 343-359). onInstall writes those keys for each installing account (lines 124-135). rotateCosignerWithCosigner (lines 435-458) writes a new cosigner at once, rotateCosignerWithAdmin (lines 418-433) starts a 24-hour rotation (lines 402-413), rotateAdmin (lines 509-518) writes a new admin, and addSessionKeyWithAdmin, addSessionKeyWithCosignerAndSessionKey and removeSessionKeyWithSessionKeyAndCosigner change session keys. isValidSignatureWithSender returns ERC1271_INVALID (line 526), so a signer with code is never asked through ERC-1271. A recovery that yields no address is an error and ECDSA.recover reverts on it (ECDSA.sol lines 142-147 and 163-172), so the user operation's validation reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isValidSignatureWithSender returns ERC1271_INVALID (line 526) and validateUserOp recovers with ECDSA only (line 232).
- Ruled out: a direct call by the key holder: the setters are onlyInitialized on msg.sender (lines 99-103), so a key's own address cannot call them; they run only when the smart account calls the validator, which it may do through any of its validators.
- Ruled out: the path being closed: isRageQuit is true for the account read, but only onInstall reads it (lines 113-115); rotatingCosignerUntil and newCosigner are zero, so no rotation is pending.
- Ruled out: this address being unused: smart accounts call it directly; isInitialized is true at the block for the account read and its keys are set.
- Ruled out: the study's replay of 0xa6b8…: it succeeds under the change alone and fails only with real code at a signer, but the transaction carries a second user operation from an account this validator does not serve at that block, so the failing check is not proven to be this one; the card rests on source.
- Ruled out: a second key standing by for the account read: one key holds all three roles there, so no other key in this validator can approve for it once that key moves to real code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
