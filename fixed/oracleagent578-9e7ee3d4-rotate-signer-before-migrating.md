---
id: oracleagent578-9e7ee3d4-rotate-signer-before-migrating
format: 2
title: 'OracleAgent578: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec'
  name: OracleAgent578
  code: verified
  code_url: https://etherscan.io/address/0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4040c6a73a56fb8d7103480f4a585c92799d6169'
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
  source: '0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec'
  file: contracts/agents/OracleAgent578.sol
  line: 32
  has: address recovered = ethSignedHash.recover(signature);
  says: execute recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec'
  file: contracts/agents/OracleAgent578.sol
  line: 33
  has: 'require(recovered == authorizedSigner, "OracleAgent578: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec'
  file: contracts/agents/OracleAgent578.sol
  line: 55
  has: function setAuthorizedSigner
  says: setAuthorizedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec'
  fn: authorizedSigner()(address)
  is: '0x4040c6a73a56fb8d7103480f4a585c92799d6169'
  says: The signer it keeps in storage is 0x4040c6a73a56fb8d7103480f4a585c92799d6169 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4040c6a73a56fb8d7103480f4a585c92799d6169'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: execute (line 32-33) accepts only an ECDSA signature from the stored authorizedSigner, a code-less key (0x4040\u20266169); the owner can replace it with setAuthorizedSigner (line 55); no 1271 path."
  claims: "ec5c5a185a0d9a99462a35777c28181f17de366afe2a524f30562ea0a9bc8481"
related: []
---

## What happens

OracleAgent578 accepts a call to execute only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizedSigner changes the signer.

## Evidence

- [execute](https://etherscan.io/address/0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizedSigner](https://etherscan.io/address/0x9e7ee3d400f5c9336dc9bfb5fcba287f616d31ec#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4040…6169](https://etherscan.io/address/0x4040c6a73a56fb8d7103480f4a585c92799d6169), an account without code.

## Reviewer notes

### Mechanism

execute (contracts/agents/OracleAgent578.sol, line 27) recovers a signer on line 32 and tests it on line 33 against the signer it keeps in storage (authorizedSigner() returns 0x4040c6a73a56fb8d7103480f4a585c92799d6169). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigner (contracts/agents/OracleAgent578.sol, line 55) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
