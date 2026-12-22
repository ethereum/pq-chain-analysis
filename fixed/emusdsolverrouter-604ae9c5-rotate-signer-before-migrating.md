---
id: emusdsolverrouter-604ae9c5-rotate-signer-before-migrating
format: 2
title: Solver mint router needs its signer key replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c'
  name: EmUsdSolverRouter
  code: verified
  code_url: https://etherscan.io/address/0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2af4fe2fa6fed42a2f2c4ee317cd56496cfe1cc6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Replace the signer with setSolverMintAuthorizationSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 25
  has: ECDSA.tryRecover(hash, signature)
  says: OpenZeppelin 4.9.0 recovers the signature with ECDSA first
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c'
  file: contracts/periphery/EmUsdSolverRouter.sol
  line: 106
  has: function setSolverMintAuthorizationSigner(address signer) external onlyOwner
  says: the owner replaces the signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c'
  fn: owner()(address)
  is: '0x2Af4Fe2Fa6FeD42A2F2C4ee317cD56496CFe1Cc6'
  says: the owner is a live address, not zero
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c'
  fn: solverMintAuthorizationSigner()(address)
  is: '0x8c9297D017917d1614f652616368e8303f1BD430'
  says: the stored signer
  for:
  - justification
  - what
- id: live
  call: '0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c'
  fn: solverMintPaused()(bool)
  is: 'false'
  says: the mint route is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-604ae9c5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer, owner and unpaused mint route read ok at the block; OZ 4.9.0 SignatureChecker tries ECDSA first, owner-only setter replaces the signer; no duplicate card"
  claims: "53174a529903af1aed0b0a03943dac6f117b5f30e3af49d40875a4c29285e3fd"
related: []
---

## What happens

The router mints emUSD for a settlement when a stored signer signs the authorization. The signer is a plain account today. If it moves to real code, its ECDSA signature stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [mintWithSolverSettlement](https://etherscan.io/address/0x604ae9c5eea41a136d8fcfdf038f6440a20a6f4c#code) checks the signature with SignatureChecker against the stored signer.

## Reviewer notes

### Mechanism

mintWithSolverSettlement (EmUsdSolverRouter.sol lines 177-182) calls SignatureChecker.isValidSignatureNow(solverMintAuthorizationSigner, hash, signature). The library is OpenZeppelin 4.9.0: it tries ECDSA recovery first, then ERC-1271 on the signer. The signer at the block has no code. Under EIP-8151 a signer that moved to real code recovers nothing, and the ERC-1271 fallback asks its new code, which an account migration does not supply. setSolverMintAuthorizationSigner (onlyOwner, lines 106-109) replaces it. No direct-call path does the same mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call shortcut: only mintWithSolverSettlement mints, and it needs the signature (lines 161-182).
- Ruled out: an ERC-1271-first path: SignatureChecker 4.9.0 recovers with ECDSA first (line 25).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
