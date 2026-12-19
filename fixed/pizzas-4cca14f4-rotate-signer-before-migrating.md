---
id: pizzas-4cca14f4-rotate-signer-before-migrating
format: 2
title: 'Pizzas: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cca14f4660f647c39e4675132433fb648df9114'
  name: Pizzas
  code: verified
  code_url: https://etherscan.io/address/0x4cca14f4660f647c39e4675132433fb648df9114#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9f9633d786c984d4656ea5bc8c204d726eadb58'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4cca14f4660f647c39e4675132433fb648df9114'
  file: contracts/pizzaToken.sol
  line: 45
  has: address recoveredAddress = ethSignedMessageHash.recover(signature);
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4cca14f4660f647c39e4675132433fb648df9114'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4cca14f4660f647c39e4675132433fb648df9114'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4cca14f4660f647c39e4675132433fb648df9114'
  file: contracts/pizzaToken.sol
  line: 47
  has: require(recoveredAddress == signerAddress, "Wrong signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4cca14f4660f647c39e4675132433fb648df9114'
  file: contracts/pizzaToken.sol
  line: 75
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4cca14f4660f647c39e4675132433fb648df9114'
  fn: signerAddress()(address)
  is: '0x8e755c8983ecfbc9998f5b67f3608e28522e57f4'
  says: The signer it keeps in storage is 0x8e755c8983ecfbc9998f5b67f3608e28522e57f4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8e755c8983ecfbc9998f5b67f3608e28522e57f4'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (pizzaToken.sol:45-47) accepts only an ECDSA recovery matching stored signerAddress (code-less EOA), with no 1271 path; owner-only setSignerAddress (line 75) can replace it."
  claims: "dea0c60417f50d5aa06acd6fc874f55b1d531bf4ff2a3d366f883138bce36f33"
related: []
---

## What happens

Pizzas accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0x4cca14f4660f647c39e4675132433fb648df9114#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x4cca14f4660f647c39e4675132433fb648df9114#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8e75…57f4](https://etherscan.io/address/0x8e755c8983ecfbc9998f5b67f3608e28522e57f4), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/pizzaToken.sol, line 30) recovers a signer on line 45 and tests it on line 47 against the signer it keeps in storage (signerAddress() returns 0x8e755c8983ecfbc9998f5b67f3608e28522e57f4). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/pizzaToken.sol, line 75) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
