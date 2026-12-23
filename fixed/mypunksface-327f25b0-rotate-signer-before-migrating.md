---
id: mypunksface-327f25b0-rotate-signer-before-migrating
format: 2
title: 'MyPunksFace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The face sale is sold out. If the admin raises the amount, a signer with real code breaks face claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  name: MyPunksFace
  code: verified
  code_url: https://etherscan.io/address/0x327f25b05a291817fd10bab26053f0eb66c16158#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  file: contracts/MyPunksFace.sol
  line: 364
  has: address signer = messageHash.toEthSignedMessageHash().recover(
  says: isMsgValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  file: contracts/MyPunksFace.sol
  line: 367
  has: return cSigner == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  file: contracts/MyPunksFace.sol
  line: 370
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  fn: cSigner()(address)
  is: '0xab0fa36e0c5d9a386cbe369ffa123c731194b2de'
  says: The signer it keeps in storage is 0xab0fa36e0c5d9a386cbe369ffa123c731194b2de at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xab0fa36e0c5d9a386cbe369ffa123c731194b2de'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  file: 'contracts/MyPunksFace.sol'
  lines:
  - 91
  - 93
  has: '(faceSale.amountMinted < faceSale.amountSale) &&'
  says: 'claimFace, the signed entry, reverts unless the face sale has room'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  fn: 'faceSale()(uint32,uint256,uint256,uint256,bool)'
  is:
  - 1646528400
  - 3333
  - 3333
  - 2
  - true
  says: 'At the block the face sale has 3333 of 3333 minted'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  file: 'contracts/MyPunksFace.sol'
  lines:
  - 288
  - 301
  has: ') external onlyRole(DEFAULT_ADMIN_ROLE) {'
  says: 'setFaceSale resets the face-sale amounts and needs the admin role'
  for:
  - what
  - evidence-2
  - notes
- id: admin
  call: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf646c67ef0858e3d5183bdd9f719f83a0ce2799e'
  is: true
  says: 'The deployer holds DEFAULT_ADMIN_ROLE'
  for:
  - what
  - evidence-2
  - notes
- id: room
  call: '0x327f25b05a291817fd10bab26053f0eb66c16158'
  fn: 'totalSupply()(uint256)'
  is: 3339
  says: 'totalSupply is 3339, below the collection size of 9999'
  for:
  - notes
- id: deployer-code
  code: '0xf646c67ef0858e3d5183bdd9f719f83a0ce2799e'
  is: 'empty'
  says: 'The admin is an account without code'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: claimFace needs amountMinted < amountSale (line 92) and faceSale has 3333 of 3333; setFaceSale is onlyRole(DEFAULT_ADMIN_ROLE) and the deployer, an account without code, holds it; totalSupply 3339 is below collectionSize. Every claim is backed."
  claims: "77de4558f068e9fc17aaf62a6659cec144ef1671ddf47df486d03bb3df96acd6"
related: []
---

## What happens

MyPunksFace checks the stored signer's ECDSA signature for face claims, but the face sale's 3,333 are claimed. The admin can raise the amount; then a signer that takes real code breaks face claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isMsgValid](https://etherscan.io/address/0x327f25b05a291817fd10bab26053f0eb66c16158#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setFaceSale](https://etherscan.io/address/0x327f25b05a291817fd10bab26053f0eb66c16158#code) change the signer and raise the face-sale amount, which is reached; only the admin role can call them.
- The signer at the block is [0xab0f…b2de](https://etherscan.io/address/0xab0fa36e0c5d9a386cbe369ffa123c731194b2de), an account without code.

## Reviewer notes

### Mechanism

isMsgValid (contracts/MyPunksFace.sol, line 360) recovers a signer on line 364 and tests it on line 367 against the signer it keeps in storage (cSigner() returns 0xab0fa36e0c5d9a386cbe369ffa123c731194b2de). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MyPunksFace.sol, line 370) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: faceSale() has 3333 of 3333 minted, so claimFace, the signed entry, reverts at lines 91-93. setFaceSale (line 288) needs DEFAULT_ADMIN_ROLE, which the deployer 0xf646...799e, an account without code that has sent transactions, holds; totalSupply (3339) is below the collection size, so a higher amount reopens claims. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
