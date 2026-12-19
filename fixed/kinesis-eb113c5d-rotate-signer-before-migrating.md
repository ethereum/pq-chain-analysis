---
id: kinesis-eb113c5d-rotate-signer-before-migrating
format: 2
title: 'Kinesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No project''s cap fits the contract''s 5,164 tokens. If a cap is raised, a signer with real code breaks mint; replace it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  name: Kinesis
  code: verified
  code_url: https://etherscan.io/address/0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20a61252cf47cc71afea0728d139fd490e812fa2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 69
impact: liveness
action: Replace the signer with updateSigningWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  file: contracts/KINESIS.sol
  line: 1817
  has: return _signerAddress == hash.recover(signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  file: contracts/KINESIS.sol
  line: 2057
  has: function updateSigningWallet
  says: updateSigningWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: _signerAddress()(address)
  is: '0x4d39a464e3d2441dc3e95af45733d749883f0dc4'
  says: The signer it keeps in storage is 0x4d39a464e3d2441dc3e95af45733d749883f0dc4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4d39a464e3d2441dc3e95af45733d749883f0dc4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-cap-cond
  source: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  file: contracts/KINESIS.sol
  line: 1828
  has: 'require(totalSupply() + tokenQuantity <= projects[_projectId].maxInvocations'
  says: mint compares the contract's supply with the project's cap
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-supply
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: totalSupply()(uint256)
  is: '5164'
  says: The contract holds 5,164 tokens
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-projects
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: nextProjectId()(uint256)
  is: '2'
  says: Two projects exist
  for:
  - what
  - notes
- id: d-p0
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: 'projectTokenInfo(uint256)(address,uint256,uint256,uint256,bool,address,uint256,bool,uint256,bool)'
  args:
  - 0
  is: 
  - '0x20a61252cf47cc71afea0728d139fd490e812fa2'
  - '50000000000000000'
  - '3600'
  - '3600'
  - false
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - false
  - '1'
  - false
  says: Project 0's cap is 3,600
  for:
  - what
  - evidence-3
  - notes
- id: d-p1
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: 'projectTokenInfo(uint256)(address,uint256,uint256,uint256,bool,address,uint256,bool,uint256,bool)'
  args:
  - 1
  is: 
  - '0x20a61252cf47cc71afea0728d139fd490e812fa2'
  - '100000000000000000'
  - '1564'
  - '1600'
  - true
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - false
  - '1'
  - false
  says: Project 1's cap is 1,600
  for:
  - what
  - evidence-3
  - notes
- id: d-p1-unlocked
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: 'projectScriptInfo(uint256)(uint256,uint256,bool,bool)'
  args:
  - 1
  is: 
  - '1'
  - '1'
  - false
  - true
  says: Project 1 is unlocked (and paused)
  for:
  - notes
- id: d-setter
  source: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  file: contracts/KINESIS.sol
  line: 2025
  has: 'function updateProjectMaxInvocations(uint256 _projectId, uint256 _maxInvocations) onlyUnlocked(_projectId) onlyArtistOrAuthorized(_projectId)'
  says: The artist or an authorized account can raise an unlocked project's cap
  for:
  - what
  - evidence-2
  - notes
- id: d-add
  source: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  file: contracts/KINESIS.sol
  line: 1969
  has: 'function addProject('
  says: An authorized account can add a project
  for:
  - what
  - evidence-2
  - notes
- id: d-admin
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: admin()(address)
  is: '0x20a61252cf47cc71afea0728d139fd490e812fa2'
  says: The admin
  for:
  - evidence-3
  - notes
- id: d-authorized
  call: '0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a'
  fn: isAuthorized(address)(bool)
  args:
  - '0x20a61252cf47cc71afea0728d139fd490e812fa2'
  is: true
  says: The admin is authorized
  for:
  - what
  - notes
- id: d-owner-code
  code: '0x20a61252cf47cc71afea0728d139fd490e812fa2'
  is: empty
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0x20a61252cf47cc71afea0728d139fd490e812fa2'
  min: 31
  says: The owner has sent transactions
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchAddressSigner (KINESIS.sol:1817) is the only recovery; supply 5164 exceeds both caps (3600, 1600); project 1 is unlocked and its artist is authorized"
  claims: "6ae3144c21bedc54292483bcfcdba78c47eb96cdb7e6bcf23b63272a6a17f888"
related: []
---

## What happens

Kinesis's mint, its only signed function, is dormant: it compares the contract's 5,164 tokens with a project's cap, and both caps (3,600 and 1,600) are lower. The artist can raise project 1's cap or add a project; mint then needs the stored signer's ECDSA signature and fails if it has real code.

## Evidence

- [mint](https://etherscan.io/address/0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a#code) checks an ECDSA signature against the stored signer and needs the contract's supply plus the quantity within the project's cap.
- [updateProjectMaxInvocations and addProject](https://etherscan.io/address/0xeb113c5d09bfc3a7b27a75da4432fb3484f90c6a#code) raise a cap or add a project; the artist or an authorized account can call them.
- Supply is 5,164; caps are 3,600 and 1,600; the admin and artist is [0x20a6…2fa2](https://etherscan.io/address/0x20a61252cf47cc71afea0728d139fd490e812fa2), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/KINESIS.sol, line 1816) recovers a signer on line 1817 and tests it on line 1817 against the signer it keeps in storage (_signerAddress() returns 0x4d39a464e3d2441dc3e95af45733d749883f0dc4). Neither isValidSignature selector is in the code, so that account is never asked. updateSigningWallet (contracts/KINESIS.sol, line 2057) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (line 1828) needs totalSupply() plus the quantity within the project's maxInvocations; totalSupply is 5,164, project 0's cap 3,600 and project 1's 1,600 (nextProjectId 2). Project 1 is unlocked; its artist, also admin and authorized, an account without code that has sent transactions, can raise its cap (line 2025) or add a project (line 1969); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the project caps below the contract's supply, and the artist's updateProjectMaxInvocations and addProject that reopen it; migration notice and rating stand.
