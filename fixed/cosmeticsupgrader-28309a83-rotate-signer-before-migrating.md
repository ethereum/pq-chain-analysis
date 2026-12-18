---
id: cosmeticsupgrader-28309a83-rotate-signer-before-migrating
format: 2
title: 'CosmeticsUpgrader: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28309a839c9689994b0da88fc4d38a9926c4999c'
  name: CosmeticsUpgrader
  code: verified
  code_url: https://etherscan.io/address/0x28309a839c9689994b0da88fc4d38a9926c4999c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x28309a839c9689994b0da88fc4d38a9926c4999c'
  file: contracts/cosmetics/CosmeticsUpgrader.sol
  line: 246
  has: return ECDSA.recover(digest, _signature) == trustedSigner;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x28309a839c9689994b0da88fc4d38a9926c4999c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x28309a839c9689994b0da88fc4d38a9926c4999c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x28309a839c9689994b0da88fc4d38a9926c4999c'
  file: contracts/cosmetics/CosmeticsUpgrader.sol
  line: 117
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x28309a839c9689994b0da88fc4d38a9926c4999c'
  fn: trustedSigner()(address)
  is: '0x9bc1aa36424ebffe297eb4c9d2ae4fa8c986a94e'
  says: The signer it keeps in storage is 0x9bc1aa36424ebffe297eb4c9d2ae4fa8c986a94e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9bc1aa36424ebffe297eb4c9d2ae4fa8c986a94e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (CosmeticsUpgrader.sol:246) compares ECDSA.recover with the stored trustedSigner, and there is no 1271 path. The owner's setTrustedSigner (line 117) can replace it. The signer 0x9bc1\u2026a94e has no code."
  claims: "3a30086eda58b77c068b803b1eac3838df4c547a951d23ff198d6518abe0f260"
related: []
---

## What happens

CosmeticsUpgrader checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x28309a839c9689994b0da88fc4d38a9926c4999c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x28309a839c9689994b0da88fc4d38a9926c4999c#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9bc1…a94e](https://etherscan.io/address/0x9bc1aa36424ebffe297eb4c9d2ae4fa8c986a94e), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/cosmetics/CosmeticsUpgrader.sol, line 224) recovers a signer on line 246 and tests it on line 246 against the signer it keeps in storage (trustedSigner() returns 0x9bc1aa36424ebffe297eb4c9d2ae4fa8c986a94e). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/cosmetics/CosmeticsUpgrader.sol, line 117) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
