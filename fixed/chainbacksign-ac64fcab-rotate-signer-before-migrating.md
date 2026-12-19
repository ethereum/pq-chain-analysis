---
id: chainbacksign-ac64fcab-rotate-signer-before-migrating
format: 2
title: 'ChainbackSign: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac64fcab932382005e6d6f13a88dc5455ecc85a2'
  name: ChainbackSign
  code: verified
  code_url: https://etherscan.io/address/0xac64fcab932382005e6d6f13a88dc5455ecc85a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2aede79d046b1a7975fb830af0a820526dc894e2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateServerAdminAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xac64fcab932382005e6d6f13a88dc5455ecc85a2'
  file: contracts/ChainbackSign.sol
  line: 175
  has: ECDSA.recover(ethSignedMessageHash, signature) == _serverAdminAddress,
  says: enableChainbackSign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xac64fcab932382005e6d6f13a88dc5455ecc85a2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xac64fcab932382005e6d6f13a88dc5455ecc85a2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xac64fcab932382005e6d6f13a88dc5455ecc85a2'
  file: contracts/ChainbackSign.sol
  line: 135
  has: function updateServerAdminAddress
  says: updateServerAdminAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xac64fcab932382005e6d6f13a88dc5455ecc85a2'
  fn: getServerAdminAddress()(address)
  is: '0xf2f0504b8e1cafc2d9023c3b7fa533b418863b4e'
  says: The signer it keeps in storage is 0xf2f0504b8e1cafc2d9023c3b7fa533b418863b4e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf2f0504b8e1cafc2d9023c3b7fa533b418863b4e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 175 checks the ECDSA.recover result against the stored _serverAdminAddress. updateServerAdminAddress (line 135, onlyOwner) replaces it, and the signer 0xf2f0\u20263b4e has no code."
  claims: "72ecb511b160ba567fffe31cb6d77d416ce34fd1d43b06bd1cdeec7efa82fb7e"
related: []
---

## What happens

ChainbackSign accepts a call to enableChainbackSign only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateServerAdminAddress changes the signer.

## Evidence

- [enableChainbackSign](https://etherscan.io/address/0xac64fcab932382005e6d6f13a88dc5455ecc85a2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateServerAdminAddress](https://etherscan.io/address/0xac64fcab932382005e6d6f13a88dc5455ecc85a2#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf2f0…3b4e](https://etherscan.io/address/0xf2f0504b8e1cafc2d9023c3b7fa533b418863b4e), an account without code.

## Reviewer notes

### Mechanism

enableChainbackSign (contracts/ChainbackSign.sol, line 155) recovers a signer on line 175 and tests it on line 175 against the signer it keeps in storage (getServerAdminAddress() returns 0xf2f0504b8e1cafc2d9023c3b7fa533b418863b4e). Neither isValidSignature selector is in the code, so that account is never asked. updateServerAdminAddress (contracts/ChainbackSign.sol, line 135) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
