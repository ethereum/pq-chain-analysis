---
id: asuraminter-b341602a-rotate-signer-before-migrating
format: 2
title: 'AsuraMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every sale window ended in July 2022. If the owner sets new windows, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  name: AsuraMinter
  code: verified
  code_url: https://etherscan.io/address/0xb341602a92678dfcba366b261c0e3a19ba800b45#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9fa894d91d76daa2338de489d18795d81029523a'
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
  source: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  file: contracts/AsuraMinter.sol
  line: 310
  has: return ECDSA.recover(_signedHash, _sig) == signerAddress;
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  file: contracts/AsuraMinter.sol
  line: 313
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  fn: signerAddress()(address)
  is: '0xf412cb3ece5790624019e27f4b365f9377b6272a'
  says: The signer it keeps in storage is 0xf412cb3ece5790624019e27f4b365f9377b6272a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf412cb3ece5790624019e27f4b365f9377b6272a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  file: 'contracts/AsuraMinter.sol'
  lines:
  - 115
  - 118
  has: 'block.timestamp < saleStatus.phaseOneTimestampStart ||'
  says: 'mintPhaseOne, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  fn: 'saleStatus()(uint256,uint256,uint256,uint256,uint256,uint256)'
  is:
  - 1658930400
  - 1658934000
  - 1658934000
  - 1658955600
  - 1658930400
  - 1658930400
  says: 'At the block the phase-one, phase-two and public windows all end by 1658955600, in July 2022'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  file: 'contracts/AsuraMinter.sol'
  lines:
  - 230
  - 231
  has: 'function setSaleStatus(SaleStatus memory _saleStatus) external onlyOwner {'
  says: 'The owner can set new windows with setSaleStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb341602a92678dfcba366b261c0e3a19ba800b45'
  fn: 'owner()(address)'
  is: '0x9fa894d91d76daa2338de489d18795d81029523a'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (AsuraMinter.sol:310) compares ECDSA.recover with stored signerAddress 0xf412\u2026 (no code); no 1271 selector; owner-only setSignerAddress (line 313) can rotate it."
  claims: "e0ac99f3e7ae37d76e892c85922059d3a3faadeaf31b9b153ebc2e4adc23ba8e"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: mintPhaseOne, the signed entry, reverts unless this guard holds; At the block the phase-one, phase-two and public windows all end by 1658955600, in July 2022; The owner can set new windows with setSaleStatus; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "075721baf8dac236627fc9dd4ba41b860534ab879201bbe54d69e8c65f5f7ca7"
related: []
---

## What happens

AsuraMinter checks the signer's ECDSA signature for signed mints, but every sale window ended in July 2022. The owner can set new windows; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateSignature](https://etherscan.io/address/0xb341602a92678dfcba366b261c0e3a19ba800b45#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSaleStatus](https://etherscan.io/address/0xb341602a92678dfcba366b261c0e3a19ba800b45#code) change the signer and set new sale windows; every window ended in July 2022; only the owner can call them.
- The signer at the block is [0xf412…272a](https://etherscan.io/address/0xf412cb3ece5790624019e27f4b365f9377b6272a), an account without code.

## Reviewer notes

### Mechanism

validateSignature (contracts/AsuraMinter.sol, line 305) recovers a signer on line 310 and tests it on line 310 against the signer it keeps in storage (signerAddress() returns 0xf412cb3ece5790624019e27f4b365f9377b6272a). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/AsuraMinter.sol, line 313) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() ends the phase-one, phase-two and public windows by 1658955600, in July 2022, so mintPhaseOne, the signed entry, reverts at lines 115-118, and the other signed mints the same way. The owner, an account without code that has sent transactions, can set new windows with setSaleStatus (line 230); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
