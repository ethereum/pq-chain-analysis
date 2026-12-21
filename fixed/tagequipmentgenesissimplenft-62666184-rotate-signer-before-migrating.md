---
id: tagequipmentgenesissimplenft-62666184-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x626661847cb47ac80fc606eabc7311d008f0096b'
  name: TAGEquipmentGenesisSimpleNFT
  code: verified
  code_url: https://etherscan.io/address/0x626661847cb47ac80fc606eabc7311d008f0096b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRedemptionSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x626661847cb47ac80fc606eabc7311d008f0096b'
  file: project/contracts/TAGEquipmentGenesisSimpleNFT.sol
  line: 263
  has: address recovered = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: redeem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x626661847cb47ac80fc606eabc7311d008f0096b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x626661847cb47ac80fc606eabc7311d008f0096b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x626661847cb47ac80fc606eabc7311d008f0096b'
  file: project/contracts/TAGEquipmentGenesisSimpleNFT.sol
  line: 264
  has: if (recovered != redemptionSigner) revert InvalidRedemptionSignature(recovered, redemptionSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x626661847cb47ac80fc606eabc7311d008f0096b'
  file: project/contracts/TAGEquipmentGenesisSimpleNFT.sol
  line: 297
  has: function setRedemptionSigner
  says: setRedemptionSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x626661847cb47ac80fc606eabc7311d008f0096b'
  fn: redemptionSigner()(address)
  is: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
  says: The signer it keeps in storage is 0xe1455e6e48f452f30d5a661b308f4779ab8c91db at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: redeem (line 263-264) recovers via ECDSA against stored redemptionSigner 0xe145\u202691db (no code, nonce 10); onlyOwner setRedemptionSigner (line 297) can rotate it; no 1271 selector."
  claims: "7cbb6144ac26d76b1955484740032b74f2836c9a045872b486b4743c24b45ce9"
related: []
---

## What happens

This contract accepts a call to redeem only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setRedemptionSigner changes the signer.

## Evidence

- [redeem](https://etherscan.io/address/0x626661847cb47ac80fc606eabc7311d008f0096b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRedemptionSigner](https://etherscan.io/address/0x626661847cb47ac80fc606eabc7311d008f0096b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe145…91db](https://etherscan.io/address/0xe1455e6e48f452f30d5a661b308f4779ab8c91db), an account without code.

## Reviewer notes

### Mechanism

redeem (project/contracts/TAGEquipmentGenesisSimpleNFT.sol, line 244) recovers a signer on line 263 and tests it on line 264 against the signer it keeps in storage (redemptionSigner() returns 0xe1455e6e48f452f30d5a661b308f4779ab8c91db). Neither isValidSignature selector is in the code, so that account is never asked. setRedemptionSigner (project/contracts/TAGEquipmentGenesisSimpleNFT.sol, line 297) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
