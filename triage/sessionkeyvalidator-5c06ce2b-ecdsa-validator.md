---
id: sessionkeyvalidator-5c06ce2b-ecdsa-validator
format: 2
title: Session-key validator lets a quantum attacker act for Kernel accounts
status: candidate
severity: MEDIUM
justification: Session keys are ECDSA keys approved per account; the account can disable or replace them.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5"
  name: "SessionKeyValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ship a post-quantum session-key validator so Kernel accounts can disable these ECDSA sessions and move over.
evidence_level: source
checks:
- id: peraccount
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  line: 18
  has: mapping(address sessionKey => mapping(address kernel => SessionData)) public sessionData;
  says: each account stores its session keys and their limits separately
  for:
  - evidence-3
  - what
  - whose
- id: enable
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 21
  - 30
  has: sessionData[sessionKey][msg.sender] = SessionData(merkleRoot, validAfter, validUntil, paymaster, nonce);
  says: enable stores a session key and its limits for the calling account
  for:
  - action
  - evidence-2
  - what
  - whose
- id: verifyhash
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  line: 104
  has: if (_sessionKey != ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), signature)) {
  says: a sudo session key's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: validateuserop
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 138
  - 153
  has: return _verifyUserOpHash(sessionKey, session.validAfter, session.validUntil);
  says: a session with no permission root uses the ECDSA session key directly
  for:
  - evidence-1
  - what
- id: disable
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 38
  - 50
  has: delete sessionData[sessionKey][msg.sender];
  says: disable removes a session key for the calling account
  for:
  - action
  - evidence-2
  - justification
- id: invalidate
  source: '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  file: src/validator/SessionKeyValidator.sol
  lines:
  - 32
  - 36
  has: nonces[msg.sender].invalidNonce = nonce;
  says: invalidateNonce revokes all session keys of the calling account up to a nonce
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5'
  is: '0'
  says: the module holds no ETH; the money is in the accounts that use it
  for:
  - whose
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This validator approves user operations for a Kernel account through session keys: a session key signs with ECDSA and its permissions limit what it may call. A quantum attacker who recovers a session key acts within those permissions; the account can disable the session key or replace the validator.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5#code) checks the session key's ECDSA signature over the operation hash.
- [enable and disable](https://etherscan.io/address/0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5#code) let each account set and remove its session keys.
- [sessionData](https://etherscan.io/address/0x5c06ce2b673fd5e6e56076e40dd46ab67f5a72a5#code) stores each key's limits per account and key, so an account controls its own sessions.

## Reviewer notes

### Mechanism

enable (lines 21-30) stores sessionData[sessionKey][msg.sender] with merkleRoot, validAfter, validUntil, paymaster and nonce. validateUserOp (lines 138-178) reads the session key from the signature (line 144) and, when merkleRoot is zero (line 152), calls _verifyUserOpHash, which requires _sessionKey == ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), signature) (line 104); otherwise it checks the merkle-proof permissions (lines 156-177). disable (lines 38-50) deletes a session key or invalidates nonces; invalidateNonce (lines 32-36) revokes all before a nonce. validCaller and validateSignature revert NotImplemented (lines 302-308).

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: no ModuleInstalled events for this module from block 19,000,000 to 26,600,000; Kernel v2 accounts use session-key validators without emitting that event, so the survey gives no install count.
- Ruled out: proxy: the address is not a proxy; the card covers this address alone.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963.

### Questions

- How many Kernel v2 accounts use this session-key validator at the block? Kernel v2 accounts do not emit ModuleInstalled, so the survey could not count them.
