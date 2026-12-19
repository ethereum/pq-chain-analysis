---
id: encryptedstoriesmodule-2f41b9f5-rotate-signer-before-migrating
format: 2
title: 'EncryptedStoriesModule: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f41b9f5cd01912290b49ce948e737517b5a11e6'
  name: EncryptedStoriesModule
  code: verified
  code_url: https://etherscan.io/address/0x2f41b9f5cd01912290b49ce948e737517b5a11e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf19150346166531862d0351715a6167f26a94296'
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
  source: '0x2f41b9f5cd01912290b49ce948e737517b5a11e6'
  file: contracts/Planets/EncryptedStoriesModule.sol
  line: 125
  has: return message.recover(signature) == signer;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2f41b9f5cd01912290b49ce948e737517b5a11e6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2f41b9f5cd01912290b49ce948e737517b5a11e6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2f41b9f5cd01912290b49ce948e737517b5a11e6'
  file: contracts/Planets/EncryptedStoriesModule.sol
  line: 63
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2f41b9f5cd01912290b49ce948e737517b5a11e6'
  fn: signer()(address)
  is: '0xf4f79a615e51ab86e2a95fcd2fe512133d27adc0'
  says: The signer it keeps in storage is 0xf4f79a615e51ab86e2a95fcd2fe512133d27adc0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf4f79a615e51ab86e2a95fcd2fe512133d27adc0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 125 compares ECDSA recover with the stored signer and the code has no 1271 selector; onlyOwner setSigner (line 63) rotates it; the signer 0xf4f7\u2026adc0 has no code and the owner is live."
  claims: "003c770852200a447b3bdd44d7e6305cd6ee17884817a2d25655f6f65fe531fc"
related: []
---

## What happens

EncryptedStoriesModule checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x2f41b9f5cd01912290b49ce948e737517b5a11e6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x2f41b9f5cd01912290b49ce948e737517b5a11e6#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf4f7…adc0](https://etherscan.io/address/0xf4f79a615e51ab86e2a95fcd2fe512133d27adc0), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/Planets/EncryptedStoriesModule.sol, line 119) recovers a signer on line 125 and tests it on line 125 against the signer it keeps in storage (signer() returns 0xf4f79a615e51ab86e2a95fcd2fe512133d27adc0). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Planets/EncryptedStoriesModule.sol, line 63) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
