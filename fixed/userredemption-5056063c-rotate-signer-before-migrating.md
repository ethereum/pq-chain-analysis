---
id: userredemption-5056063c-rotate-signer-before-migrating
format: 2
title: 'UserRedemption: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5056063cad88e36b4de019752280f395640bbaca'
  name: UserRedemption
  code: verified
  code_url: https://etherscan.io/address/0x5056063cad88e36b4de019752280f395640bbaca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaeb9ef94b6542be7112f3a295646b5aaaa9fca13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5056063cad88e36b4de019752280f395640bbaca'
  file: src/contracts/token/UserRedemption.sol
  line: 70
  has: require(signer == recoverSigner(_hash, signature), "invalid signer");
  says: burn recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5056063cad88e36b4de019752280f395640bbaca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5056063cad88e36b4de019752280f395640bbaca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5056063cad88e36b4de019752280f395640bbaca'
  file: src/contracts/token/UserRedemption.sol
  line: 107
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5056063cad88e36b4de019752280f395640bbaca'
  fn: signer()(address)
  is: '0xacebf760bbf4066e304c26af4a0d7a360931dbe2'
  says: The signer it keeps in storage is 0xacebf760bbf4066e304c26af4a0d7a360931dbe2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xacebf760bbf4066e304c26af4a0d7a360931dbe2'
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
reviews: []
related: []
---

## What happens

UserRedemption accepts a call to burn only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [burn](https://etherscan.io/address/0x5056063cad88e36b4de019752280f395640bbaca#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x5056063cad88e36b4de019752280f395640bbaca#code) changes the signer; only the owner can call it.
- The signer at the block is [0xaceb…dbe2](https://etherscan.io/address/0xacebf760bbf4066e304c26af4a0d7a360931dbe2), an account without code.

## Reviewer notes

### Mechanism

burn (src/contracts/token/UserRedemption.sol, line 55) recovers a signer on line 70 and tests it on line 70 against the signer it keeps in storage (signer() returns 0xacebf760bbf4066e304c26af4a0d7a360931dbe2). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (src/contracts/token/UserRedemption.sol, line 107) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
