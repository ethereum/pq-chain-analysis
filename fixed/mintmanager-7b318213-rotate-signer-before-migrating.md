---
id: mintmanager-7b318213-rotate-signer-before-migrating
format: 2
title: 'MintManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b3182132b20623f4c9129d5eb488463422b3832'
  name: MintManager
  code: verified
  code_url: https://etherscan.io/address/0x7b3182132b20623f4c9129d5eb488463422b3832#code
  copies: 1
  upgradeable: 'no'
  admin: '0x628ab21ca1f612cc073327b32dfac941614aa2b6'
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
  source: '0x7b3182132b20623f4c9129d5eb488463422b3832'
  file: MintManager.sol
  line: 57
  has: bytes32 digest = _hashTypedDataV4(_hashVoucher(v)); address recovered = _recover(digest, sig); require(recover
  says: mintWithVoucher recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7b3182132b20623f4c9129d5eb488463422b3832'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b3182132b20623f4c9129d5eb488463422b3832'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7b3182132b20623f4c9129d5eb488463422b3832'
  file: MintManager.sol
  line: 49
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7b3182132b20623f4c9129d5eb488463422b3832'
  fn: signer()(address)
  is: '0x1bb98e05f8589c38b45c21eb263e460ec6112268'
  says: The signer it keeps in storage is 0x1bb98e05f8589c38b45c21eb263e460ec6112268 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1bb98e05f8589c38b45c21eb263e460ec6112268'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintWithVoucher (MintManager.sol:57,74) checks the ecrecover result against the stored signer with no 1271 path; the owner (live EOA) can call setSigner (line 49); the signer has no code."
  claims: "b4457e71bcabb2b90e4070204e7a4564adb21b63095df65eff5e18d73abd5015"
related: []
---

## What happens

MintManager accepts a call to mintWithVoucher only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mintWithVoucher](https://etherscan.io/address/0x7b3182132b20623f4c9129d5eb488463422b3832#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x7b3182132b20623f4c9129d5eb488463422b3832#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1bb9…2268](https://etherscan.io/address/0x1bb98e05f8589c38b45c21eb263e460ec6112268), an account without code.

## Reviewer notes

### Mechanism

mintWithVoucher (MintManager.sol, line 55) recovers a signer on line 57 and tests it on line 57 against the signer it keeps in storage (signer() returns 0x1bb98e05f8589c38b45c21eb263e460ec6112268). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (MintManager.sol, line 49) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
