---
id: utilitiesinteractions-83f231f7-rotate-signer-before-migrating
format: 2
title: 'UtilitiesInteractions: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  name: UtilitiesInteractions
  code: verified
  code_url: https://etherscan.io/address/0x83f231f7e90cb379ca6573a5ba66286f6836fd86#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  file: contracts/UtilitiesInteractions.sol
  line: 533
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  file: contracts/UtilitiesInteractions.sol
  line: 535
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  file: contracts/UtilitiesInteractions.sol
  line: 466
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  fn: secret()(address)
  is: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
  says: The signer it keeps in storage is 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: calls-claim
  source: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  file: contracts/UtilitiesInteractions.sol
  line: 432
  has: masterContract.claim(msg.sender, amount);
  says: withdrawFromBank ends in a call to the master contract
  for:
  - what
  - evidence-1
  - notes
- id: calls-burn
  source: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  file: contracts/UtilitiesInteractions.sol
  line: 329
  has: masterContract.burn(utilityId, 1);
  says: replenishBreedings calls the master contract
  for:
  - what
  - evidence-1
  - notes
- id: calls-airdrop
  source: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  file: contracts/UtilitiesInteractions.sol
  line: 390
  has: masterContract.airdrop(msg.sender, amounts[i], utilityIds[i]);
  says: mintUtilities calls the master contract for every utility it mints
  for:
  - what
  - evidence-1
  - notes
- id: calls-teen-burn
  source: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  file: contracts/UtilitiesInteractions.sol
  line: 447
  has: bapTeenBulls.burnTeenBull(tokenId);
  says: teenResurrect and offChainMergeOrb burn a Teen Bull through the Teen Bulls contract
  for:
  - what
  - evidence-1
  - notes
- id: master
  call: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  fn: masterContract()(address)
  is: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  says: the master contract it calls
  for:
  - what
  - evidence-2
  - notes
- id: auth-condition
  source: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  file: contracts/MasterContract.sol
  line: 40
  has: require(isAuthorized[msg.sender], "Not Authorized");
  says: the master contract's claim, burn and airdrop accept only authorized callers
  for:
  - what
  - evidence-2
  - notes
- id: auth-now
  call: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  fn: isAuthorized(address)(bool)
  args:
  - '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  is: false
  says: this contract is not authorized at the master contract at the block
  for:
  - what
  - evidence-2
  - notes
- id: auth-setter
  source: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  file: contracts/MasterContract.sol
  lines:
  - 109
  - 110
  has: function setAuthorized(address operator, bool status) external onlyOwner { isAuthorized[operator] = status;
  says: the master contract's owner can authorize this contract again
  for:
  - what
  - evidence-2
  - notes
- id: master-owner
  call: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  fn: owner()(address)
  is: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  says: the master contract's owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: teens
  call: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  fn: bapTeenBulls()(address)
  is: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  says: the Teen Bulls contract it calls
  for:
  - what
  - notes
- id: teen-condition
  source: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  file: contracts/BAPTeenBulls.sol
  line: 40
  has: function burnTeenBull(uint256 tokenId) external onlyOrchestrator {
  says: only the orchestrator may burn a Teen Bull
  for:
  - what
  - notes
- id: orchestrator
  call: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  fn: orchestrator()(address)
  is: '0xecc094e20561001cabbe63fe9e6c2d3081dea271'
  says: the orchestrator at the block is another contract, not this one
  for:
  - what
  - notes
- id: teen-owner
  call: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  fn: owner()(address)
  is: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  says: the Teen Bulls owner, who can set the orchestrator, at the block
  for:
  - what
  - notes
- id: teen-setter
  source: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  file: contracts/BAPTeenBulls.sol
  line: 107
  has: function setOrchestrator(address newOrchestrator) external onlyOwner {
  says: the Teen Bulls owner can name another orchestrator
  for:
  - what
  - notes
- id: owner
  call: '0x83f231f7e90cb379ca6573a5ba66286f6836fd86'
  fn: owner()(address)
  is: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  says: this contract's owner, who can replace the signer, at the block
  for:
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  min: 1
  says: the owner's account has sent transactions, so it can authorize this contract again
  for:
  - what
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyHashSignature compares ecrecover (line 533) with stored secret (line 535), no 1271 selector; onlyOwner setSigner (line 466) rotates it, owner is a live EOA."
  claims: "475a1992281a751c3aff84513aa310a30e0c4c1ff9f3734a3521040a0ef2d0f3"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover vs stored secret (lines 533/535), no 1271 selector, owner-only setSigner (466); every signed path hits MasterContract onlyAuthorized (isAuthorized false) or onlyOrchestrator burn"
  claims: "755b9c500e0bf4140ef4129ca6741fb8e9f81d5d7244eb279f0f8dddbc39eb78"
related: []
---

## What happens

UtilitiesInteractions checks the stored signer's ECDSA signature, but its signed calls are shut at the block: each needs a master contract that no longer authorizes it, or a Teen Bulls burn only another contract may call. Their owner can authorize it again; then a signer with real code breaks them.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x83f231f7e90cb379ca6573a5ba66286f6836fd86#code) recovers with ECDSA against the stored signer; each signed function then calls the master contract or the Teen Bulls burn.
- [MasterContract](https://etherscan.io/address/0xd8162d9703d1c13476fee3f20adf2c6468683f0e#code) accepts only callers its owner authorizes with setAuthorized; this contract is not authorized at the block.
- The owner of both contracts and of this one is [0x8426…c5e3](https://etherscan.io/address/0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3), an account without code; it can also replace the signer with setSigner.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/UtilitiesInteractions.sol, line 505) recovers a signer on line 533 and tests it on line 535 against the signer it keeps in storage (secret() returns 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/UtilitiesInteractions.sol, line 466) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: withdrawFromBank (line 432), replenishBreedings (line 329) and mintUtilities (line 390) call MasterContract, whose onlyAuthorized (MasterContract.sol, line 40) needs isAuthorized, false for this contract at the block; teenResurrect, offChainMergeOrb and buyMergeOrb also burn a Teen Bull through burnTeenBull (BAPTeenBulls.sol, line 40), which only the orchestrator 0xecc094e20561001cabbe63fe9e6c2d3081dea271 may call. The owner 0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3 of MasterContract and Teen Bulls, an account without code that has sent transactions, can call setAuthorized (MasterContract.sol, line 109) or setOrchestrator (BAPTeenBulls.sol, line 107); the path is not closed for good. Only mintUtilities with empty arrays still runs, and it mints nothing.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states that the master contract no longer authorizes it and that its owner can authorize it again; migration notice and rating stand.
