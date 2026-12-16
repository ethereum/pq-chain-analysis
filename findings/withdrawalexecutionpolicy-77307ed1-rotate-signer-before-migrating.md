---
id: withdrawalexecutionpolicy-77307ed1-rotate-signer-before-migrating
format: 2
title: Aave withdrawal fee signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a fee signer moves to real code, and role holders can add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77307ed1a26d1e86433059e443c1256147e2bc62'
  name: WithdrawalExecutionPolicy
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x36d7c2eecd6c1cef55913aaecb37de58443e2063#code
  proxy_of: '0x36d7c2eecd6c1cef55913aaecb37de58443e2063'
  copies: 1
  upgradeable: 'yes'
  admin: '0x042f16fd1af829ecb3b3c946063d3ffb15e03d51'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new fee signer with addSigner and remove the old one before moving a signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x36d7c2eecd6c1cef55913aaecb37de58443e2063'
  file: src/policies/WithdrawalExecutionPolicy.sol
  line: 415
  has: return ECDSA.recover(_hashTypedDataV4(structHash), signedFee.signature);
  says: the fee signature is recovered with ECDSA over an EIP-712 hash
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x36d7c2eecd6c1cef55913aaecb37de58443e2063'
  file: src/policies/WithdrawalExecutionPolicy.sol
  line: 392
  has: require($storage().isSigner[signer], InvalidSignature());
  says: the recovered address must be a whitelisted signer
  for:
  - evidence-1
  - what
- id: cap
  source: '0x36d7c2eecd6c1cef55913aaecb37de58443e2063'
  file: src/policies/WithdrawalExecutionPolicy.sol
  lines:
  - 366
  - 367
  has: if (personalFeeAmountRay < feeAmountToChargeRay) {
  says: the signed personal fee is used only when it is below the asset's capped fee
  for:
  - what
- id: ecrevert
  source: '0x36d7c2eecd6c1cef55913aaecb37de58443e2063'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - what
- id: setter
  source: '0x36d7c2eecd6c1cef55913aaecb37de58443e2063'
  file: src/policies/WithdrawalExecutionPolicy.sol
  lines:
  - 287
  - 295
  has: function removeSigner(address signer) external restricted {
  says: addSigner and removeSigner, restricted by the access manager, add and remove signers
  for:
  - action
  - evidence-2
  - justification
- id: authority
  call: '0x77307ed1a26d1e86433059e443c1256147e2bc62'
  fn: authority()(address)
  is: '0x0cA5A1F7F75C3F3294769C2B87a01E512e5e920B'
  says: the proxy's access manager
  for:
  - evidence-2
- id: cancall1
  call: '0x0ca5a1f7f75c3f3294769c2b87a01e512e5e920b'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x3641e760fcb45ccc6ef1f8a40f9c6048e719c6a5'
  - '0x77307ed1a26d1e86433059e443c1256147e2bc62'
  - '0xeb12d61e'
  is:
  - false
  - 3600
  says: 0x3641e760... may call addSigner after a 3,600-second delay
  for:
  - action
  - evidence-2
  - justification
- id: cancall2
  call: '0x0ca5a1f7f75c3f3294769c2b87a01e512e5e920b'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x1ed5a8f85b4381f7ef151890aeed6fd3dcd32093'
  - '0x77307ed1a26d1e86433059e443c1256147e2bc62'
  - '0x0e316ab7'
  is:
  - true
  - 0
  says: 0x1ed5a8f8... may call removeSigner at once
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x77307ed1a26d1e86433059e443c1256147e2bc62'
  fn: isSigner(address)(bool)
  args:
  - '0x037a5b223b89222a422cfa95ee935335ab0755ac'
  is: true
  says: 0x037a5b22... is a whitelisted signer at the block
  for:
  - evidence-3
- id: signercode
  code: '0x037a5b223b89222a422cfa95ee935335ab0755ac'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-3
- id: addtx
  tx: '0xb6b9a378348a7fb8ccdfe4b4be55d9dca5d21d76d0a2a880028893715ae2f3f7'
  to: '0x77307ed1a26d1e86433059e443c1256147e2bc62'
  ok: true
  says: the call to addSigner succeeded
  for:
  - evidence-3
- id: addlog
  logs: '0x77307ed1a26d1e86433059e443c1256147e2bc62'
  topic: '0xfc4acb499491cd850a8a21ab98c7f128850c0f0e5f1a875a62b7fa055c2ecf19'
  from: 25211744
  to: 25211744
  topics:
  - '0x000000000000000000000000037a5b223b89222a422cfa95ee935335ab0755ac'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  count: 1
  says: SignerSet whitelisted 0x037a5b22... in that block
  for:
  - evidence-3
- id: author
  source: '0x36d7c2eecd6c1cef55913aaecb37de58443e2063'
  file: src/policies/WithdrawalExecutionPolicy.sol
  line: 20
  has: /// @author Aave Labs
  says: the verified source names Aave Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-77307ed1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Aave WithdrawalExecutionPolicy proxy signed fees need a whitelisted signer; access-manager
    role holders can remove and add signers. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "1dc6c5bfb655e35328f942b88b20e451b19c7d5cdf7f671182bf2288b8148bbd"
related: []
---

## What happens

This policy lets a whitelisted signer give a user a lower withdrawal fee by an ECDSA signature, capped at the asset's fee. If that signer's account takes real code, its signatures stop recovering and its signed fees fail; an EIP-7702 delegation keeps working.

## Evidence

- [_recoverSigner](https://etherscan.io/address/0x36d7c2eecd6c1cef55913aaecb37de58443e2063#code) recovers the fee signature with ECDSA; the recovered address must be a whitelisted signer.
- [addSigner and removeSigner](https://etherscan.io/address/0x36d7c2eecd6c1cef55913aaecb37de58443e2063#code) replace a signer; two role holders can remove one at once and add one after an hour.
- [This transaction](https://etherscan.io/tx/0xb6b9a378348a7fb8ccdfe4b4be55d9dca5d21d76d0a2a880028893715ae2f3f7) whitelisted the signer 0x037a5b22…, an account without code that is still a signer at this block.

## Reviewer notes

### Mechanism

applyWithdrawalExecutionPolicy (only the immutable applier) and previewWithdrawalExecutionPolicy call _previewWithdrawalExecutionPolicy, which, when policyData is present, calls _verifySignedFee (lines 382-396): deadline check, _recoverSigner (line 415, OpenZeppelin ECDSA.recover over an EIP-712 hash), require isSigner[signer] (line 392), require nonce unused (line 393). The signed personal fee replaces the asset's bp fee only when lower (lines 366-367). ECDSA.recover calls ecrecover (ECDSA.sol line 148) and reverts on a zero address (line 173), so under EIP-8151 a signer with real code makes the signed intent revert. addSigner and removeSigner (lines 287-295) are restricted by the access manager 0x0cA5A1F7F75C3F3294769C2B87a01E512e5e920B, which the proxy's authority() returns. canCall at the block: 0x3641e760... and 0x1ed5a8f8... may call addSigner after a 3,600-second delay and removeSigner at once. The SignerSet log at block 25,211,744 added 0x037a5b22..., which isSigner still returns true for; it has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recoverSigner uses ECDSA.recover only (line 415) and the library calls ecrecover (ECDSA.sol line 148).
- Ruled out: a signature another party already relied on (rated PQ-15): the fee signature is checked in the same call that applies it, and a signer can cancel an unused nonce with invalidateNonce (lines 301-306).
- Ruled out: unused implementation: this is the proxy in use; its authority() is set and it has a whitelisted signer at the block.
- Ruled out: a failure with nobody migrating: ECDSA.recover uses the ecrecover built-in with all gas, no fixed gas amount; the dossier lists no replays for this new row.
- Ruled out: other signers added after block 25,231,695 were not searched; the card names only the one the log and isSigner show.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
