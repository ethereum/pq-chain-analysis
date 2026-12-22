---
id: curvenft-cc80c4bd-rotate-signer-before-migrating
format: 2
title: 'CurveNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4'
  name: CurveNFT
  code: verified
  code_url: https://etherscan.io/address/0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe06e9417370472568ccf22796a7213defaadadcf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAISigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4'
  file: contracts/CurveNFT.sol
  line: 126
  has: if (ECDSA.recover(digest, signature) != aiSigner) revert InvalidAISignature();
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4'
  file: contracts/CurveNFT.sol
  line: 282
  has: function setAISigner
  says: setAISigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4'
  fn: aiSigner()(address)
  is: '0xcb4e36c2ef38c0f6cfade01d8c2148dace009a25'
  says: The signer it keeps in storage is 0xcb4e36c2ef38c0f6cfade01d8c2148dace009a25 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcb4e36c2ef38c0f6cfade01d8c2148dace009a25'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (CurveNFT.sol:126) compares ECDSA.recover only with stored aiSigner, no 1271 selector; onlyOwner setAISigner (:282) rotates it; signer 0xcb4e\u20269a25 has no code, owner is a live EOA."
  claims: "ab9d13ff4b239940c83a39992ef71a3f76193f55d8ae238e089c63ddb0f9691f"
related: []
---

## What happens

CurveNFT accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAISigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAISigner](https://etherscan.io/address/0xcc80c4bd87cde84eb6844d7c9449640e0769f8a4#code) changes the signer; only the owner can call it.
- The signer at the block is [0xcb4e…9a25](https://etherscan.io/address/0xcb4e36c2ef38c0f6cfade01d8c2148dace009a25), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/CurveNFT.sol, line 101) recovers a signer on line 126 and tests it on line 126 against the signer it keeps in storage (aiSigner() returns 0xcb4e36c2ef38c0f6cfade01d8c2148dace009a25). Neither isValidSignature selector is in the code, so that account is never asked. setAISigner (contracts/CurveNFT.sol, line 282) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
