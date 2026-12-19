---
id: encryptedgods-8256709c-rotate-signer-before-migrating
format: 2
title: 'EncryptedGods: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8256709c113752dedda0109dfd04ad210bfc4118'
  name: EncryptedGods
  code: verified
  code_url: https://etherscan.io/address/0x8256709c113752dedda0109dfd04ad210bfc4118#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75eee4d5687e1600f034ea6e8e7d523feb418556'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeDeployer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8256709c113752dedda0109dfd04ad210bfc4118'
  file: contracts/EncryptedGods.sol
  line: 183
  has: return deployer == _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8256709c113752dedda0109dfd04ad210bfc4118'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8256709c113752dedda0109dfd04ad210bfc4118'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8256709c113752dedda0109dfd04ad210bfc4118'
  file: contracts/EncryptedGods.sol
  line: 99
  has: function changeDeployer
  says: changeDeployer changes the signer
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAddressSigner (EncryptedGods.sol:183) compares ECDSA recover with stored deployer, no 1271 selector; onlyOwner changeDeployer (line 99) rotates it and the owner is a live EOA."
  claims: "f8990446ff21f6b57c0dc6d43ce0f3554c4f691ee02a257915a3a9a8cc24d0fa"
related: []
---

## What happens

EncryptedGods checks an ECDSA signature in verifyAddressSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeDeployer changes the signer.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x8256709c113752dedda0109dfd04ad210bfc4118#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeDeployer](https://etherscan.io/address/0x8256709c113752dedda0109dfd04ad210bfc4118#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/EncryptedGods.sol, line 182) recovers a signer on line 183 and tests it on line 183 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeDeployer (contracts/EncryptedGods.sol, line 99) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
