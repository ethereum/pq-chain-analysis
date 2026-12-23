---
id: wnftv2envelop721-bec46b7e-rotate-signer-before-migrating
format: 2
title: Signed calls stop if the wallet's signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the owner can replace the trusted
  signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbec46b7e7cfc6eb141159c8e59601464e9b0433c'
  name: WNFTV2Envelop721
  code: verified
  code_url: https://etherscan.io/address/0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab#code
  proxy_of: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer with setSignerStatus, and move the token to a new owner, before that account takes real
  code.
evidence_level: source
checks:
- id: name
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  line: 16
  has: contract WNFTV2Envelop721 is
  says: the implementation's contract is named WNFTV2Envelop721
  for:
  - name
- id: clone
  bytecode: '0xbec46b7e7cfc6eb141159c8e59601464e9b0433c'
  has: 04c65a388a50f3cdeea00bcb79b42e173b93a8ab
  says: the code of this address is a clone that holds the implementation's address
  for:
  - notes
- id: entry
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 252
  - 261
  has: _isValidSigner(_target, _value, _data, _signature);
  says: executeEncodedTxBySignature checks the signature with _isValidSigner and then runs the call
  for:
  - what
- id: recover
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  line: 408
  has: ECDSA.tryRecover(
  says: the signed path recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: status
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  line: 400
  has: return $.trustedSigners[_signer] || _signer == ownerOf(TOKEN_ID);
  says: a signer counts if trusted or if it owns the token
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 268
  - 273
  has: function setSignerStatus(address _address, bool _status) external onlyWnftOwner
  says: setSignerStatus changes a trusted signer and is guarded by onlyWnftOwner
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/Singleton721.sol
  lines:
  - 102
  - 108
  has: currOwner == _sender || isApprovedForAll(currOwner, _sender) || getApproved(TOKEN_ID) == _sender
  says: onlyWnftOwner accepts the token's owner, its operator or its approved account
  for:
  - action
  - evidence-2
- id: twin
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 222
  - 229
  has: onlyWnftOwner
  says: executeEncodedTx runs a call for the token's owner with no signature
  for:
  - notes
- id: lockrule
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 351
  - 357
  has: require(_locksArray[i].param <= block.timestamp, "TimeLock error");
  says: a time lock needs its time to be at or before the block time
  for:
  - notes
- id: lockcount
  storage: '0xbec46b7e7cfc6eb141159c8e59601464e9b0433c'
  slot: '0x058a45f5aef3b02ebbc5c42b328f21f7cf8b0c85eb30c8af8e306a9c50c48106'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the lock list has one entry
  for:
  - notes
- id: lockparam
  storage: '0xbec46b7e7cfc6eb141159c8e59601464e9b0433c'
  slot: '0xb1a4a601839b4033d379509e284e21693e526cd38db9028294c08055c0d87f6f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the entry's time reads 0
  for:
  - notes
- id: owner
  call: '0xbec46b7e7cfc6eb141159c8e59601464e9b0433c'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x88Bd8864e90e851BaB14E9c22b3a342AF6e43CE8'
  says: token 1 is owned by this account
  for:
  - what
- id: ownercode
  code: '0x88bd8864e90e851bab14e9c22b3a342af6e43ce8'
  is: empty
  says: the owner has no code
  for:
  - what
- id: ownernonce
  nonce: '0x88bd8864e90e851bab14e9c22b3a342af6e43ce8'
  is: 14
  says: the owner has sent 14 transactions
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
- who: r-0xbec46b7e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless a signer moves its account to real code, and the owner
    can replace the trusted signers first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: ECDSA.tryRecover (WNFTV2Envelop721.sol:408), signer = trusted or ownerOf(1) (:400), setSignerStatus onlyWnftOwner (:268), owner EOA nonce 14, lock list open."
  claims: "8a03c5b239b11b92a849dcf646eb665a7e4e98815dfaaa8ecc8b86af788efa2b"
related: []
---

## What happens

executeEncodedTxBySignature recovers the signer with ECDSA and accepts a trusted signer or the owner of token 1. The owner reads as an account with no code that has sent 14 transactions. An owner whose account takes real code can no longer sign for this path.

## Evidence

- [ECDSA.tryRecover](https://etherscan.io/address/0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab#code) recovers the signer, which must be a trusted signer or the token's owner.
- [setSignerStatus](https://etherscan.io/address/0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab#code) lets the token's owner, or an approved account, change the trusted signers.

## Reviewer notes

### Mechanism

clone: the code of this address is a clone naming the implementation. entry: executeEncodedTxBySignature requires ifUnlocked, then _isValidSigner. recover: ECDSA.tryRecover over the digest. status: the recovered address passes if trusted or equal to the token owner. setter and guard: setSignerStatus is onlyWnftOwner, which accepts the owner, an operator or the approved account. ownerof, ownercode, ownernonce: the owner read through this address. lockcount and lockparam: the lock list has one entry whose time reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: twin: executeEncodedTx does the same act for the token's owner without a signature (twin).
- Ruled out: unlocked: the lock list has one entry (lockcount) whose time reads 0 (lockparam), and the guard requires the time to be at or before the block (lockrule).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
