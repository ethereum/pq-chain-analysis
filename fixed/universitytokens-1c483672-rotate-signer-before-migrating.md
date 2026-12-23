---
id: universitytokens-1c483672-rotate-signer-before-migrating
format: 2
title: 'UniversityTokens: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c4836720ccb8606091897452677041a66c96493'
  name: UniversityTokens
  code: verified
  code_url: https://etherscan.io/address/0x1c4836720ccb8606091897452677041a66c96493#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaef4d46fb7b345559d2a4519956b38da98bdb4e0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1c4836720ccb8606091897452677041a66c96493'
  file: contracts/Mixins/ERC1155AuthorizerV1.sol
  line: 42
  has: ECDSA.recover(message, signature_) == authorizerAddress,
  says: requireRecovery recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c4836720ccb8606091897452677041a66c96493'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c4836720ccb8606091897452677041a66c96493'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c4836720ccb8606091897452677041a66c96493'
  file: contracts/Mixins/ERC1155AuthorizerV1.sol
  line: 57
  has: function setAuthorizerAddress
  says: setAuthorizerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1c4836720ccb8606091897452677041a66c96493'
  fn: authorizer()(address)
  is: '0xfc5ba9b4ef076d00dd33805b4ba1e256218be9ae'
  says: The signer it keeps in storage is 0xfc5ba9b4ef076d00dd33805b4ba1e256218be9ae at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfc5ba9b4ef076d00dd33805b4ba1e256218be9ae'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: requireRecovery (ERC1155AuthorizerV1.sol:42) compares ECDSA.recover with the stored authorizer, no 1271 selector; owner-only setAuthorizerAddress (line 57) replaces it; the signer 0xfc5b\u2026e9ae has no code."
  claims: "f038fe2ed747bc54850c1449cbd09576ecde791682b2d7ef02f2141bbada5d11"
related: []
---

## What happens

UniversityTokens checks an ECDSA signature in requireRecovery and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizerAddress changes the signer.

## Evidence

- [requireRecovery](https://etherscan.io/address/0x1c4836720ccb8606091897452677041a66c96493#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizerAddress](https://etherscan.io/address/0x1c4836720ccb8606091897452677041a66c96493#code) changes the signer; only the owner can call it.
- The signer at the block is [0xfc5b…e9ae](https://etherscan.io/address/0xfc5ba9b4ef076d00dd33805b4ba1e256218be9ae), an account without code.

## Reviewer notes

### Mechanism

requireRecovery (contracts/Mixins/ERC1155AuthorizerV1.sol, line 32) recovers a signer on line 42 and tests it on line 42 against the signer it keeps in storage (authorizer() returns 0xfc5ba9b4ef076d00dd33805b4ba1e256218be9ae). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizerAddress (contracts/Mixins/ERC1155AuthorizerV1.sol, line 57) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
