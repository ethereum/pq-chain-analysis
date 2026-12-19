---
id: baporchestratorv3-4afd163f-rotate-signer-before-migrating
format: 2
title: 'BAPOrchestratorV3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'One setter by the gateway''s owner reopens the paths; god bulls and incubators stay dead at their caps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  name: BAPOrchestratorV3
  code: verified
  code_url: https://etherscan.io/address/0x4afd163f281ed126cb07eaf99f52d8a083e135e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize this V3 on the MasterContract and replace the signer with setWhitelistedAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  file: contracts/BAPOrchestratorReduce.sol
  line: 479
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  file: contracts/BAPOrchestratorReduce.sol
  line: 481
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  file: contracts/BAPOrchestratorReduce.sol
  line: 651
  has: function setWhitelistedAddress
  says: setWhitelistedAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  fn: secret()(address)
  is: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  says: The signer it keeps in storage is 0xb1bbe302bb74f45564258a8eb00e7852230a33ff at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: claimteen-condition
  source: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  file: contracts/MasterContract.sol
  line: 48
  has: function claim(address to, uint256 amount) external onlyAuthorized {
  says: claimTeenMeth's payout and the other signed paths' METH and utility calls run only for addresses the MasterContract authorizes
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: claimteen-closed
  call: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  fn: isAuthorized(address)(bool)
  args: ['0x4afd163f281ed126cb07eaf99f52d8a083e135e3']
  is: 'false'
  says: this V3 is not authorized on the gateway, so its calls through it revert
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: claimteen-setter
  source: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  file: contracts/MasterContract.sol
  line: 109
  has: function setAuthorized(address operator, bool status) external onlyOwner {
  says: the gateway's owner can authorize this contract and reopen the paths
  for:
  - what
  - action
  - evidence-1
  - notes
- id: master-owner
  call: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  fn: owner()(address)
  is: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  says: the gateway's owner is an account without code
  for:
  - notes
- id: master-owner-nonce
  nonce: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  min: 1
  says: the gateway's owner has sent transactions
  for:
  - notes
- id: meth-registration
  call: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  fn: orchestrator()(address)
  is: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  says: METH registers the gateway as its orchestrator, so an authorized caller's claim and pay pass the token's gate
  for:
  - what
  - notes
- id: claim-gate
  source: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  file: contracts/BAPMethane.sol
  line: 81
  has: return msg.sender == orchestrator || msg.sender == vestingManager;
  says: BAPMethane.claim runs only for the registered orchestrator or vesting manager
  for:
  - what
  - notes
- id: godbull-condition
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 99
  has: require(maxGodBulls-- >= 10, "All God bulls are created");
  says: generateGodBull needs at least 10 ungenerated god bulls left
  for:
  - what
  - evidence-2
  - notes
- id: godbull-closed
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: maxGodBulls()(uint256)
  is: '9'
  says: only 9 god bulls are left and no function writes maxGodBulls, so the branch is dead
  for:
  - what
  - evidence-2
  - notes
- id: incubator-condition
  source: '0x2923c3e5a0f10bc02d8c90287b2af45cd579dec4'
  file: contracts/BAPUtilities.sol
  line: 45
  has: require(incubatorsPurchased < INCUBATOR_AMOUNT, "Invalid sender");
  says: buyIncubator's purchase runs while fewer than 12,500 incubators were bought
  for:
  - what
  - evidence-2
  - notes
- id: incubator-closed
  call: '0x2923c3e5a0f10bc02d8c90287b2af45cd579dec4'
  fn: incubatorsPurchased()(uint256)
  is: '12500'
  says: all 12,500 incubators are bought, so buyIncubator's purchase reverts for good
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  fn: owner()(address)
  is: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  says: The owner of this V3 is an account without code that can replace the signer
  for:
  - what
  - action
  - notes
- id: owner-nonce
  nonce: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  min: 1
  says: the owner has sent transactions
  for:
  - what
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
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the gateway does not authorize this V3, so all five signed paths revert; its owner's setAuthorized reopens them."
  claims: "007a4161e3f9ab4a1a30524b1d37ae06dc62e7b2794976538307c420ff3d79c8"
related: []
---

## What happens

Every signed path reverts: this V3 is not authorized on the MasterContract its calls go through. The gateway's owner can authorize this V3; claims then pay and need the stored signer's signature, which fails once that account has code. God bulls and incubators stay dead at their caps.

## Evidence

- Every signed path reverts at the block: this V3 is [not authorized](https://etherscan.io/address/0xd8162d9703d1c13476fee3f20adf2c6468683f0e#code) on the [MasterContract](https://etherscan.io/address/0xd8162d9703d1c13476fee3f20adf2c6468683f0e#code) its pay, claim and burn calls go through; the gateway's owner can authorize it.
- God bulls and incubators stay dead for good after any reopen: [9](https://etherscan.io/address/0x2cf6be9aac1c7630d5a23af88c28275c70eb8819#code) of 10 god bulls are left with no setter, and the [incubator](https://etherscan.io/address/0x2923c3e5a0f10bc02d8c90287b2af45cd579dec4#code) cap (12,500) is used up.
- The signer at the block is [0xb1bb…33ff](https://etherscan.io/address/0xb1bbe302bb74f45564258a8eb00e7852230a33ff), an account without code; [setWhitelistedAddress](https://etherscan.io/address/0x4afd163f281ed126cb07eaf99f52d8a083e135e3#code) replaces it and only the owner can call it.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/BAPOrchestratorReduce.sol, line 450) recovers a signer on line 479 and tests it on line 481 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistedAddress (line 651) writes it. Five functions require it — generateGodBull (109), buyIncubator (139), openChest (171), useItem (221) and claimTeenMeth (293) — and claimAllMeth, breedAndIncubate and buyOrbAndSummon call these. All five revert at the block: their METH and utility calls go through the MasterContract 0xd8162d9703d1c13476fee3f20adf2c6468683f0e (this contract's bapMeth and bapUtilities reads), whose claim, pay and burn run only for addresses its isAuthorized mapping allows (MasterContract.sol, lines 48, 55 and 87); this V3 is not authorized (the claimteen-closed check reads the mapping). The gateway's owner (the master-owner check reads it) can authorize it with setAuthorized (MasterContract.sol, line 109), which reopens the paths: claimTeenMeth would then pay, because METH registers the gateway as its orchestrator (the meth-registration check reads it) and the token's claim runs for the registered orchestrator or vesting manager (BAPMethane.sol, line 81). generateGodBull and buyIncubator would still revert for good: BAPGenesis.generateGodBull needs maxGodBulls >= 10 (BAPGenesis.sol, line 99) and only 9 are left with no function writing it, and BAPUtilities.purchaseIncubator needs the 12,500 cap unmet (BAPUtilities.sol, line 45) with all 12,500 bought. Under EIP-8151 an account with real code recovers no address and its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature paths are dormant: all five signed functions revert at the block at the gateway's authorization check. The gateway's owner reopens them with setAuthorized; claims then pay, and god bulls and incubators stay dead at their caps.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the shut signed paths (the gateway does not authorize this contract), the gateway owner's way to reopen them and the two caps; migration notice and rating stand.
