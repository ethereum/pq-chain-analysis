---
id: phalanxv3-51098278-rotate-signer-before-migrating
format: 2
title: Phalanx NFT mints stop if its admin signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if the signer key moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5109827877320bf5e4b2167b493ca0e914b0bf48'
  name: PhalanxV3
  code: verified
  code_url: https://etherscan.io/address/0x2c971fc337ca9c954f242150f3b4c8efce77557d#code
  proxy_of: '0x2c971fc337ca9c954f242150f3b4c8efce77557d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8d1ab978cfbb3c0d0866c5286749a0ff90ebeb3b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new admin signer with setAdminSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: mint-sig
  source: '0x2c971fc337ca9c954f242150f3b4c8efce77557d'
  file: contracts/PhalanxV3.sol
  line: 68
  has: require(_isValidSignature(digest, validationSignature), 'Invalid validation signature');
  says: mint requires a valid validation signature
  for:
  - what
- id: ecdsa
  source: '0x2c971fc337ca9c954f242150f3b4c8efce77557d'
  file: contracts/PhalanxV3.sol
  line: 138
  has: address signer = ecrecover(digest, validationSignature.v, validationSignature.r, validationSignature.s);
  says: the signature is recovered with ecrecover from (v, r, s)
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2c971fc337ca9c954f242150f3b4c8efce77557d'
  file: contracts/PhalanxV3.sol
  line: 140
  has: return signer == _adminSigner;
  says: the recovered address must equal the stored admin signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x2c971fc337ca9c954f242150f3b4c8efce77557d'
  file: contracts/PhalanxV3.sol
  lines:
  - 104
  - 111
  has: _adminSigner = adminSigner;
  says: setAdminSigner, onlyOwner, replaces the admin signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x5109827877320bf5e4b2167b493ca0e914b0bf48'
  slot: '0xfb'
  is: '0x0000000000000000000000007d9e905f3c27d144849626d817e2739d55c68150'
  says: the proxy's admin signer is set to 0x7d9e905f
  for:
  - what
- id: signer-eoa
  code: '0x7d9e905f3c27d144849626d817e2739d55c68150'
  is: empty
  says: the admin signer has no code today
  for:
  - what
- id: owner
  call: '0x5109827877320bf5e4b2167b493ca0e914b0bf48'
  fn: owner()(address)
  is: '0xf503142e585b36b41Cb99eC7D35ce6241A088CD4'
  says: the proxy's owner is 0xf503142e
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xf503142e585b36b41cb99ec7d35ce6241a088cd4'
  min: 142
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: proxyadmin-owner
  call: '0x8d1ab978cfbb3c0d0866c5286749a0ff90ebeb3b'
  fn: owner()(address)
  is: '0xf503142e585b36b41Cb99eC7D35ce6241A088CD4'
  says: the same owner controls the ProxyAdmin, which can upgrade
  for:
  - what
- id: no1271
  selector: '0x2c971fc337ca9c954f242150f3b4c8efce77557d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: owner-code
  code: '0xf503142e585b36b41cb99ec7d35ce6241a088cd4'
  is: empty
  says: the owner has no code today
  for:
  - action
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
- who: r-51098278, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PhalanxV3 EIP-1967 proxy (added for implementation 0x2c971fc3): mint accepts an ECDSA signature
    only from the admin signer in slot 0xfb (no ERC-1271 path); the live owner replaces it with setAdminSigner and
    owns the ProxyAdmin. Mint live (no pause, cap or window). Re-rated LOW to INFORMATIONAL (migration notice).
    The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA vs admin signer slot 0xfb, owner setAdminSigner, live mint, no 1271. PQ-17 INFORMATIONAL fits."
  claims: "3c4ba2865d3b43869fc9b11d680801d9c5271d8befe72531ece20be519d4c5bf"
related: []
---

## What happens

Phalanx mints a token only with a mint approval signed by one stored admin signer key, checked with ECDSA. If that signer's account takes real code, every mint fails; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x2c971fc337ca9c954f242150f3b4c8efce77557d#code) recovers the mint signature with ecrecover and accepts it only from the stored admin signer.
- [setAdminSigner](https://etherscan.io/address/0x2c971fc337ca9c954f242150f3b4c8efce77557d#code) lets the owner replace the admin signer.

## Reviewer notes

### Mechanism

The address is a transparent proxy running PhalanxV3. mint (lines 52-102) builds a digest of the mint type, token URI, base id, caller, price and payment token and requires _isValidSignature (lines 133-141): ecrecover over (v, r, s), non-zero, equal to _adminSigner (storage slot 251, read through the proxy: 0x7d9e905f3c27d144849626d817e2739d55c68150, no code, nonce 0, presumed live). No pause or window guards mint; the other guards are payment, one token per caller and the DAO listing. setAdminSigner (lines 104-111) is onlyOwner; owner() is 0xf503142e585b36b41cb99ec7d35ce6241a088cd4, an account without code with nonce 142, which also owns the ProxyAdmin 0x8d1ab978cfbb3c0d0866c5286749a0ff90ebeb3b, so it can also upgrade. The signature is checked in the same call that uses it, so nobody relies on it before the check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the signature is a (v, r, s) struct and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a signature relied on later by another party: the mint approval is checked in the call that mints and takes payment, so it is not a rechecked signature.
- Ruled out: a fixed gas amount: ecrecover is called by Solidity 0.8 with all gas forwarded.
- Ruled out: funds locked: withdrawETH, withdrawERC20, withdrawERC721 and withdrawERC1155 are owner calls with no signature; withdrawETH forwards all gas (line 208).
- Ruled out: an unused implementation: the proxy is initialized (slot 0 is 1) and holds its own owner and signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
