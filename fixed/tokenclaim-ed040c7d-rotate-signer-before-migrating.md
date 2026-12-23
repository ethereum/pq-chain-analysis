---
id: tokenclaim-ed040c7d-rotate-signer-before-migrating
format: 2
title: 'TokenClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed040c7dbb44fed124d8cbf4b68deab715de1db7'
  name: TokenClaim
  code: verified
  code_url: https://etherscan.io/address/0xed040c7dbb44fed124d8cbf4b68deab715de1db7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf610ed6b58e160bde6411f577b20f4cdf53a9665'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignatureVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xed040c7dbb44fed124d8cbf4b68deab715de1db7'
  file: TokenClaim.sol
  line: 336
  has: 'require(message.recoverSigner(signature) == _signatureVerifier, "TokenClaim: signature is invalid");'
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed040c7dbb44fed124d8cbf4b68deab715de1db7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed040c7dbb44fed124d8cbf4b68deab715de1db7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xed040c7dbb44fed124d8cbf4b68deab715de1db7'
  file: TokenClaim.sol
  line: 260
  has: function updateSignatureVerifier
  says: updateSignatureVerifier changes the signer
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (TokenClaim.sol:336) checks ecrecover against the stored _signatureVerifier and has no ERC-1271 path; owner-only updateSignatureVerifier (line 260) replaces it, and the owner is a live EOA."
  claims: "6dc3f5952a5d94b20ff135bb098b5089069aefd4a9e94124240b611fdbb7bcfa"
related: []
---

## What happens

TokenClaim accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignatureVerifier changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xed040c7dbb44fed124d8cbf4b68deab715de1db7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignatureVerifier](https://etherscan.io/address/0xed040c7dbb44fed124d8cbf4b68deab715de1db7#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

claim (TokenClaim.sol, line 325) recovers a signer on line 336 and tests it on line 336 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignatureVerifier (TokenClaim.sol, line 260) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
