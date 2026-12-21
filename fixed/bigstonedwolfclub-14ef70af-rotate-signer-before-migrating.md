---
id: bigstonedwolfclub-14ef70af-rotate-signer-before-migrating
format: 2
title: 'BigStonedWolfClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  name: BigStonedWolfClub
  code: verified
  code_url: https://etherscan.io/address/0x14ef70af996c9d437b7b532bd275a94583c7eb0e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5352b6b05ca22af3e8e507290fd19fc36a467290'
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
  source: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  file: BSWC.sol
  line: 50
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  file: BSWC.sol
  line: 143
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale-condition
  source: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  file: BSWC.sol
  line: 99
  has: require(workflow == WorkflowStatus.Presale
  says: presaleMint, the caller of isValidData, runs only in the presale stage
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-closed
  call: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  fn: workflow()(uint8)
  is: 0
  says: The sale stage is the first one, Before, so the presale is closed at the block
  for:
  - what
  - evidence-3
  - notes
- id: presale-setter
  source: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  file: BSWC.sol
  lines:
  - 127
  - 128
  has: function setUpPresale() external onlyOwner { workflow = WorkflowStatus.Presale;
  says: The owner can reopen the presale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  fn: owner()(address)
  is: '0x5352b6b05ca22af3e8e507290fd19fc36a467290'
  says: The owner is an account without code that can reopen the presale and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  file: 'BSWC.sol'
  line: 99
  has: 'require(workflow == WorkflowStatus.Presale, "BSWC: Presale is not started yet!");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  fn: 'workflow()(uint8)'
  is: 0
  says: 'workflow at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  file: 'BSWC.sol'
  lines: [127, 128]
  has: 'function setUpPresale() external onlyOwner { workflow = WorkflowStatus.Presale;'
  says: 'the owner can set the state it needs with setUpPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x14ef70af996c9d437b7b532bd275a94583c7eb0e'
  fn: 'owner()(address)'
  is: '0x5352b6b05ca22af3e8e507290fd19fc36a467290'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidData (BSWC.sol:50) compares an ecrecover result with stored signerAddress, no 1271 selector; onlyOwner setSignerAddress (BSWC.sol:143) and the owner is a live EOA."
  claims: "dad5f7a7116bf966998fbb673b65186b24fc9f8796e25c5c0417ce616bbbfc7e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs the presale stage (BSWC.sol:99) and workflow() is 0 (Before); the owner can reopen it with setUpPresale (line 127)."
  claims: "9fc54fe67b4212ec7ebdd550b11f82422df8374931b77a35ecd9b9e47167215b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (workflow() read; BSWC.sol:99); the owner can reopen it with setUpPresale (line 127); recovery against the signer, no 1271 selector."
  claims: "010d9acec8df69d552031f3afb39ddfdf9dd30f58fd5ef98d031063576b71a4f"
related: []
---

## What happens

BigStonedWolfClub's presaleMint checks the stored signer's ECDSA signature and is shut at the block: workflow is not in the state presaleMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0x14ef70af996c9d437b7b532bd275a94583c7eb0e#code) runs only in the presale stage and recovers the signature with ECDSA against the stored signer.
- At the block workflow is not in the state presaleMint needs; the owner can set the state it needs with [setUpPresale](https://etherscan.io/address/0x14ef70af996c9d437b7b532bd275a94583c7eb0e#code).
- The sale stage is "before"; the owner is [0x5352…7290](https://etherscan.io/address/0x5352b6b05ca22af3e8e507290fd19fc36a467290), an account without code.

## Reviewer notes

### Mechanism

isValidData (BSWC.sol, line 48) recovers a signer on line 50 and tests it on line 50 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (BSWC.sol, line 143) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: workflow() is 0 (Before) and presaleMint (line 99) needs the presale stage. The owner, an account without code that has sent transactions, can reopen it with setUpPresale (line 127); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: workflow() is 0 at the block, so presaleMint reverts (line 99). The owner, an account without code that has sent transactions, can set the state it needs with setUpPresale (line 127); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed presale and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
