---
id: baporchestrator-267f73c9-rotate-signer-before-migrating
format: 2
title: 'BAPOrchestrator: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'One setter by the METH owner reopens "claimMeth()"; the other four branches stay closed or need a second owner.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
  name: BAPOrchestrator
  code: verified
  code_url: https://etherscan.io/address/0x267f73c996b501af83d7989ea7f4df859d9656b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register this orchestrator on METH and replace the signer with setWhitelistedAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
  file: contracts/NewBAPOrchestrator.sol
  line: 414
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
  file: contracts/NewBAPOrchestrator.sol
  line: 416
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
  file: contracts/NewBAPOrchestrator.sol
  line: 155
  has: function setWhitelistedAddress
  says: setWhitelistedAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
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
- id: claim-condition
  source: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  file: contracts/BAPMethane.sol
  line: 81
  has: return msg.sender == orchestrator || msg.sender == vestingManager;
  says: BAPMethane.claim, the payout of claimMeth, runs only for the orchestrator or vesting manager it registers
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: claim-closed
  call: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  fn: orchestrator()(address)
  is: '0xd8162d9703d1c13476fee3f20adf2c6468683f0e'
  says: the METH token registers 0xd816…3f0e as orchestrator, not this contract (0x267f…56b2), so claimMeth's payout reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: claim-setter
  source: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  file: contracts/BAPMethane.sol
  line: 103
  has: function setOrchestrator(address contractAddress) external onlyOwner {
  says: the METH owner can register this orchestrator and reopen claimMeth
  for:
  - what
  - action
  - evidence-1
  - notes
- id: teen-condition
  source: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  file: contracts/BAPTeenBulls.sol
  line: 34
  has: function generateTeenBull() external onlyOrchestrator {
  says: generateTeenBull's mint runs only for the orchestrator the teen-bull contract registers
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: teen-closed
  call: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  fn: orchestrator()(address)
  is: '0xecc094e20561001cabbe63fe9e6c2d3081dea271'
  says: the teen-bull contract registers 0xecc0…a271, not this contract
  for:
  - what
  - evidence-1
  - notes
- id: teen-setter
  source: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  file: contracts/BAPTeenBulls.sol
  line: 107
  has: function setOrchestrator(address newOrchestrator) external onlyOwner {
  says: the teen-bull owner can register this orchestrator
  for:
  - what
  - notes
- id: teen-owner
  call: '0xcf099445347f0f006c19b90f1c1933eb9413682b'
  fn: owner()(address)
  is: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  says: the teen-bull contract has its own owner, an account without code that has sent transactions
  for:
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
  says: all 12,500 incubators are bought, so buyIncubator's last step reverts for good
  for:
  - what
  - evidence-2
  - notes
- id: orb-condition
  source: '0x2923c3e5a0f10bc02d8c90287b2af45cd579dec4'
  file: contracts/BAPUtilities.sol
  line: 53
  has: require(mergerOrbsPurchased < MERGER_ORB_AMOUNT, "Invalid sender");
  says: buyMergeOrb's purchase runs while fewer than 1,490 merger orbs were bought
  for:
  - what
  - evidence-2
  - notes
- id: orb-closed
  call: '0x2923c3e5a0f10bc02d8c90287b2af45cd579dec4'
  fn: mergerOrbsPurchased()(uint256)
  is: '1503'
  says: 1,503 merger orbs were bought against a 1,490 cap, so buyMergeOrb's last step reverts for good
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x267f73c996b501af83d7989ea7f4df859d9656b2'
  fn: owner()(address)
  is: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  says: The owner is an account without code that can register this orchestrator on METH and replace the signer
  for:
  - what
  - action
  - evidence-1
  - notes
- id: meth-owner
  call: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  fn: owner()(address)
  is: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  says: the METH token has the same owner as this contract, so that owner can register this orchestrator there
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The source settles it: line 414 recovers the signer and line 416 compares it with the stored secret (0xb1bb\u202633ff, no code). There is no ERC-1271 path, and the owner can replace the signer with setWhitelistedAddress."
  claims: "231bfde699d01f42c8e85f898e73fe5fef10ab97eb800f79a4a3a1019c627386"
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: five signed branches revert (caps and registrations), and the METH owner's setOrchestrator reopens claims."
  claims: "dbac64163c6f98eef650ec1ea9b9c02a38ff50d4f5baa28df8ca06cd7dd8885a"
related: []
---

## What happens

Every signed path reverts: the METH token and the teen-bull contract register other orchestrators, and three branches are dead on exhausted caps. The METH owner can register this orchestrator; then claims need an ECDSA signature of the stored signer, which fails if that account takes real code.

## Evidence

- Every signed path reverts at the block: the [METH token](https://etherscan.io/address/0xed5464bd5c477b7f71739ce1d741b43e932b97b0#code) and the [teen-bull contract](https://etherscan.io/address/0xcf099445347f0f006c19b90f1c1933eb9413682b#code) register 0xd816…3f0e and 0xecc0…a271 as orchestrator, not this contract; the METH owner can re-register it.
- Three branches are dead for good: god bulls need 10 and 9 are left, and the [incubator](https://etherscan.io/address/0x2923c3e5a0f10bc02d8c90287b2af45cd579dec4#code) and [merger-orb](https://etherscan.io/address/0x2923c3e5a0f10bc02d8c90287b2af45cd579dec4#code) caps (12,500 and 1,490) are used up.
- The signer at the block is [0xb1bb…33ff](https://etherscan.io/address/0xb1bbe302bb74f45564258a8eb00e7852230a33ff), an account without code; [setWhitelistedAddress](https://etherscan.io/address/0x267f73c996b501af83d7989ea7f4df859d9656b2#code) replaces it and only the owner can call it.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/NewBAPOrchestrator.sol, line 389) recovers a signer on line 414 and tests it on line 416 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistedAddress (line 155) writes it. Five functions require it — claimMeth (119), generateTeenBull (208), generateGodBull (215), buyIncubator (240), buyMergeOrb (254) — and all five revert at the block. claimMeth pays through BAPMethane.claim (BAPMethane.sol, line 50), which runs only for the registered orchestrator or vesting manager (line 81); the METH token registers another address (the claim-closed check reads it), not this contract. generateTeenBull mints through BAPTeenBulls.generateTeenBull (BAPTeenBulls.sol, line 34), also only for the registered orchestrator — again another address (teen-closed). The METH owner is the same account as this contract's owner (the meth-owner check reads it) and can register it with setOrchestrator (BAPMethane.sol, line 103), which reopens claimMeth; the teen-bull contract's owner would also have to register it there for generateTeenBull. Three branches are dead for good: generateGodBull calls BAPGenesis.generateGodBull, which needs maxGodBulls >= 10 (BAPGenesis.sol, line 99) and only 9 are left with no function writing it; buyIncubator and buyMergeOrb end in BAPUtilities.purchaseIncubator (BAPUtilities.sol, line 45) and purchaseMergerOrb (line 53), whose caps (INCUBATOR_AMOUNT 12,500 and MERGER_ORB_AMOUNT 1,490) are exhausted constants. Under EIP-8151 an account with real code recovers no address and its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature paths are dormant: all five signed functions revert at the block, at the registration reads and the exhausted caps listed above. The METH owner, the same account that owns this orchestrator, reopens claims with setOrchestrator; the teen-bull owner would have to do the same for generation.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the shut signed paths (the dependencies register other orchestrators; three branches dead on exhausted caps) and the METH owner's way to reopen claims; migration notice and rating stand.
