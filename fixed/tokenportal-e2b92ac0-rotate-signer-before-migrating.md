---
id: tokenportal-e2b92ac0-rotate-signer-before-migrating
format: 2
title: Bridge deposit approvals fail if their signer accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer key's account takes real code; the owner can replace both keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  name: TokenPortal
  code: verified
  code_url: https://etherscan.io/address/0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1df665c97655b3d35a903788661b9144930258af'
value:
  usd: 740
  whose: users
  basis: held
activity:
  txs_90d: 48
impact: liveness
action: Replace a signer key with updateAttestationConfig before its holder moves that account to real code.
evidence_level: source
checks:
- id: aztec
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  line: 40
  has: Manages L1/L2 token transfers between Ethereum and Aztec
  says: the contract bridges tokens between Ethereum and Aztec
  for:
  - what
- id: usdc
  call: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the bridged token is USDC
  for:
  - what
- id: dep1
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  line: 175
  has: _validateAttestations(_msgSender(), _amount, _cleanHands, _passport);
  says: depositToAztecPublic checks the attestations
  for:
  - what
- id: dep2
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  line: 204
  has: _validateAttestations(_depositor, _amount, _cleanHands, _passport);
  says: depositToAztecPublicFor checks the attestations
  for:
  - what
- id: dep3
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  line: 230
  has: _validateAttestations(_msgSender(), _amount, _cleanHands, _passport);
  says: depositToAztecPrivate checks the attestations
  for:
  - what
- id: dep4
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  line: 257
  has: _validateAttestations(_depositor, _amount, _cleanHands, _passport);
  says: depositToAztecPrivateFor checks the attestations
  for:
  - what
- id: validate
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  lines:
  - 395
  - 406
  has: revert InvalidPassportSignature();
  says: without a valid clean-hands signature, a deposit reverts unless the passport signature matches
  for:
  - evidence-1
  - what
- id: rec-clean
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  lines:
  - 429
  - 431
  has: return recovered == humanIdAttester;
  says: the clean-hands signature is recovered with ECDSA and compared with the stored attester
  for:
  - evidence-1
  - justification
  - what
- id: rec-passport
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  lines:
  - 453
  - 455
  has: return recovered == passportSigner;
  says: the passport signature is recovered with ECDSA and compared with the stored passport signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  lines:
  - 334
  - 342
  has: function updateAttestationConfig(address _attester, uint256 _circuitId, uint256 _actionId, address _signer)
    external onlyOwner {
  says: the owner replaces both the attester and the passport signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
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
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x1df665c97655b3d35a903788661b9144930258af'
  min: 36
  says: the owner has sent transactions
  for:
  - justification
- id: attester
  call: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  fn: humanIdAttester()(address)
  is: '0x848ca7bd8b9b25fc0156def9380ffb9a7916686d'
  says: the stored clean-hands attester
  for:
  - what
- id: signer
  call: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  fn: passportSigner()(address)
  is: '0x4b0aa2d64801e9f4170c0e6556f253cdb9fa361f'
  says: the stored passport signer
  for:
  - what
- id: attester-code
  code: '0x848ca7bd8b9b25fc0156def9380ffb9a7916686d'
  is: empty
  says: the attester's account has no code today
  for:
  - justification
- id: signer-code
  code: '0x4b0aa2d64801e9f4170c0e6556f253cdb9fa361f'
  is: empty
  says: the passport signer's account has no code today
  for:
  - justification
- id: paused
  call: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-2
- id: active
  call: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  fn: depositsActive()(bool)
  is: 'true'
  says: deposits are open
  for:
  - evidence-2
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  is: '739823769'
  says: the portal holds 739.82 USDC
  for:
  - whose
- id: fees
  call: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  fn: collectedFees()(uint256)
  is: '5477463'
  says: 5.48 USDC of it are the operator's collected fees
  for:
  - whose
- id: pull
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  line: 184
  has: underlying.safeTransferFrom(_msgSender(), address(this), _amount);
  says: deposits pull users' USDC into the portal
  for:
  - whose
- id: payout
  source: '0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3'
  file: src/TokenPortal.sol
  line: 300
  has: underlying.safeTransfer(_recipient, amountAfterFee);
  says: withdrawals pay users out of the portal's balance
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2b92ac0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aztec''s TokenPortal for USDC (verified): every deposit needs an ECDSA signature from one of
    two stored keys, the clean-hands attester or the passport signer; a failed clean-hands signature falls back
    to the passport one, and withdrawals need neither. A key whose account takes real code stops counting, and the
    owner (an account with no code) can replace both with updateAttestationConfig first: a migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL, impact liveness. In use: 48 transactions in 90 days. The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateAttestations (src/TokenPortal.sol:375-411) requires an ECDSA signature by humanIdAttester or passportSigner; owner EOA replaces both via updateAttestationConfig (:334)"
  claims: "00a07439b0de5ca475f298e9841b3ecaa9279e736d4c6b480e3db0086466c5da"
related: []
---

## What happens

This portal bridges USDC to Aztec, and every deposit needs a signature from one of two stored ECDSA keys: a clean-hands attester or a passport signer. If either key's account takes real code, its approvals stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_validateAttestations](https://etherscan.io/address/0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3#code) reverts a deposit unless the clean-hands attester or the passport signer signed it, each recovered with ECDSA.
- [updateAttestationConfig](https://etherscan.io/address/0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3#code) lets the owner, an account without code, replace both keys; deposits are open at this block.

## Reviewer notes

### Mechanism

All four deposit functions (depositToAztecPublic, depositToAztecPublicFor, depositToAztecPrivate, depositToAztecPrivateFor; lines 175, 204, 230, 257) call _validateAttestations (lines 375-411). It first tries a clean-hands signature: _verifyCleanHandsSignatureFor (lines 420-432) recovers it with OpenZeppelin ECDSA.recover and compares with the stored humanIdAttester. If that is absent or does not match, it falls back to the passport signature: _verifyPassportSignatureFor (lines 442-456) recovers it and compares with the stored passportSigner; no match reverts InvalidPassportSignature. Under EIP-8151 a signer whose account has real code recovers to nothing, so its path fails; the other path still works for users who hold that attestation. updateAttestationConfig (lines 334-342, onlyOwner) replaces both keys; the owner is an account without code that has sent 36 transactions. At the block both signers are accounts without code, the contract is not paused and deposits are active. Withdrawals (lines 274-301) consume an Aztec outbox message and need neither signature. The contract holds 739.82 USDC, of which 5.48 USDC are collected fees; the rest backs users' bridged deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the two verify functions (lines 420-456) only compare the ECDSA-recovered address.
- Ruled out: the depositor's own signature: the depositor is the caller or is named by a trusted forwarder (lines 202, 255); no depositor signature is checked, so a depositor with code is not affected.
- Ruled out: a break with nobody migrating: the recovery goes through OpenZeppelin ECDSA with no fixed gas; the dossier lists no replays and no fixed gas amount.
- Ruled out: a closed path: paused() is false and depositsActive() is true at the block; 48 calls in the 90 days before it.
- Ruled out: withdrawals: they rest on the Aztec outbox proof (line 298), not on these keys.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
