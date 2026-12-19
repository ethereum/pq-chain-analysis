---
id: nft1155-0c408058-rotate-signer-before-migrating
format: 2
title: 'NFT1155: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c408058ebad53b70ef3795ad1a01537d437ae22'
  name: NFT1155
  code: verified
  code_url: https://etherscan.io/address/0x0c408058ebad53b70ef3795ad1a01537d437ae22#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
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
  source: '0x0c408058ebad53b70ef3795ad1a01537d437ae22'
  file: contracts/new1155.sol
  line: 192
  has: return signer == recoverSigner(hash, signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0c408058ebad53b70ef3795ad1a01537d437ae22'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0c408058ebad53b70ef3795ad1a01537d437ae22'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0c408058ebad53b70ef3795ad1a01537d437ae22'
  file: contracts/new1155.sol
  line: 28
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0c408058ebad53b70ef3795ad1a01537d437ae22'
  fn: signer()(address)
  is: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: The signer it keeps in storage is 0x956e09208c07caacab72f2cca39b3ed0769fecc8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddressSigner (new1155.sol:192) checks ecrecover against stored signer, no 1271; setSigner (line 28) is onlyOwner with a live owner; signer 0x956e\u2026ecc8 has no code"
  claims: "8ec6b68657bd4f5ca0082d12cf035d1b80a9b9ccf7d29b20c79348ce551099e6"
related: []
---

## What happens

NFT1155 checks an ECDSA signature in matchAddressSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0x0c408058ebad53b70ef3795ad1a01537d437ae22#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x0c408058ebad53b70ef3795ad1a01537d437ae22#code) changes the signer; only the owner can call it.
- The signer at the block is [0x956e…ecc8](https://etherscan.io/address/0x956e09208c07caacab72f2cca39b3ed0769fecc8), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/new1155.sol, line 187) recovers a signer on line 192 and tests it on line 192 against the signer it keeps in storage (signer() returns 0x956e09208c07caacab72f2cca39b3ed0769fecc8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/new1155.sol, line 28) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
