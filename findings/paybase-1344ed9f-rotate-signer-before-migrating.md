---
id: paybase-1344ed9f-rotate-signer-before-migrating
format: 2
title: Stored signer of buyPixels must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The signer account must be replaced before it takes real code; an admin-role call replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e'
  name: PayBase
  code: verified
  code_url: https://etherscan.io/address/0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e#code
  copies: 2
  family: c222b66564cd7190bb7ec336182a6b66
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call updateTxSigner with a new key before moving the current signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e'
  file: src/PayBase.sol
  line: 10
  has: contract PayBase
  says: the contract is declared as PayBase
  for:
  - name
- id: recover
  source: '0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e'
  file: src/PayBase.sol
  line: 50
  has: ECDSA.recover(
  says: buyPixels recovers the signer of the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e'
  file: src/PayBase.sol
  line: 51
  has: if (recoveredSigner != txSigner) revert InvalidSignature();
  says: buyPixels reverts unless the recovered address equals the stored txSigner
  for:
  - evidence-1
  - justification
  - what
- id: body
  source: '0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e'
  file: src/PayBase.sol
  lines:
  - 45
  - 57
  has: function buyPixels(uint256 _price, bytes calldata _signature) public {
  says: buyPixels spans these lines, with the recovery and the comparison inside
  for:
  - notes
- id: setter
  source: '0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e'
  file: src/PayBase.sol
  line: 59
  has: function updateTxSigner(address _txSigner) public onlyRole(ADMIN_ROLE) {
  says: updateTxSigner replaces the stored signer and needs the admin role
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e'
  fn: txSigner()(address)
  is: '0x80c3D380F39187d74C264E7D842329CF43e6CC9D'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x80c3d380f39187d74c264e7d842329cf43e6cc9d'
  is: empty
  says: the stored signer's account holds no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x80c3d380f39187d74c264e7d842329cf43e6cc9d'
  min: 1
  says: the stored signer's account has sent transactions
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
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer account must be replaced before it takes real code; an admin-role
    call replaces it.; the refuter was unsure, with these remarks the reader accepted as wording or stated limits:
    action/what-3: no read shows who currently holds ADMIN_ROLE, so the fix path is unproven.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyPixels (src/PayBase.sol:50-51) ECDSA-recovers and compares to txSigner; updateTxSigner (line 59) is onlyRole(ADMIN_ROLE); signer has no code, nonce 45."
  claims: "c79791fa28dd2cfc324a141cf21983481daccca2ebda9fc692a91bdb7fddf372"
related: []
---

## What happens

buyPixels recovers the signer of a signature with ECDSA and reverts unless it equals the stored txSigner. The stored signer is an account without code that has sent transactions; an account moved to real code stops matching. An admin-role account can replace the signer with updateTxSigner.

## Evidence

- [buyPixels](https://etherscan.io/address/0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e#code) recovers with ECDSA and compares the result with txSigner.

## Reviewer notes

### Mechanism

name, recover and cmp show buyPixels recovering the signer with ECDSA and comparing it with the stored txSigner; setter shows updateTxSigner guarded by ADMIN_ROLE; signer, signer-code and signer-nonce show the current signer is an account without code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the function body in whole (check body) recovers and compares, with no other signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
