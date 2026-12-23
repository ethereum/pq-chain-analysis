---
id: machinepartsmint-f16e5f52-rotate-signer-before-migrating
format: 2
title: 'MachinePartsMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf16e5f52e9974d84c0deea79a281c1199ca8211d'
  name: MachinePartsMint
  code: verified
  code_url: https://etherscan.io/address/0xf16e5f52e9974d84c0deea79a281c1199ca8211d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73ff9875333c2ceb1c812902ccc5f556b6bb6ed0'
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
  source: '0xf16e5f52e9974d84c0deea79a281c1199ca8211d'
  file: contracts/libraries/SignatureProtected.sol
  line: 22
  has: ECDSA.recover(generateHash(packedParams), signature) == signerAddress,
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf16e5f52e9974d84c0deea79a281c1199ca8211d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf16e5f52e9974d84c0deea79a281c1199ca8211d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf16e5f52e9974d84c0deea79a281c1199ca8211d'
  file: contracts/libraries/SignatureProtected.sol
  line: 16
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf16e5f52e9974d84c0deea79a281c1199ca8211d'
  fn: signerAddress()(address)
  is: '0x88d8521e9e8df45b5d5421d90996de005eed81b5'
  says: The signer it keeps in storage is 0x88d8521e9e8df45b5d5421d90996de005eed81b5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x88d8521e9e8df45b5d5421d90996de005eed81b5'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (SignatureProtected.sol:22) compares ECDSA.recover with stored signerAddress 0x88d8\u2026 (no code); owner-only setSignerAddress (line 16) replaces it; no 1271 selector in bytecode."
  claims: "8057fd020f4fdef6c0b3ff95d8f8e451796260e824dd7a06aa6e78a5b3553d99"
related: []
---

## What happens

MachinePartsMint checks an ECDSA signature in validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0xf16e5f52e9974d84c0deea79a281c1199ca8211d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xf16e5f52e9974d84c0deea79a281c1199ca8211d#code) changes the signer; only the owner can call it.
- The signer at the block is [0x88d8…81b5](https://etherscan.io/address/0x88d8521e9e8df45b5d5421d90996de005eed81b5), an account without code.

## Reviewer notes

### Mechanism

validateSignature (contracts/libraries/SignatureProtected.sol, line 20) recovers a signer on line 22 and tests it on line 22 against the signer it keeps in storage (signerAddress() returns 0x88d8521e9e8df45b5d5421d90996de005eed81b5). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/libraries/SignatureProtected.sol, line 16) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
