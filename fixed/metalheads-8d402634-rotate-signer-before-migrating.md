---
id: metalheads-8d402634-rotate-signer-before-migrating
format: 2
title: 'MetalHeads: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The public sale is off. If the owner turns it on, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  name: MetalHeads
  code: verified
  code_url: https://etherscan.io/address/0x8d4026344b22fdc85722053b4f5c0e165b21d7b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeba30991758edd248f28a26a6cb45a86a1475846'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  file: contracts/MetalHeads.sol
  line: 217
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  file: contracts/MetalHeads.sol
  line: 212
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5583a82bd7895fe8f41650a158714dab2d46441d'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  file: 'contracts/MetalHeads.sol'
  line: 192
  has: 'require(isPublicSaleActive, ''Public Sale inactive'');'
  says: 'publicSalePurchase, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  fn: 'isPublicSaleActive()(bool)'
  is: false
  says: 'At the block isPublicSaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  file: 'contracts/MetalHeads.sol'
  lines:
  - 182
  - 183
  has: 'function setIsPublicSaleActive(bool _isPublicSaleActive) external onlyOwner {'
  says: 'The owner can turn it on with setIsPublicSaleActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8d4026344b22fdc85722053b4f5c0e165b21d7b5'
  fn: 'owner()(address)'
  is: '0xeba30991758edd248f28a26a6cb45a86a1475846'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isPublicSaleActive, ''Public Sale inactive'');') that fails at the block ( fn: 'isPublicSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setIsPublicSaleActive(bool _isPublicSaleActive) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "c5170fa2ca287491d5c4698a5b8d0262316ff0f00db8a5f496dd0f3450f4c4f8"
related: []
---

## What happens

MetalHeads checks the signer's ECDSA signature for signed purchases, but the public sale is off. The owner can turn it on; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x8d4026344b22fdc85722053b4f5c0e165b21d7b5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setIsPublicSaleActive](https://etherscan.io/address/0x8d4026344b22fdc85722053b4f5c0e165b21d7b5#code) change the signer and turn the public sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x5583…441d](https://etherscan.io/address/0x5583a82bd7895fe8f41650a158714dab2d46441d), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/MetalHeads.sol, line 216) recovers a signer on line 217 and tests it on line 217 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/MetalHeads.sol, line 212) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPublicSaleActive() is false, so publicSalePurchase, the signed entry, reverts at line 192. The owner, an account without code that has sent transactions, can turn it on with setIsPublicSaleActive (line 182); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
