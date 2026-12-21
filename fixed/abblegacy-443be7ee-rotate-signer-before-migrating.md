---
id: abblegacy-443be7ee-rotate-signer-before-migrating
format: 2
title: 'ABBLegacy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x443be7eeed658d031ea29c9f500f7b4715ee547b'
  name: ABBLegacy
  code: verified
  code_url: https://etherscan.io/address/0x443be7eeed658d031ea29c9f500f7b4715ee547b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c0b1fed7cf783d80c7def4e6ad23dff4aa56025'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x443be7eeed658d031ea29c9f500f7b4715ee547b'
  file: contracts/MintpassValidator.sol
  line: 34
  has: address signer = ECDSA.recover(digest, signature);
  says: validateMintpass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x443be7eeed658d031ea29c9f500f7b4715ee547b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x443be7eeed658d031ea29c9f500f7b4715ee547b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x443be7eeed658d031ea29c9f500f7b4715ee547b'
  file: contracts/MintpassValidator.sol
  line: 37
  has: signer == SIGNER_WALLET,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x443be7eeed658d031ea29c9f500f7b4715ee547b'
  file: contracts/ABBLegacy.sol
  line: 399
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x443be7eeed658d031ea29c9f500f7b4715ee547b'
  fn: SIGNER_WALLET()(address)
  is: '0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17'
  says: The signer it keeps in storage is 0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The card holds. validateMintpass recovers the signer with ECDSA (MintpassValidator.sol:34) and accepts only the stored SIGNER_WALLET (line 37). The bytecode has no ERC-1271 selector. setSignerWallet (ABBLegacy.sol:399) is onlyOwner."
  claims: "6bde8a80581e9a4dd0ed2b80b98579450890b4614fbfcbb331357442909e1f66"
related: []
---

## What happens

ABBLegacy checks an ECDSA signature in validateMintpass and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerWallet changes the signer.

## Evidence

- [validateMintpass](https://etherscan.io/address/0x443be7eeed658d031ea29c9f500f7b4715ee547b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet](https://etherscan.io/address/0x443be7eeed658d031ea29c9f500f7b4715ee547b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdf8d…7f17](https://etherscan.io/address/0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17), an account without code.

## Reviewer notes

### Mechanism

validateMintpass (contracts/MintpassValidator.sol, line 28) recovers a signer on line 34 and tests it on line 37 against the signer it keeps in storage (SIGNER_WALLET() returns 0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/ABBLegacy.sol, line 399) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
