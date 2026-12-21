---
id: claims-4234bee9-rotate-signer-before-migrating
format: 2
title: 'Claims: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed purchases are closed, as no round read is enabled. If one is enabled, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  name: Claims
  code: verified
  code_url: https://etherscan.io/address/0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  file: contracts/Claims.sol
  line: 297
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  file: contracts/Claims.sol
  line: 271
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  fn: signerWallet()(address)
  is: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  says: The signer it keeps in storage is 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: round-condition
  source: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  file: contracts/Claims.sol
  lines:
  - 284
  - 286
  has: if (!isEnabled[round]) {
  says: purchaseWithClaim, the only caller of _verifyMessage, first needs its round enabled (line 194)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: purchase-gate
  source: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  file: contracts/Claims.sol
  line: 194
  has: _checkRoundAndTime(round);
  says: purchaseWithClaim checks the round before the signature
  for:
  - evidence-1
  - notes
- id: round-1-disabled
  call: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  fn: isEnabled(uint32)(bool)
  args:
  - 1
  is: false
  says: Round 1, the presale's only round, is not enabled
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-0-disabled
  call: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  fn: isEnabled(uint32)(bool)
  args:
  - 0
  is: false
  says: Round 0 is not enabled either
  for:
  - notes
- id: presale-rounds
  call: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  fn: getRoundCount()(uint32)
  is: 1
  says: The presale the contract points to has one round
  for:
  - notes
- id: presale-address
  call: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  fn: presale()(address)
  is: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  says: The presale contract in use
  for:
  - notes
- id: enable-setter
  source: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  file: contracts/Claims.sol
  line: 134
  has: function enableClaims(uint32 round, bool status) external onlyRole(COMMISSIONS_MANAGER)
  says: A commissions manager can enable a round
  for:
  - what
  - action
  - evidence-2
  - notes
- id: manager
  call: '0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x28d695c7dfc0dc20c36b38cc22e861d8a3c0da73ef3975e85a4bf12193642a5c'
  - '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
  is: true
  says: 0xf414…c1d1 holds the commissions manager role
  for:
  - what
  - evidence-3
  - notes
- id: manager-code
  code: '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
  is: empty
  says: The manager is an account without code
  for:
  - evidence-3
  - notes
- id: manager-live
  nonce: '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
  min: 1
  says: The manager has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyMessage (Claims.sol:297) compares an ECDSA recovery with stored signerWallet (0x3088\u202616eb, no code); no 1271 selector; changeSigner (line 271, ADMIN_ROLE) replaces the key."
  claims: "683c6bfa5c4c2ac5c9f1e56f8f6a38ebc5534f32af0d7b3ecb67d19ee2539e98"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseWithClaim needs isEnabled[round] (l.194/285), false for rounds 0-40; manager 0xf414 (no code) can enableClaims; ECDSA vs stored signer l.297, no 1271; changeSigner l.271"
  claims: "fc0364fea3a80d8cab58bf25040c4dd777a6a83c3da33151d290e93cf7ab7886"
related: []
---

## What happens

Claims' signed purchase is closed: its round must be enabled, and the presale's only round is not. A commissions manager can enable a round; then purchases need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. changeSigner replaces it.

## Evidence

- [purchaseWithClaim](https://etherscan.io/address/0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b#code) runs only in an enabled round, then recovers the signature with ECDSA against the stored signer.
- [changeSigner and enableClaims](https://etherscan.io/address/0x4234bee9980f0d1a5d9c54329e6f08c47b24ec1b#code) replace the signer and enable a round; only role holders can call them.
- Round 1 is not enabled; the commissions manager is [0xf414…c1d1](https://etherscan.io/address/0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/Claims.sol, line 296) recovers a signer on line 297 and tests it on line 297 against the signer it keeps in storage (signerWallet() returns 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Claims.sol, line 271) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: purchaseWithClaim (line 194) needs isEnabled[round] (line 285), and isEnabled is false for round 1, the only round of the presale in use (getRoundCount() is 1), and for every round 0 to 40 read; the keys of that mapping cannot be listed from state. 0xf414…c1d1 holds the commissions manager and admin roles, has no code and has sent transactions; it can enable a round with enableClaims (line 134), so the path is not closed for good. The stored signer 0x3088…16eb has no code.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no round read is enabled and that the commissions manager can enable one; migration notice and rating stand.
