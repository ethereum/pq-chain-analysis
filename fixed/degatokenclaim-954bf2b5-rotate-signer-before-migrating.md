---
id: degatokenclaim-954bf2b5-rotate-signer-before-migrating
format: 2
title: 'DegaTokenClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x954bf2b5e3b3539341b9658ff60fd5676e717eb9'
  name: DegaTokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x954bf2b5e3b3539341b9658ff60fd5676e717eb9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x954bf2b5e3b3539341b9658ff60fd5676e717eb9'
  file: contracts/DegaTokenClaim.sol
  line: 114
  has: address signer = ECDSA.recover(digest, _signature);
  says: claimTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x954bf2b5e3b3539341b9658ff60fd5676e717eb9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x954bf2b5e3b3539341b9658ff60fd5676e717eb9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x954bf2b5e3b3539341b9658ff60fd5676e717eb9'
  file: contracts/DegaTokenClaim.sol
  line: 116
  has: require(signer == authorizedSigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x954bf2b5e3b3539341b9658ff60fd5676e717eb9'
  file: contracts/DegaTokenClaim.sol
  line: 85
  has: function setAuthorizedSigner
  says: setAuthorizedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x954bf2b5e3b3539341b9658ff60fd5676e717eb9'
  fn: authorizedSigner()(address)
  is: '0xa36c4c552b86b8d36b568dc458ccf87374fc8565'
  says: The signer it keeps in storage is 0xa36c4c552b86b8d36b568dc458ccf87374fc8565 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa36c4c552b86b8d36b568dc458ccf87374fc8565'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimTokens checks an ECDSA recovery against the stored authorizedSigner, a codeless account (lines 114, 116); setAuthorizedSigner (line 85) can replace it; no 1271 path."
  claims: "133ad1210de9b9afac317960e18fab7cbf7ec878e86cf279ff99405df544dc1e"
related: []
---

## What happens

DegaTokenClaim accepts a call to claimTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizedSigner changes the signer.

## Evidence

- [claimTokens](https://etherscan.io/address/0x954bf2b5e3b3539341b9658ff60fd5676e717eb9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizedSigner](https://etherscan.io/address/0x954bf2b5e3b3539341b9658ff60fd5676e717eb9#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xa36c…8565](https://etherscan.io/address/0xa36c4c552b86b8d36b568dc458ccf87374fc8565), an account without code.

## Reviewer notes

### Mechanism

claimTokens (contracts/DegaTokenClaim.sol, line 96) recovers a signer on line 114 and tests it on line 116 against the signer it keeps in storage (authorizedSigner() returns 0xa36c4c552b86b8d36b568dc458ccf87374fc8565). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigner (contracts/DegaTokenClaim.sol, line 85) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
