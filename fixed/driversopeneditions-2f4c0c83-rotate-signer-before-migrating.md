---
id: driversopeneditions-2f4c0c83-rotate-signer-before-migrating
format: 2
title: 'DriversOpenEditions: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Both signed editions have ended. The owner can change their sale times and replace the signer."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  name: DriversOpenEditions
  code: verified
  code_url: https://etherscan.io/address/0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/ERC1155Base.sol
  line: 202
  has: address addr = ECDSA.recover(digest, data.signature);
  says: _verifyMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/ERC1155Base.sol
  line: 203
  has: return approvedSigners[addr] && addr != address(0);
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/ERC1155Base.sol
  line: 217
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/DriversOpenEditions.sol
  line: 162
  has: tokenData.requiresSig
  says: This edition requires a signature
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/DriversOpenEditions.sol
  line: 193
  has: block.timestamp > tokenData.endTime
  says: An expired edition cannot be collected
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/DriversOpenEditions.sol
  line: 313
  has: external onlyOwnerOrAdmin
  says: The owner or an admin sets the sale times
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/DriversOpenEditions.sol
  line: 329
  has: tokenData.endTime = endTime
  says: The setter changes the end time
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  file: packages/contracts/src/DriversOpenEditions.sol
  line: 330
  has: _idToTokenData[id] = tokenData
  says: The change is stored for that ID
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  fn: tokenRequiresOffChainSignatureToMint(uint256)(bool)
  args:
  - 3
  is: true
  says: This edition needs a signature
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  fn: tokenEndTime(uint256)(uint256)
  args:
  - 3
  is: 1677175200
  says: This edition has ended
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  fn: tokenRequiresOffChainSignatureToMint(uint256)(bool)
  args:
  - 4
  is: true
  says: This edition needs a signature
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  fn: tokenEndTime(uint256)(uint256)
  args:
  - 4
  is: 1677175200
  says: This edition has ended
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-10
  call: '0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd'
  fn: owner()(address)
  is: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed editions have ended. The owner can change their sale times and replace the signer."
  claims: "5f94c58b07178d03f3a2e45cfdb283464594ee3f65e1e9cbbf38a655330bfbdb"
related: []
---

## What happens

DriversOpenEditions refuses signed collections for editions 3 and 4 because their sale windows have ended. The owner can reset their sale times. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- The [collection function](https://etherscan.io/address/0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd#code) reads the selected edition’s signature requirement and sale end time.
- [setSigner](https://etherscan.io/address/0x2f4c0c83ef2c39d269c3f4fa12c5bd04bf16bddd#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

_verifyMintSignature (packages/contracts/src/ERC1155Base.sol, line 174) recovers a signer on line 202 and tests it on line 203 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (packages/contracts/src/ERC1155Base.sol, line 217) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The two TokenDataAdded records are editions 3 and 4. Both require signatures and ended at 1677175200.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
