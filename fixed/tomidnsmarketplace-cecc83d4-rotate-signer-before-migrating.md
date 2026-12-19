---
id: tomidnsmarketplace-cecc83d4-rotate-signer-before-migrating
format: 2
title: 'TomiDNSMarketplace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcecc83d4327d080ee38046c014188d77b7663123'
  name: TomiDNSMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xcecc83d4327d080ee38046c014188d77b7663123#code
  copies: 1
  admin: '0x89100ecbdb2b2dfdf67c3c5fdb28a44f33d3ee48'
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
  source: '0xcecc83d4327d080ee38046c014188d77b7663123'
  file: contracts/Marketplace/Marketplace.sol
  line: 429
  has: require(signerWallet == ecrecover(getSignedHash(encodedMessageHash), v, r, s), "Invalid Claim");
  says: verifySignCashBack recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcecc83d4327d080ee38046c014188d77b7663123'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcecc83d4327d080ee38046c014188d77b7663123'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcecc83d4327d080ee38046c014188d77b7663123'
  file: contracts/Marketplace/Marketplace.sol
  line: 230
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcecc83d4327d080ee38046c014188d77b7663123'
  fn: signerWallet()(address)
  is: '0x745dcabb8fe4e505368736f63cb15765d272d541'
  says: The signer it keeps in storage is 0x745dcabb8fe4e505368736f63cb15765d272d541 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x745dcabb8fe4e505368736f63cb15765d272d541'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Marketplace.sol:429 compares ecrecover with stored signerWallet (0x745d\u2026d541, no code); onlyOwner changeSigner (line 230) can replace it; owner is a live EOA; no 1271 path."
  claims: "c85acc082153cd520a80d5c2320ba1ede67f924120f31af3c21fac8936ba4e52"
related: []
---

## What happens

TomiDNSMarketplace checks an ECDSA signature in verifySignCashBack and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [verifySignCashBack](https://etherscan.io/address/0xcecc83d4327d080ee38046c014188d77b7663123#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xcecc83d4327d080ee38046c014188d77b7663123#code) changes the signer; only the owner can call it.
- The signer at the block is [0x745d…d541](https://etherscan.io/address/0x745dcabb8fe4e505368736f63cb15765d272d541), an account without code.

## Reviewer notes

### Mechanism

verifySignCashBack (contracts/Marketplace/Marketplace.sol, line 427) recovers a signer on line 429 and tests it on line 429 against the signer it keeps in storage (signerWallet() returns 0x745dcabb8fe4e505368736f63cb15765d272d541). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Marketplace/Marketplace.sol, line 230) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
