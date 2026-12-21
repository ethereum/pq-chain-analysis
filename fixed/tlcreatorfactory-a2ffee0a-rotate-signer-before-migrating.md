---
id: tlcreatorfactory-a2ffee0a-rotate-signer-before-migrating
format: 2
title: 'TLCreatorFactory: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2ffee0a4c874dae7ea475eb3e329295df8e7609'
  name: TLCreatorFactory
  code: verified
  code_url: https://etherscan.io/address/0xa2ffee0a4c874dae7ea475eb3e329295df8e7609#code
  copies: 2
  family: ae20b2fd28e596ce5c99e6f9047dcbb6
  admin: '0x77fbc2b14d457d0b02b2972d5350d6002c2df8bc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateAuthorizedAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa2ffee0a4c874dae7ea475eb3e329295df8e7609'
  file: contracts/TLCreatorFactory.sol
  line: 110
  has: .recover(signature);
  says: createProxyContract recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa2ffee0a4c874dae7ea475eb3e329295df8e7609'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa2ffee0a4c874dae7ea475eb3e329295df8e7609'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa2ffee0a4c874dae7ea475eb3e329295df8e7609'
  file: contracts/TLCreatorFactory.sol
  line: 112
  has: if (signer != authorizedAddress) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa2ffee0a4c874dae7ea475eb3e329295df8e7609'
  file: contracts/TLCreatorFactory.sol
  line: 84
  has: function updateAuthorizedAddress
  says: updateAuthorizedAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa2ffee0a4c874dae7ea475eb3e329295df8e7609'
  fn: authorizedAddress()(address)
  is: '0x0bf16c7ff108480da8545046143d1add3b1927e6'
  says: The signer it keeps in storage is 0x0bf16c7ff108480da8545046143d1add3b1927e6 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0bf16c7ff108480da8545046143d1add3b1927e6'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: createProxyContract checks the ECDSA-recovered address against the stored authorizedAddress (lines 110-112), and the owner can replace it with updateAuthorizedAddress (line 84). The signer 0x0bf1\u202627e6 has no code."
  claims: "3748a97aaca730e82764c0368c8a6606dcbf50eaf3e4096eca7af2849e9ddbad"
related: []
---

## What happens

TLCreatorFactory accepts a call to createProxyContract only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateAuthorizedAddress changes the signer.

## Evidence

- [createProxyContract](https://etherscan.io/address/0xa2ffee0a4c874dae7ea475eb3e329295df8e7609#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateAuthorizedAddress](https://etherscan.io/address/0xa2ffee0a4c874dae7ea475eb3e329295df8e7609#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0bf1…27e6](https://etherscan.io/address/0x0bf16c7ff108480da8545046143d1add3b1927e6), an account without code.

## Reviewer notes

### Mechanism

createProxyContract (contracts/TLCreatorFactory.sol, line 99) recovers a signer on line 110 and tests it on line 112 against the signer it keeps in storage (authorizedAddress() returns 0x0bf16c7ff108480da8545046143d1add3b1927e6). Neither isValidSignature selector is in the code, so that account is never asked. updateAuthorizedAddress (contracts/TLCreatorFactory.sol, line 84) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
