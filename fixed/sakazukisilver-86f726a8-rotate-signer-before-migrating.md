---
id: sakazukisilver-86f726a8-rotate-signer-before-migrating
format: 2
title: 'SakazukiSilver: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86f726a89af3ccf9e6c37bfea729abec37658ff0'
  name: SakazukiSilver
  code: verified
  code_url: https://etherscan.io/address/0x86f726a89af3ccf9e6c37bfea729abec37658ff0#code
  copies: 3
  family: 43e0c6ee90bd5f27961c2b5cdbc5066b
  upgradeable: 'no'
  admin: '0xc106f75db900bbec8e2e0347ce2906513788a130'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x86f726a89af3ccf9e6c37bfea729abec37658ff0'
  file: contracts/Sakazuki.sol
  line: 287
  has: return ECDSA.recover(hash, signature) == signer;
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x86f726a89af3ccf9e6c37bfea729abec37658ff0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x86f726a89af3ccf9e6c37bfea729abec37658ff0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x86f726a89af3ccf9e6c37bfea729abec37658ff0'
  file: contracts/Sakazuki.sol
  line: 197
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x86f726a89af3ccf9e6c37bfea729abec37658ff0'
  fn: signer()(address)
  is: '0x779d5ea1c261c39de39d1cb825100dd58c42d0b1'
  says: The signer it keeps in storage is 0x779d5ea1c261c39de39d1cb825100dd58c42d0b1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x779d5ea1c261c39de39d1cb825100dd58c42d0b1'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Sakazuki.sol:287 compares ECDSA.recover with the stored signer and the code has no 1271 selector; onlyOwner setSigner (line 197) can replace it; signer 0x779d\u2026d0b1 has no code."
  claims: "f072ff7fea72f238910790a641b3d9eb110c174f886d3bd9852421695702d121"
related: []
---

## What happens

SakazukiSilver checks an ECDSA signature in _verifyHashSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x86f726a89af3ccf9e6c37bfea729abec37658ff0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x86f726a89af3ccf9e6c37bfea729abec37658ff0#code) changes the signer; only the owner can call it.
- The signer at the block is [0x779d…d0b1](https://etherscan.io/address/0x779d5ea1c261c39de39d1cb825100dd58c42d0b1), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/Sakazuki.sol, line 283) recovers a signer on line 287 and tests it on line 287 against the signer it keeps in storage (signer() returns 0x779d5ea1c261c39de39d1cb825100dd58c42d0b1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Sakazuki.sol, line 197) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
