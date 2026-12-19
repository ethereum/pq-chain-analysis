---
id: famousapemovieclub-2a171176-rotate-signer-before-migrating
format: 2
title: 'FamousApeMovieClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  name: FamousApeMovieClub
  code: verified
  code_url: https://etherscan.io/address/0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3#code
  copies: 2
  family: 5c5aed57fc5f3da3b70707275f24bb22
  upgradeable: 'no'
  admin: '0x6b7426623eec529b15184697e697e930026979ec'
value:
  usd: 217
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  file: contracts/FamousApeMovieClub.sol
  line: 52
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  file: contracts/FamousApeMovieClub.sol
  line: 145
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x454359b0ba79eec5331de58077af2b2b2576639f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  file: 'FamousApeMovieClub.sol'
  line: 101
  has: 'require(workflow == WorkflowStatus.Presale, "FamousApe: Presale is not started yet!");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  fn: 'workflow()(uint8)'
  is: 2
  says: 'workflow at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  file: 'FamousApeMovieClub.sol'
  lines: [129, 130]
  has: 'function setUpPresale() external onlyOwner { workflow = WorkflowStatus.Presale;'
  says: 'the owner can set the state it needs with setUpPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3'
  fn: 'owner()(address)'
  is: '0x6b7426623eec529b15184697e697e930026979ec'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (workflow() read; FamousApeMovieClub.sol:101); the owner can reopen it with setUpPresale (line 129); recovery against the signer, no 1271 selector."
  claims: "b5aa7fe9401a0c9a88baeeeb5b329f22ee58a415ffcf97af4b14e458250bf756"
related: []
---

## What happens

FamousApeMovieClub's presaleMint checks the stored signer's ECDSA signature and is shut at the block: workflow is not in the state presaleMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [isValidData](https://etherscan.io/address/0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setUpPresale](https://etherscan.io/address/0x2a171176a9ad54b86a4a6638b1d5126fb7f83ae3#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x4543…639f](https://etherscan.io/address/0x454359b0ba79eec5331de58077af2b2b2576639f), an account without code.

## Reviewer notes

### Mechanism

isValidData (contracts/FamousApeMovieClub.sol, line 50) recovers a signer on line 52 and tests it on line 52 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/FamousApeMovieClub.sol, line 145) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: workflow() is 2 at the block, so presaleMint reverts (line 101). The owner, an account without code that has sent transactions, can set the state it needs with setUpPresale (line 129); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
