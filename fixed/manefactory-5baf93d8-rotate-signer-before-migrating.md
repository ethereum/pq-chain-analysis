---
id: manefactory-5baf93d8-rotate-signer-before-migrating
format: 2
title: 'ManeFactory: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  name: ManeFactory
  code: verified
  code_url: https://etherscan.io/address/0x5baf93d823328eddca6c3020b9105363a5b26b1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a931fb33fe5e70c364e658444e933adaf5e63bd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignaturePublic before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  file: contracts/manebase.sol
  line: 536
  has: return (ecrecover(h, v, r, s) == signerAddress);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  file: contracts/manebase.sol
  line: 540
  has: function setSignaturePublic
  says: setSignaturePublic changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  fn: signerAddress()(address)
  is: '0x10240994e25e3f36b8a84a752e2fe4f21ab01231'
  says: The signer it keeps in storage is 0x10240994e25e3f36b8a84a752e2fe4f21ab01231 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x10240994e25e3f36b8a84a752e2fe4f21ab01231'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (manebase.sol:536) compares ecrecover with stored signerAddress 0x1024\u20261231 (no code); onlyOwner setSignaturePublic (540) rotates it; owner 0x7a93\u2026 is a live EOA."
  claims: "d4eb5d7512505454d42e06af1464c3f65b32cdcc4401e6737fd726a8e0236501"
related: []
---

## What happens

ManeFactory checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignaturePublic changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x5baf93d823328eddca6c3020b9105363a5b26b1a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignaturePublic](https://etherscan.io/address/0x5baf93d823328eddca6c3020b9105363a5b26b1a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1024…1231](https://etherscan.io/address/0x10240994e25e3f36b8a84a752e2fe4f21ab01231), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/manebase.sol, line 535) recovers a signer on line 536 and tests it on line 536 against the signer it keeps in storage (signerAddress() returns 0x10240994e25e3f36b8a84a752e2fe4f21ab01231). Neither isValidSignature selector is in the code, so that account is never asked. setSignaturePublic (contracts/manebase.sol, line 540) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
