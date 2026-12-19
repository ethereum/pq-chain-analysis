---
id: propserc20upgradablepoints-7755001c-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7755001cc6ce0a176b009824626ac288c3d781ab'
  name: PropsERC20UpgradablePoints
  code: verified
  code_url: https://etherscan.io/address/0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9#code
  proxy_of: '0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9'
  copies: 2
  family: 60691ca023684ef969aef408f0c4418e
  upgradeable: 'no'
  admin: '0xe701f08120058401c64e3b086ceb580559a01af4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignatureVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  line: 236
  has: ECDSAUpgradeable.recover(
  says: spend recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  line: 240
  has: ) == signatureVerifier,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  line: 213
  has: function setSignatureVerifier
  says: setSignatureVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7755001cc6ce0a176b009824626ac288c3d781ab'
  fn: signatureVerifier()(address)
  is: '0xdaaf9f6a759d0b9afccdc4e63bab285b569281c6'
  says: The signer it keeps in storage is 0xdaaf9f6a759d0b9afccdc4e63bab285b569281c6 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdaaf9f6a759d0b9afccdc4e63bab285b569281c6'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: spend recovers with ECDSA and compares to signatureVerifier (lines 236-240); setSignatureVerifier (line 213) rotates it; the signer 0xdaaf\u202681c6 has no code at the block"
  claims: "035c397e366a3c35a285258f8cb52faf7152c98c784b1c963e6d302121f0f5cc"
related: []
---

## What happens

This contract accepts a call to spend only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignatureVerifier changes the signer.

## Evidence

- [spend](https://etherscan.io/address/0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureVerifier](https://etherscan.io/address/0xe518f6e11eb9cb76f059c6710af9fa4fb01afbb9#code) changes the signer.
- The signer at the block is [0xdaaf…81c6](https://etherscan.io/address/0xdaaf9f6a759d0b9afccdc4e63bab285b569281c6), an account without code.

## Reviewer notes

### Mechanism

spend (contracts/modules/PropsERC20UpgradablePoints.sol, line 228) recovers a signer on line 236 and tests it on line 240 against the signer it keeps in storage (signatureVerifier() returns 0xdaaf9f6a759d0b9afccdc4e63bab285b569281c6). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureVerifier (contracts/modules/PropsERC20UpgradablePoints.sol, line 213) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
