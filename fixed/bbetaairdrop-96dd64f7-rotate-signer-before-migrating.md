---
id: bbetaairdrop-96dd64f7-rotate-signer-before-migrating
format: 2
title: 'bBetaAirdrop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96dd64f791586648870244c00385ad94c7f6542d'
  name: bBetaAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x96dd64f791586648870244c00385ad94c7f6542d#code
  copies: 2
  family: f524dbdaf976b48362867447e9219af3
  upgradeable: 'no'
  admin: '0x92a6fda481878964ee7e99694c81b6185e695f05'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x96dd64f791586648870244c00385ad94c7f6542d'
  file: bBetaAirdrop.sol
  line: 719
  has: address signatory = ecrecover(digest, v, r, s);
  says: verifyProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x96dd64f791586648870244c00385ad94c7f6542d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x96dd64f791586648870244c00385ad94c7f6542d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x96dd64f791586648870244c00385ad94c7f6542d'
  file: bBetaAirdrop.sol
  line: 720
  has: return signatory == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x96dd64f791586648870244c00385ad94c7f6542d'
  file: bBetaAirdrop.sol
  line: 689
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x96dd64f791586648870244c00385ad94c7f6542d'
  fn: signer()(address)
  is: '0x38fc3c10bebea42f4d8ba7120f95c8d7c9d93375'
  says: The signer it keeps in storage is 0x38fc3c10bebea42f4d8ba7120f95c8d7c9d93375 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x38fc3c10bebea42f4d8ba7120f95c8d7c9d93375'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyProof checks ecrecover against the stored signer with no 1271 path (lines 719-720); setSigner (line 689) is owner-only, the owner is a live account and the signer has no code"
  claims: "6a98ff205f8a684628dde06bc30f1cca0cd05311a4869e3c1dae0823be108909"
related: []
---

## What happens

bBetaAirdrop checks an ECDSA signature in verifyProof and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifyProof](https://etherscan.io/address/0x96dd64f791586648870244c00385ad94c7f6542d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x96dd64f791586648870244c00385ad94c7f6542d#code) changes the signer; only the owner can call it.
- The signer at the block is [0x38fc…3375](https://etherscan.io/address/0x38fc3c10bebea42f4d8ba7120f95c8d7c9d93375), an account without code.

## Reviewer notes

### Mechanism

verifyProof (bBetaAirdrop.sol, line 711) recovers a signer on line 719 and tests it on line 720 against the signer it keeps in storage (signer() returns 0x38fc3c10bebea42f4d8ba7120f95c8d7c9d93375). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (bBetaAirdrop.sol, line 689) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
