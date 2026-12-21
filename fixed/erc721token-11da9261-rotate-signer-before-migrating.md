---
id: erc721token-11da9261-rotate-signer-before-migrating
format: 2
title: 'ERC721Token: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11da92612a5159506918c14a19a9941f495ecf9b'
  name: ERC721Token
  code: verified
  code_url: https://etherscan.io/address/0x11da92612a5159506918c14a19a9941f495ecf9b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd5a7b00a5937e411dc9f5134eb1ad15504f7db6c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x11da92612a5159506918c14a19a9941f495ecf9b'
  file: contracts/2_Owner.sol
  line: 1295
  has: require(msgPacked.recover(sig_v, sig_r, sig_s) == mintSigner, "incorrect mint signature");
  says: mintTokenSingle recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x11da92612a5159506918c14a19a9941f495ecf9b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x11da92612a5159506918c14a19a9941f495ecf9b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x11da92612a5159506918c14a19a9941f495ecf9b'
  file: contracts/2_Owner.sol
  line: 1281
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x11da92612a5159506918c14a19a9941f495ecf9b'
  fn: mintSigner()(address)
  is: '0xc588bc8343e16503773af5f8d30f5fc46f5483c0'
  says: The signer it keeps in storage is 0xc588bc8343e16503773af5f8d30f5fc46f5483c0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc588bc8343e16503773af5f8d30f5fc46f5483c0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintTokenSingle (2_Owner.sol:1295) ecrecovers and compares to stored mintSigner, no 1271; owner-only setMintSigner (1281) replaces it; signer 0xc588\u202683c0 has no code"
  claims: "d5644b17e596c85013f3d0a5275d7737b3885d7afb2558adb33a6fa40bfa8aae"
related: []
---

## What happens

ERC721Token accepts a call to mintTokenSingle only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMintSigner changes the signer.

## Evidence

- [mintTokenSingle](https://etherscan.io/address/0x11da92612a5159506918c14a19a9941f495ecf9b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner](https://etherscan.io/address/0x11da92612a5159506918c14a19a9941f495ecf9b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc588…83c0](https://etherscan.io/address/0xc588bc8343e16503773af5f8d30f5fc46f5483c0), an account without code.

## Reviewer notes

### Mechanism

mintTokenSingle (contracts/2_Owner.sol, line 1293) recovers a signer on line 1295 and tests it on line 1295 against the signer it keeps in storage (mintSigner() returns 0xc588bc8343e16503773af5f8d30f5fc46f5483c0). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/2_Owner.sol, line 1281) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
