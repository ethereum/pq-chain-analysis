---
id: tokenportal-477a911f-rotate-signer-before-migrating
format: 2
title: Deposits stop if the portal's attestation signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an attestation signer moves to real code; the owner can replace both keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  name: TokenPortal
  code: verified
  code_url: https://etherscan.io/address/0x477a911f76c44a5d3e5e692c59945263f61426c4#code
  copies: 2
  family: f9d078938e6c9455dc0f725266c38f1f
  upgradeable: 'no'
  admin: '0x1df665c97655b3d35a903788661b9144930258af'
value:
  usd: 36
  whose: mixed
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace humanIdAttester or passportSigner with updateAttestationConfig before that key's account moves to
  real code.
evidence_level: source
checks:
- id: validate
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: src/TokenPortal.sol
  line: 179
  has: _validateAttestations(_msgSender(), _amount, _cleanHands, _passport);
  says: a deposit first validates an attestation for the depositor
  for:
  - what
- id: fallback
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: src/TokenPortal.sol
  lines:
  - 406
  - 407
  has: if (_passport.signature.length == 0) revert InvalidVerification();
  says: without a matching clean-hands signature the passport signature is required
  for:
  - what
- id: rec-ch
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: src/TokenPortal.sol
  lines:
  - 448
  - 450
  has: return recovered == humanIdAttester;
  says: the clean-hands attestation is recovered with ECDSA and compared with the stored humanIdAttester
  for:
  - evidence-1
  - justification
  - what
- id: rec-pp
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: src/TokenPortal.sol
  lines:
  - 472
  - 474
  has: return recovered == passportSigner;
  says: the passport attestation is recovered with ECDSA and compared with the stored passportSigner
  for:
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is reported as an invalid signature
  for:
  - what
- id: oz-throw
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: rotate
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: src/TokenPortal.sol
  lines:
  - 344
  - 350
  has: function updateAttestationConfig(address _attester, uint256 _circuitId, uint256 _actionId, address _signer)
    external onlyOwner {
  says: the owner replaces humanIdAttester and passportSigner
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  file: src/TokenPortal.sol
  lines:
  - 308
  - 310
  has: outbox.consume(message, _epoch, _numCheckpointsInEpoch, _leafIndex, _path);
  says: withdraw pays a recipient from the portal's tokens against an Aztec outbox message, with no signature
  for:
  - what
  - whose
- id: owner
  call: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  fn: owner()(address)
  is: '0x1df665c97655b3d35a903788661b9144930258af'
  says: the owner that can replace the keys
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x1df665c97655b3d35a903788661b9144930258af'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x1df665c97655b3d35a903788661b9144930258af'
  min: 36
  says: the owner has sent transactions, so it is live
  for:
  - notes
- id: attester
  call: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  fn: humanIdAttester()(address)
  is: '0x848ca7bd8b9b25fc0156def9380ffb9a7916686d'
  says: the stored clean-hands attester
  for:
  - evidence-1
- id: signer
  call: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  fn: passportSigner()(address)
  is: '0x4b0aa2d64801e9f4170c0e6556f253cdb9fa361f'
  says: the stored passport signer
  for:
  - evidence-1
- id: attester-code
  code: '0x848ca7bd8b9b25fc0156def9380ffb9a7916686d'
  is: empty
  says: the attester's account has no code today
  for:
  - notes
- id: signer-code
  code: '0x4b0aa2d64801e9f4170c0e6556f253cdb9fa361f'
  is: empty
  says: the passport signer's account has no code today
  for:
  - notes
- id: active
  call: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  fn: depositsActive()(bool)
  is: 'true'
  says: deposits are open
  for:
  - evidence-2
- id: paused
  call: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  fn: paused()(bool)
  is: 'false'
  says: the portal is not paused
  for:
  - evidence-2
- id: underlying
  call: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  fn: underlying()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the portal's token is WETH
  for:
  - whose
- id: bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  is: '19800000000000000'
  says: the portal holds 0.0198 WETH
  for:
  - whose
- id: fees
  call: '0x477a911f76c44a5d3e5e692c59945263f61426c4'
  fn: collectedFees()(uint256)
  is: '99000000000000'
  says: 0.000099 WETH of it is collected fees for the operator; the rest backs users' deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-477a911f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenPortal (verified): every deposit function requires an ECDSA attestation from a stored key
    (humanIdAttester or passportSigner) through OpenZeppelin ECDSA.recover, which reverts on an empty recovery;
    no ERC-1271 path; withdraw takes no signature. Both keys have no code at the block; the live owner replaces
    them with updateAttestationConfig. A key that takes real code stops deposits until replaced: PQ-17, INFORMATIONAL
    (was LOW), liveness. The old note''s committee mechanism was wrong and is not used. The family''s replay ran
    on a copy and is not cited. Who holds the two keys is not established, so the action is the owner''s. Refuter
    agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deposits recover attestations with ECDSA.recover against humanIdAttester or passportSigner (TokenPortal.sol:448-474); the owner, a live EOA, can replace both via updateAttestationConfig (344)"
  claims: "088a8141c5f793e24fb6ec816e57abd6052463ffaf37a08fb3bcabf3fed2d893"
related: []
---

## What happens

This portal takes deposits for Aztec only with an ECDSA attestation from one of two stored keys. Under the change, a signature from a key whose account has real code makes the deposit revert; an EIP-7702 delegation keeps working. Withdrawals need no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x477a911f76c44a5d3e5e692c59945263f61426c4#code) recovers each attestation with ECDSA and compares it with humanIdAttester or passportSigner.
- The [owner](https://etherscan.io/address/0x1df665c97655b3d35a903788661b9144930258af) can replace both keys with updateAttestationConfig; deposits are open and the portal is not paused.

## Reviewer notes

### Mechanism

The four deposit functions call _validateAttestations (lines 385-422). If a clean-hands signature is given, _verifyCleanHandsSignatureFor (434-451) recovers it with OpenZeppelin ECDSA.recover and compares it with humanIdAttester; otherwise, or if that does not match, _verifyPassportSignatureFor (461-475) recovers the passport signature and compares it with passportSigner, else the deposit reverts. ECDSA.recover reverts when ecrecover returns zero, so under EIP-8151 a signature from a key whose account has real code reverts the whole deposit rather than falling back. updateAttestationConfig (344-352, onlyOwner) replaces both keys. The owner is an account without code that has sent 36 transactions. withdraw (284-311) checks no signature: it consumes an Aztec outbox message. At the block deposits are active, the portal is not paused, humanIdAttester and passportSigner are the two addresses the study's window recovered, and both have no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an attester with code: the two verify functions only compare the ECDSA result (lines 448-450, 472-474).
- Ruled out: a direct path without a signature: every deposit function calls _validateAttestations, and a deposit with neither signature reverts (line 407).
- Ruled out: a closed path: depositsActive is true and paused is false at the block; the owner is a live account without code.
- Ruled out: a rated issue: the dossier's only replay is a transaction to the copy 0x6c34d66633ffc36be2dfddc7b0c652fbb305e74c; it succeeds under EIP-8151 alone and fails only with code at the signer, which is this notice, not a break by itself. It is not cited here because it does not reach this address.
- Ruled out: signature-rechecked: the attestation is checked in the same call that uses it; nothing is delivered against it beforehand.
- Ruled out: the old note's Aztec committee mechanism: this code checks no committee; it checks two stored attester keys.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
