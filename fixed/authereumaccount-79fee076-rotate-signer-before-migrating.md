---
id: authereumaccount-79fee076-rotate-signer-before-migrating
format: 2
title: AuthereumAccount auth key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: The signer is recovered and must be a stored auth key; addAuthKey and removeAuthKey carry a guard.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  name: AuthereumAccount
  code: verified
  code_url: https://etherscan.io/address/0x79fee076b1bcd4054dff0b4364c26899492198dc#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 1552
  has: contract AuthereumAccount is
  says: the contract is declared AuthereumAccount
  for:
  - name
  - what
- id: sig-header
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 1421
  has: function _validateAuthKeyMetaTransactionSigs(
  says: the function that validates auth key meta-transaction signatures is declared here
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 1428
  has: address _authKey = _transactionMessageHash.recover(_transactionMessageHashSignature);
  says: the signer is recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-require
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 1429
  has: 'require(_isValidAuthKey(_authKey), "AKMTA: Auth key is invalid");'
  says: the recovered address must be a valid auth key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 219
  has: return ecrecover(hash, v, r, s);
  says: the library's recover returns ecrecover of the hash and signature parts
  for:
  - notes
- id: add-key
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 917
  has: function addAuthKey(address _authKey) external onlyAuthKeySenderOrSelf {
  says: addAuthKey is declared with the onlyAuthKeySenderOrSelf guard
  for:
  - evidence-2
  - justification
- id: remove-key
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 926
  has: function removeAuthKey(address _authKey) external onlyAuthKeySenderOrSelf {
  says: removeAuthKey is declared with the onlyAuthKeySenderOrSelf guard
  for:
  - evidence-2
  - justification
- id: guard
  source: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  file: AuthereumAccount.sol
  line: 894
  has: 'require(_isValidAuthKey(msg.sender) || msg.sender == address(this), "BA: Auth key or self is invalid");'
  says: the guard requires the caller to be a valid auth key or the account itself
  for:
  - evidence-2
- id: init-version
  call: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  fn: lastInitializedVersion()(uint256)
  is: 1
  says: lastInitializedVersion reads 1
  for:
  - what
- id: num-keys
  call: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  fn: numAuthKeys()(uint256)
  is: 1
  says: numAuthKeys reads 1
  for:
  - what
- id: nonce
  call: '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  fn: nonce()(uint256)
  is: 0
  says: nonce reads 0
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79fee076b1bcd4054dff0b4364c26899492198dc'
  is: 0
  says: its ETH balance reads 0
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
- who: r-0x79fee076, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is recovered and must be a stored auth key; addAuthKey and removeAuthKey
    carry a guard. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence of What happens, Evidence and justification is backed by a source or call check that returned it; open questions (key holder, rotation reach) are stated, so the candidate states what it reads and leaves the rest open."
  claims: "2ab1787713932c31926d5ede1569a9d8cc6d87d9ad49d056043f5f3660260e24"
related: []
---

## What happens

AuthereumAccount recovers the signer of a meta-transaction and requires it to be an auth key. It reads as initialized with one auth key, a nonce of 0 and an ETH balance of 0.

## Evidence

- [_validateAuthKeyMetaTransactionSigs](https://etherscan.io/address/0x79fee076b1bcd4054dff0b4364c26899492198dc#code) recovers the signer and requires it to be an auth key.
- [addAuthKey](https://etherscan.io/address/0x79fee076b1bcd4054dff0b4364c26899492198dc#code) and removeAuthKey carry the onlyAuthKeySenderOrSelf guard.

## Reviewer notes

### Mechanism

sig-header, sig-recover and sig-require show a meta-transaction signer recovered and required to be an auth key; ecdsa-lib shows the library's recover returns ecrecover(hash, v, r, s); add-key, remove-key and guard show the two key functions carry onlyAuthKeySenderOrSelf, whose require line is read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: init-version, num-keys, nonce and eth-balance read 1, 1, 0 and 0 at the block, so an auth key is set here.

### Questions

- Who holds the stored auth key was not read.
- Whether an auth key can reach addAuthKey and removeAuthKey, and how keys are rotated in practice, was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: confirmed directly against the node that addAuthKey reverts "BA: Auth key or self is invalid" for a stranger; with exactly one stored auth key, that key can call addAuthKey/removeAuthKey for itself before migrating (the guard is self-referential by construction). Holds; who that key is stays an open, unrelated question.
