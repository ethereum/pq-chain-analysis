---
id: baporchestrator-95f856ac-rotate-signer-before-migrating
format: 2
title: 'BAPOrchestrator: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'One setter by the METH owner reopens the paths; god bulls stay dead and the mints no-op until two addresses are set.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  name: BAPOrchestrator
  code: verified
  code_url: https://etherscan.io/address/0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1#code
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
  source: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  file: contracts/BAPOrchestrator.sol
  line: 350
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  file: contracts/BAPOrchestrator.sol
  line: 352
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  file: contracts/BAPOrchestrator.sol
  line: 122
  has: function setWhitelistedAddress
  says: setWhitelistedAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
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
  says: the METH token registers 0xd816…3f0e as orchestrator, not this contract (0x95f8…52af1), so claimMeth's payout reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pay-condition
  source: '0xed5464bd5c477b7f71739ce1d741b43e932b97b0'
  file: contracts/BAPMethane.sol
  line: 65
  has: require(orchestrator == msg.sender, "500:UNAUTHORIZED");
  says: BAPMethane.pay, which the four spending branches call first, runs only for the orchestrator the token registers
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
  says: the METH owner can register this orchestrator and reopen the paths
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
- id: owner
  call: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  fn: owner()(address)
  is: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  says: The owner is an account without code that can register this orchestrator on METH and replace the signer
  for:
  - what
  - action
  - evidence-1
  - notes
- id: owner-nonce
  nonce: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  min: 1
  says: the owner has sent transactions
  for:
  - what
  - notes
- id: teen-addr
  call: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  fn: bapTeenBullsAddr()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: generateTeenBull's mint and the teen burns target the zero address
  for:
  - what
  - evidence-2
  - notes
- id: utils-addr
  call: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  fn: bapUtilitiesAddr()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the purchases and burns, and generateGodBull's merger-orb balance read, target the zero address
  for:
  - what
  - evidence-2
  - notes
- id: utils-setter
  source: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  file: contracts/BAPOrchestrator.sol
  line: 83
  has: function setUtilitiesContract(address _newAddress) external onlyOwner {
  says: the owner can point this copy at the real utilities contract
  for:
  - what
  - evidence-2
  - notes
- id: teen-setter
  source: '0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1'
  file: contracts/BAPOrchestrator.sol
  line: 89
  has: function setTeenBullsContract(address _newAddress) external onlyOwner {
  says: the owner can point this copy at the real teen-bull contract
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyHashSignature (line 350-352) accepts only ecrecover == stored secret 0xb1bb\u202633ff (no code), no 1271 selector; owner-only setWhitelistedAddress (line 122) rotates it; owner EOA is live."
  claims: "848397116fdfc4857266d292d4dc695148b3706a6f35eb4c263885df9b574ce6"
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: all five branches revert at the METH token's registration; the METH owner's setOrchestrator reopens them."
  claims: "a6026a7e8afb9d70f4408581b50c0f010419c6413247c8e2465693f8515bfc3f"
related: []
---

## What happens

Every signed path reverts: the METH token registers another orchestrator, not this copy, and its claim and pay run only for what it registers. Its owner, the same account that owns this copy, can reopen them; claims then need the stored signer's signature, which fails if that account takes code.

## Evidence

- Every signed path reverts at the block: the [METH token](https://etherscan.io/address/0xed5464bd5c477b7f71739ce1d741b43e932b97b0#code) registers 0xd816…3f0e as orchestrator, not this copy, and its claim and pay run only for what it registers; its owner can re-register it.
- The mint and purchase branches end in this copy's two [unset addresses](https://etherscan.io/address/0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1#code), which the owner can set; god bulls are dead for good: [9](https://etherscan.io/address/0x2cf6be9aac1c7630d5a23af88c28275c70eb8819#code) of 10 are left with no setter.
- The signer at the block is [0xb1bb…33ff](https://etherscan.io/address/0xb1bbe302bb74f45564258a8eb00e7852230a33ff), an account without code; [setWhitelistedAddress](https://etherscan.io/address/0x95f856ac0c40d1b29bfd0eebdf341f1a09752af1#code) replaces it and only the owner can call it.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/BAPOrchestrator.sol, line 325) recovers a signer on line 350 and tests it on line 352 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistedAddress (line 122) writes it. Five functions require it — claimMeth (95), generateTeenBull (147), generateGodBull (154), buyIncubator (178), buyMergeOrb (192) — and all five revert at the block at the METH token: claimMeth's payout, BAPMethane.claim (BAPMethane.sol, line 50), runs only for the registered orchestrator or vesting manager (line 81), and the four spending branches call BAPMethane.pay first (line 63), which requires the registered orchestrator (line 65). The token registers another address (the claim-closed check reads it), not this copy. The METH owner is the same account as this copy's owner (the meth-owner check reads it) and can register it with setOrchestrator (BAPMethane.sol, line 103), which reopens the paths; claims would then pay, but the mint and purchase branches call through the copy's two unset addresses (teen-addr and utils-addr read them), whose void interfaces make those calls succeed and do nothing, until the owner sets them (teen-setter, utils-setter). generateGodBull stays dead even then: its merger-orb balance read reverts on the unset utilities address today, and BAPGenesis.generateGodBull still needs maxGodBulls >= 10 (BAPGenesis.sol, line 99) with only 9 left and no function writing it. Under EIP-8151 an account with real code recovers no address and its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature paths are dormant: all five signed functions revert at the block at the METH token's registration (above). The METH owner, the same account that owns this copy, reopens them with setOrchestrator; the mints then do nothing until two unset addresses are set, and god bulls are dead for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the shut signed paths (the METH token registers another orchestrator), the owner's way to reopen them and the two unset dependency addresses; migration notice and rating stand.
