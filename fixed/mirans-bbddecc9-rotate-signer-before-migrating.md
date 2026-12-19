---
id: mirans-bbddecc9-rotate-signer-before-migrating
format: 2
title: 'Mirans: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f'
  name: Mirans
  code: verified
  code_url: https://etherscan.io/address/0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc16bdcdf99041554c8d223bb6ae81e307b3417f5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setClaimSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f'
  file: MyToken.sol
  line: 482
  has: (address recovered, ECDSA.RecoverError errorCode,) = ECDSA.tryRecover(signedHash, signature);
  says: _isValidClaimSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f'
  file: MyToken.sol
  line: 483
  has: return errorCode == ECDSA.RecoverError.NoError && recovered == claimSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f'
  file: MyToken.sol
  line: 179
  has: function setClaimSigner
  says: setClaimSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f'
  fn: claimSigner()(address)
  is: '0xbb006d047dda0f517e4202a6ca17f98fc59af1bb'
  says: The signer it keeps in storage is 0xbb006d047dda0f517e4202a6ca17f98fc59af1bb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbb006d047dda0f517e4202a6ca17f98fc59af1bb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isValidClaimSignature (MyToken.sol:482-483) accepts only the stored claimSigner, with no 1271 path; owner-only setClaimSigner (line 179) replaces it; the signer has no code at the block."
  claims: "c7611b52484572597435e48d63061876d8b34ae70e70cb262e169c5455a0821c"
related: []
---

## What happens

Mirans checks an ECDSA signature in _isValidClaimSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setClaimSigner changes the signer.

## Evidence

- [_isValidClaimSignature](https://etherscan.io/address/0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setClaimSigner](https://etherscan.io/address/0xbbddecc9cb4683e46c5ea2e795442774c1f9b60f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbb00…f1bb](https://etherscan.io/address/0xbb006d047dda0f517e4202a6ca17f98fc59af1bb), an account without code.

## Reviewer notes

### Mechanism

_isValidClaimSignature (MyToken.sol, line 480) recovers a signer on line 482 and tests it on line 483 against the signer it keeps in storage (claimSigner() returns 0xbb006d047dda0f517e4202a6ca17f98fc59af1bb). Neither isValidSignature selector is in the code, so that account is never asked. setClaimSigner (MyToken.sol, line 179) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
