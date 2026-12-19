---
id: upgradeablestork-035b5438-rotate-signer-before-migrating
format: 2
title: Stork oracle must rotate its signing key before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner Safe can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x035b5438444f26e6aab81e91d475b7b1ac4fb22b'
  name: UpgradeableStork
  project: stork-network
  label: 'Stork: Oracle'
  code: verified
  code_url: https://etherscan.io/address/0x2b7be853694c6538dff2d69d8915d5e499816187#code
  proxy_of: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  copies: 2
  family: 725edad2985d426777be14a19536d67e
  upgradeable: 'yes'
  admin: '0x2183fcd6b7c9f7b8ce16271874074ce486e57357'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 172
impact: liveness
action: Set a new signing key with updateStorkPublicKey before the current key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/StorkVerify.sol
  line: 59
  has: return ECDSA.recover(signedMessageHash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/StorkVerify.sol
  lines:
  - 135
  - 136
  has: return signer == storkPubKey;
  says: the recovered signer must equal the key being tried
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/Stork.sol
  lines:
  - 37
  - 44
  has: return verifyStorkSignatureV1(storkPublicKey(), id, recvTime, quantizedValue, publisherMerkleRoot, valueComputeAlgHash,
    r, s, v);
  says: each stored signing address is tried, then storkPublicKey
  for:
  - evidence-1
  - what
- id: revert
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/Stork.sol
  line: 63
  has: )) revert StorkErrors.InvalidSignature();
  says: an update without a matching signature reverts
  for:
  - evidence-1
  - what
- id: stale
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/Stork.sol
  lines:
  - 114
  - 115
  has: revert StorkErrors.StaleValue();
  says: readers get StaleValue once the last update is older than the valid period
  for:
  - what
- id: period
  call: '0x035b5438444f26e6aab81e91d475b7b1ac4fb22b'
  fn: validTimePeriodSeconds()(uint256)
  is: '3600'
  says: the valid period is 3,600 seconds
  for:
  - what
- id: pubkey
  call: '0x035b5438444f26e6aab81e91d475b7b1ac4fb22b'
  fn: storkPublicKey()(address)
  is: '0x0bb53e0d5e89778dcd13c2720667d292368dd053'
  says: the current signing key
  for:
  - evidence-3
  - what
- id: list
  call: '0x035b5438444f26e6aab81e91d475b7b1ac4fb22b'
  fn: getSigningAddresses()(address[])
  is:
  - '0x0bb53e0d5e89778dcd13c2720667d292368dd053'
  says: the signing address list holds that one key
  for:
  - evidence-3
  - what
- id: keycode
  code: '0x0bb53e0d5e89778dcd13c2720667d292368dd053'
  is: empty
  says: the signing key's account has no code
  for:
  - evidence-3
- id: setpub
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/UpgradeableStork.sol
  lines:
  - 32
  - 34
  has: function updateStorkPublicKey(address storkPublicKey) public onlyOwner override {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setadd
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/UpgradeableStork.sol
  lines:
  - 36
  - 38
  has: function addSigningAddress(address signingAddress) public onlyOwner override {
  says: the owner can add a signing address
  for:
  - evidence-2
  - what
- id: owner
  call: '0x035b5438444f26e6aab81e91d475b7b1ac4fb22b'
  fn: owner()(address)
  is: '0x2183fcd6b7c9f7b8ce16271874074ce486e57357'
  says: the owner that can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x2183fcd6b7c9f7b8ce16271874074ce486e57357'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x2183fcd6b7c9f7b8ce16271874074ce486e57357'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 owners to act
  for:
  - action
  - evidence-2
- id: team
  source: '0x2b7be853694c6538dff2d69d8915d5e499816187'
  file: contracts/Stork.sol
  line: 5
  has: '@storknetwork/stork-evm-sdk'
  says: the verified source builds on Stork Network's own SDK
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-035b5438, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Stork oracle proxy (UpgradeableStork, verified): price updates are stored only with an ECDSA
    signature from the stored key 0x0bb5…d053 (no code), no ERC-1271, no unsigned path; prices go stale after 3,600
    s if it stops. The owner, a 3-of-6 Safe 1.4.1, can set a new key with updateStorkPublicKey. PQ-17, INFORMATIONAL
    (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both update paths call _isValidStorkSigner (Stork.sol 37-44, 63), which compares ECDSA-recovered signer to stored key; owner Safe can replace it (UpgradeableStork.sol 32-38); node reads match"
  claims: "703483eb7ab04761a5a23203a4ab3f1fdd2c8be5f753e037c73da4ff2a35ab44"
related: []
---

## What happens

Stork's oracle stores a price update only with an ECDSA signature from a stored signing key; one key is set. If that key's account takes real code, updates fail and prices go stale after an hour; an EIP-7702 delegation keeps working. The owner Safe can replace the key.

## Evidence

- [updateTemporalNumericValuesV1](https://etherscan.io/address/0x2b7be853694c6538dff2d69d8915d5e499816187#code) reverts unless the ECDSA-recovered signer equals a stored signing key.
- The [owner](https://etherscan.io/address/0x2183fcd6b7c9f7b8ce16271874074ce486e57357), a Safe with a threshold of 3, can set a new key with updateStorkPublicKey or addSigningAddress.
- The current [signing key](https://etherscan.io/address/0x0bb53e0d5e89778dcd13c2720667d292368dd053) has no code.

## Reviewer notes

### Mechanism

updateTemporalNumericValuesV1 and its packed twin call _isValidStorkSigner (Stork.sol lines 37-44), which tries each address of signingAddressList and then storkPublicKey. verifyStorkSignatureV1 (StorkVerify.sol lines 112-137) hashes the update with the key's address, recovers the signer with OpenZeppelin ECDSA.recover (5.1, ecrecover only) and compares it with that key. A failed match reverts InvalidSignature (Stork.sol line 63). At the block both storkPublicKey and the list hold one address, an EOA with no code. Readers calling getTemporalNumericValueV1 get StaleValue once the last update is older than validTimePeriodSeconds, 3,600 seconds. The owner (Ownable2Step, a Safe 1.4.1 with threshold 3, no pending owner) can call updateStorkPublicKey, addSigningAddress and removeSigningAddress, and can upgrade the UUPS implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signing key with code: verifyStorkSignatureV1 only compares the recovered address (StorkVerify.sol lines 112-137).
- Ruled out: a direct path that stores prices without a signature: updateLatestValueIfNecessary is internal and is reached only from the two signed update functions.
- Ruled out: a key nobody can replace: the owner is a live Safe with threshold 3, renounceOwnership is disabled, and pendingOwner is zero.
- Ruled out: verifyPublisherSignaturesV1 is a pure view that stores nothing.
- Ruled out: the separate sender-gas-limits row on this proxy is its own issue and is not folded in here.
- Ruled out: one other address runs this code; this card covers only this proxy's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
