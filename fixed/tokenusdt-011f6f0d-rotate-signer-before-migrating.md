---
id: tokenusdt-011f6f0d-rotate-signer-before-migrating
format: 2
title: 'TokenUSDT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The token is paused. Once the owner unpauses it, a signer with real code breaks mintWithSignature; it can be replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  name: TokenUSDT
  code: verified
  code_url: https://etherscan.io/address/0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 90
  has: address signer = digest.recover(signature);
  says: mintWithSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 91
  has: if (signer != mintSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 49
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  fn: mintSigner()(address)
  is: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
  says: The signer it keeps in storage is 0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 68
  has: ') external whenNotPaused {'
  says: 'mintWithSignature runs only when the token is not paused'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state-1
  call: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  fn: 'paused()(bool)'
  is: true
  says: 'The token is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 58
  has: 'function unpause() external onlyOwner {'
  says: 'unpause reopens it; only the owner can call it'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  fn: 'owner()(address)'
  is: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
  says: 'The owner can call unpause and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
  min: 1
  says: 'The owner has sent transactions, so its key can still call unpause'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 90-91 compare the ECDSA-recovered address with the stored mintSigner, and the owner can change it with setMintSigner (line 49). The signer 0x77e5\u20269d0b has no code, and neither 1271 selector is in the bytecode."
  claims: "be98fb11c2d4680026a3ac2a8803c1a2546f424039bf7c237bfc942d68e1ac2b"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature is whenNotPaused and paused is true; owner's unpause reopens, setMintSigner rotates; signer has no code; no 1271"
  claims: "5543f4a921ae96ac2f5f0b91d51c47b130defc8951e4dfcb770edc47ca196e78"
related: []
---

## What happens

TokenUSDT's mintWithSignature is dormant: the token is paused. The owner can unpause it; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89#code) runs only when not paused, then checks an ECDSA signature against the stored signer.
- [unpause](https://etherscan.io/address/0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89#code) lifts the pause; only the owner can call it.
- The token is paused at the block; the owner is [0x77e5…9d0b](https://etherscan.io/address/0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

mintWithSignature (TokenUSDT.sol, line 62) recovers a signer on line 90 and tests it on line 91 against the signer it keeps in storage (mintSigner() returns 0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (TokenUSDT.sol, line 49) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block and mintWithSignature (line 68) is whenNotPaused. The owner, an account without code that has sent transactions, can call unpause (line 58); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause and how it reopens; migration notice and rating stand.
