---
id: darkhandbooknft-28cdb89c-rotate-signer-before-migrating
format: 2
title: 'DarkHandBookNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd'
  name: DarkHandBookNFT
  code: verified
  code_url: https://etherscan.io/address/0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06a3f099e75720fd7415f87edc8cd9953b36d171'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd'
  file: nft.sol
  line: 101
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd'
  file: nft.sol
  line: 102
  has: require(error == ECDSA.RecoverError.NoError && recovered == signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd'
  file: nft.sol
  line: 86
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd'
  fn: signer()(address)
  is: '0xd07142e293f8348d1eb718db1b77bfab8d7d024e'
  says: The signer it keeps in storage is 0xd07142e293f8348d1eb718db1b77bfab8d7d024e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd07142e293f8348d1eb718db1b77bfab8d7d024e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (nft.sol:101-102) accepts only the stored signer, recovered by ECDSA, with no ERC-1271 path; owner-only setSigner (nft.sol:86) replaces it; signer and owner have no code, and the owner is live (nonce 68)."
  claims: "8ca6d54525875f1aa7df16f7d1fce251167ca332f9592afdfa38e3282e324114"
related: []
---

## What happens

DarkHandBookNFT accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x28cdb89c00c5485a7792bf4f7ff95a54f94d5bfd#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd071…024e](https://etherscan.io/address/0xd07142e293f8348d1eb718db1b77bfab8d7d024e), an account without code.

## Reviewer notes

### Mechanism

mint (nft.sol, line 97) recovers a signer on line 101 and tests it on line 102 against the signer it keeps in storage (signer() returns 0xd07142e293f8348d1eb718db1b77bfab8d7d024e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (nft.sol, line 86) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
