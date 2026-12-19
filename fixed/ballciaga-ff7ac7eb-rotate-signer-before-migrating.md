---
id: ballciaga-ff7ac7eb-rotate-signer-before-migrating
format: 2
title: 'Ballciaga: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d'
  name: Ballciaga
  code: verified
  code_url: https://etherscan.io/address/0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5843c3dfea08b1244b7a2f4e1e516db798174251'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d'
  file: contracts/Ballciaga.sol
  line: 174
  has: address recoveredAddr = recoverSigner(message, signature);
  says: claimContributionPack recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d'
  file: contracts/Ballciaga.sol
  line: 175
  has: require(recoveredAddr == authorizer, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d'
  file: contracts/Authorizer.sol
  line: 12
  has: function setAuthorizer
  says: setAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d'
  fn: authorizer()(address)
  is: '0x959b64e3b9064ea690c650809c33366d3c3fa816'
  says: The signer it keeps in storage is 0x959b64e3b9064ea690c650809c33366d3c3fa816 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x959b64e3b9064ea690c650809c33366d3c3fa816'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimContributionPack (Ballciaga.sol:174-175) accepts only ecrecover == stored authorizer, which has no code; setAuthorizer (Authorizer.sol:12) is onlyOwner and the owner is a live EOA."
  claims: "871d086cafbb92fd16d987e099023db065455f90dce897376bfe120d177e0160"
related: []
---

## What happens

Ballciaga accepts a call to claimContributionPack only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizer changes the signer.

## Evidence

- [claimContributionPack](https://etherscan.io/address/0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizer](https://etherscan.io/address/0xff7ac7eb23d66ddf43ccb2c44bf07635e3abd01d#code) changes the signer; only the owner can call it.
- The signer at the block is [0x959b…a816](https://etherscan.io/address/0x959b64e3b9064ea690c650809c33366d3c3fa816), an account without code.

## Reviewer notes

### Mechanism

claimContributionPack (contracts/Ballciaga.sol, line 161) recovers a signer on line 174 and tests it on line 175 against the signer it keeps in storage (authorizer() returns 0x959b64e3b9064ea690c650809c33366d3c3fa816). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizer (contracts/Authorizer.sol, line 12) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
