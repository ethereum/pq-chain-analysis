---
id: trustedforwarder-b622716e-rotate-signer-before-migrating
format: 2
title: Forwarder's app signer, if one is set, must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no signer is set; a set signer breaks only by moving to real code, and the owner can replace
  it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb622716ed56fb618f8b9c414644255b0de3c8097'
  name: TrustedForwarder
  code: verified
  code_url: https://etherscan.io/address/0xff000047abea9064c699c0727148776e4e17771c#code
  proxy_of: '0xff000047abea9064c699c0727148776e4e17771c'
  copies: 256
  family: c2e6f3b3455ed8dadbfbf21578107d5c
  upgradeable: 'no'
  admin: '0x1cac5af9780a1776e449ffdef23331efd267166c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the app signer with updateSigner, or clear it with deactivateSigner, before its account takes real
  code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb622716ed56fb618f8b9c414644255b0de3c8097'
  has: ff000047abea9064c699c0727148776e4e17771c
  says: the address is a minimal clone delegating to the TrustedForwarder implementation
  for:
  - what
- id: unset
  call: '0xb622716ed56fb618f8b9c414644255b0de3c8097'
  fn: signer()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no app signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb622716ed56fb618f8b9c414644255b0de3c8097'
  fn: owner()(address)
  args: []
  is: '0x1cac5af9780a1776e449ffdef23331efd267166c'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x1cac5af9780a1776e449ffdef23331efd267166c'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x1cac5af9780a1776e449ffdef23331efd267166c'
  min: 119
  says: the owner has sent transactions, so its key is live
  for:
  - action
- id: recover
  source: '0xff000047abea9064c699c0727148776e4e17771c'
  file: src/TrustedForwarder.sol
  lines:
  - 121
  - 134
  has: signerCache != _ecdsaRecover(
  says: forwardCall reverts unless the ECDSA-recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0xff000047abea9064c699c0727148776e4e17771c'
  file: src/TrustedForwarder.sol
  line: 122
  has: if (signerCache != address(0)) {
  says: the signature is checked only when a signer is set
  for:
  - evidence-2
  - what
- id: nosig
  source: '0xff000047abea9064c699c0727148776e4e17771c'
  file: src/TrustedForwarder.sol
  lines:
  - 71
  - 74
  has: revert TrustedForwarder__CannotUseWithoutSignature();
  says: the unsigned forwardCall is refused while a signer is set
  for:
  - what
- id: setter
  source: '0xff000047abea9064c699c0727148776e4e17771c'
  file: src/TrustedForwarder.sol
  lines:
  - 168
  - 173
  has: function updateSigner(address signer_) external onlyOwner {
  says: the owner can set a new non-zero app signer
  for:
  - action
  - justification
  - what
- id: deactivate
  source: '0xff000047abea9064c699c0727148776e4e17771c'
  file: src/TrustedForwarder.sol
  lines:
  - 180
  - 182
  has: signer = address(0);
  says: the owner can clear the app signer
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b622716e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This TrustedForwarder clone checks forwarded calls
    against an app signer with a plain ecrecover and no ERC-1271 path; at the block no signer is set (slot 3 is
    zero), so forwardCall asks for no signature, but the owner, a live codeless account with nonce 119, can set
    one with updateSigner or clear it with deactivateSigner. The path is dormant, not closed: a signer set later
    must be rotated before its account takes real code, so the old LOW becomes an INFORMATIONAL migration notice.
    The row''s old activity count is not this address''s (one call in 90 days, its creation); the card cites none.
    The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Claims settled by checks: signer() zero (unset), ecrecover compared with stored signer (recover), owner can set/clear via updateSigner/deactivateSigner with live EOA owner; dormant PQ-17 fits."
  claims: "8ef7cf3b70cb85703b51c36969c7326aa57e19ac942da9b888232e720cfbdd85"
related: []
---

## What happens

This forwarder relays calls to other contracts; with an app signer set, it needs that signer's ECDSA approval. No signer is set at the block, so no signature is asked; the owner can set one. A set signer whose account takes real code would stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [forwardCall](https://etherscan.io/address/0xff000047abea9064c699c0727148776e4e17771c#code) compares the stored signer with the address ECDSA recovers and reverts on a mismatch.
- [signer()](https://etherscan.io/address/0xb622716ed56fb618f8b9c414644255b0de3c8097#readProxyContract) returns the zero address, so forwardCall skips the check.

## Reviewer notes

### Mechanism

The address is a minimal clone of TrustedForwarder. forwardCall with a signature (lines 116-159) reads signer; when it is non-zero it recovers the EIP-712 AppSigner digest with ecrecover (_ecdsaRecover, lines 226-235) and reverts unless the result equals signer, then calls the target with the caller appended. forwardCall without a signature (lines 66-98) reverts when signer is set. At the block signer() is zero, so both forms forward with no signature. updateSigner (lines 168-173, onlyOwner) sets a new non-zero signer and deactivateSigner (lines 180-182) clears it. owner() is an EOA with no code and nonce 119, so the setter is live and the signed path can be switched on again.

### Checks

- Header facts: this address alone, at block 26,438,999; 256 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _ecdsaRecover only calls ecrecover (lines 226-235).
- Ruled out: a closed path: signer is unset, but the live owner can set one with updateSigner, so the card states the dormancy instead of removing the row.
- Ruled out: a fault that breaks by itself: the recovery forwards all gas through Solidity's ecrecover, no fixed gas, and the dossier lists no replays.
- Ruled out: the row's 24,247 transactions: the dossier's use shows one transaction in 90 days, the creation of this clone, so activity is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
