---
id: zombielore-3e478ce9-rotate-signer-before-migrating
format: 2
title: 'ZombieLore: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e478ce996365e8d865f0dc6be7f58ffed0e6226'
  name: ZombieLore
  code: verified
  code_url: https://etherscan.io/address/0x3e478ce996365e8d865f0dc6be7f58ffed0e6226#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98c5d9a61e042d4a7dfcb49fef196aea99294f89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3e478ce996365e8d865f0dc6be7f58ffed0e6226'
  file: contracts/ZombieLore.sol
  line: 112
  has: require(ECDSA.recover(message, sig) == signVerifier, "verification failure");
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3e478ce996365e8d865f0dc6be7f58ffed0e6226'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3e478ce996365e8d865f0dc6be7f58ffed0e6226'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3e478ce996365e8d865f0dc6be7f58ffed0e6226'
  file: contracts/ZombieLore.sol
  line: 158
  has: function setSignVerifier
  says: setSignVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3e478ce996365e8d865f0dc6be7f58ffed0e6226'
  fn: signVerifier()(address)
  is: '0x84f16a350a4d1f618db6a78818fbd10b1a67cb74'
  says: The signer it keeps in storage is 0x84f16a350a4d1f618db6a78818fbd10b1a67cb74 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x84f16a350a4d1f618db6a78818fbd10b1a67cb74'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 112 compares the ECDSA result with the stored signVerifier (0x84f1\u2026cb74, no code), with no 1271 path; the owner (a live EOA) can call setSignVerifier at line 158, and the contract is unpaused."
  claims: "e9429616d94cf1410b2ea75d8a215fe8f3a2acc26ff24e76d243a341be5d1392"
related: []
---

## What happens

ZombieLore checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignVerifier changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x3e478ce996365e8d865f0dc6be7f58ffed0e6226#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignVerifier](https://etherscan.io/address/0x3e478ce996365e8d865f0dc6be7f58ffed0e6226#code) changes the signer; only the owner can call it.
- The signer at the block is [0x84f1…cb74](https://etherscan.io/address/0x84f16a350a4d1f618db6a78818fbd10b1a67cb74), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/ZombieLore.sol, line 105) recovers a signer on line 112 and tests it on line 112 against the signer it keeps in storage (signVerifier() returns 0x84f16a350a4d1f618db6a78818fbd10b1a67cb74). Neither isValidSignature selector is in the code, so that account is never asked. setSignVerifier (contracts/ZombieLore.sol, line 158) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
