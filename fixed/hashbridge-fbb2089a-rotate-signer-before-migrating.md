---
id: hashbridge-fbb2089a-rotate-signer-before-migrating
format: 2
title: 'HashBridge: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  name: HashBridge
  code: verified
  code_url: https://etherscan.io/address/0xfbb2089a40488449ed2440740185bf1041eb50fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x495d9979cc0b0d0e673284e63271e3794b46211a'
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
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 166
  has: address[] memory signList = _recoverAddresses(hash, _sign);
  says: _verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 56
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  fn: signer()(address)
  is: '0xc534d992277418b2fbfe6183e8c4796ad2565bcc'
  says: The signer it keeps in storage is 0xc534d992277418b2fbfe6183e8c4796ad2565bcc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc534d992277418b2fbfe6183e8c4796ad2565bcc'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySign (HashBridge.sol:164-168) ecrecovers and compares to stored signer with no 1271 path; changeSigner (line 56) is onlyOwner with a live EOA owner; signer 0xc534\u20265bcc has no code."
  claims: "6a6895d7f05d8ea797725c42a1bff7c7d3f323a88eb09a922a90fa036c23fe9d"
related: []
---

## What happens

HashBridge checks an ECDSA signature in _verifySign and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [_verifySign](https://etherscan.io/address/0xfbb2089a40488449ed2440740185bf1041eb50fb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xfbb2089a40488449ed2440740185bf1041eb50fb#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc534…5bcc](https://etherscan.io/address/0xc534d992277418b2fbfe6183e8c4796ad2565bcc), an account without code.

## Reviewer notes

### Mechanism

_verifySign (HashBridge.sol, line 164) recovers a signer on line 166 and tests it on line 166 against the signer it keeps in storage (signer() returns 0xc534d992277418b2fbfe6183e8c4796ad2565bcc). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (HashBridge.sol, line 56) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
