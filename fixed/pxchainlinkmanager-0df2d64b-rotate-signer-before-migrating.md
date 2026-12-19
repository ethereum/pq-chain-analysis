---
id: pxchainlinkmanager-0df2d64b-rotate-signer-before-migrating
format: 2
title: 'PxChainlinkManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are off, every week has ended. If the owner opens a week, a signer with real code breaks treasure claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  name: PxChainlinkManager
  code: verified
  code_url: https://etherscan.io/address/0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeff2c736bd99e8c30e0e81099aebd893d8c71252'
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
  source: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  file: contracts/RevisedPixelmonTrainerAdventure/PxChainlinkManager.sol
  line: 120
  has: address signer = ECDSA.recover(digest, signature);
  says: isSignerVerifiedFromSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  file: contracts/RevisedPixelmonTrainerAdventure/PxChainlinkManager.sol
  line: 122
  has: if (signer == SIGNER) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  file: contracts/RevisedPixelmonTrainerAdventure/PxChainlinkManager.sol
  line: 94
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  fn: SIGNER()(address)
  is: '0xa73ff0bba02ec7744e09930ae6eb7f76ddfe567c'
  says: The signer it keeps in storage is 0xa73ff0bba02ec7744e09930ae6eb7f76ddfe567c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa73ff0bba02ec7744e09930ae6eb7f76ddfe567c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: caller
  call: '0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c'
  fn: trainerAdventureContractAddress()(address)
  is: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  says: The Trainer Adventure contract this manager serves at the block
  for:
  - what
  - notes
- id: caller-entry
  source: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  file: 'contracts/RevisedPixelmonTrainerAdventure/PxTrainerAdventure.sol'
  line: 132
  has: 'bool isValidSigner = pxChainlinkManagerContract.isSignerVerifiedFromSignature('
  says: claimTreasure, the signed entry, asks this manager to check the signature
  for:
  - what
  - justification
  - notes
- id: guard-condition
  source: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  file: 'contracts/RevisedPixelmonTrainerAdventure/PxTrainerAdventure.sol'
  line: 129
  has: 'if (!(block.timestamp >= weekInfos[_weekNumber].claimStartTimeStamp && block.timestamp <= weekInfos[_weekNumber].endTimeStamp)) {'
  says: claimTreasure reverts unless the week is in its claim window
  for:
  - what
  - justification
  - notes
- id: guard-weeks
  call: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  fn: totalWeek()(uint256)
  is: 22
  says: 22 weeks are set at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  fn: weekInfos(uint256)(uint256,uint256,uint256,uint256,uint256,uint8,uint8,uint8)
  args:
  - 22
  is:
  - 1688356810
  - 1688432400
  - 1688443200
  - 1688961599
  - 53
  - 17
  - 2
  - 1
  says: The last week's claim window ended at 1688961599 (2023-07-10), long before the block
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-week-21
  call: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  fn: weekInfos(uint256)(uint256,uint256,uint256,uint256,uint256,uint8,uint8,uint8)
  args:
  - 21
  is:
  - 1688356800
  - 1688356801
  - 1688356802
  - 1688356804
  - 322
  - 17
  - 2
  - 2
  says: Week 21 ended at 1688356804, before week 22; weeks 1 to 20 ended earlier still
  for:
  - what
  - notes
- id: guard-setter
  source: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  file: 'contracts/RevisedPixelmonTrainerAdventure/PxWeekManager.sol'
  lines:
  - 236
  - 242
  has: 'function setWeeklyTimeStamp( uint256 _numberOfWeeks, uint256 _startTimeStamp, uint256 _prizeUpdationDuration, uint256 _winnerUpdationDuration, uint256 _weeklyDuration ) external onlyAdmin(msg.sender) {'
  says: An admin can add new weeks with setWeeklyTimeStamp
  for:
  - what
  - evidence-2
  - notes
- id: admin-setter
  source: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  file: 'contracts/RevisedPixelmonTrainerAdventure/PxWeekManager.sol'
  line: 189
  has: 'function setAdminWallet(address _walletAddress, bool _flag) external onlyOwner {'
  says: The owner names the admins
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x13182b9b97d27c5b09c5809b93c31f745d54ac82'
  fn: owner()(address)
  is: '0xeff2c736bd99e8c30e0e81099aebd893d8c71252'
  says: The Trainer Adventure owner, the same account that owns this manager, can reopen claims
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xeff2c736bd99e8c30e0e81099aebd893d8c71252'
  is: empty
  says: That owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xeff2c736bd99e8c30e0e81099aebd893d8c71252'
  min: 1
  says: That owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isSignerVerifiedFromSignature (line 120-122) checks ECDSA.recover against the stored SIGNER; onlyOwner setSignerAddress (line 94) replaces it; SIGNER 0xa73f\u2026567c has no code."
  claims: "7eaee1c660e9721ce2c7f00452cbece851727423a3299cd9efd940453e4d1f6a"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTreasure (line 129) checks the week window before calling isSignerVerifiedFromSignature (132); all 22 weeks ended by 1688961599; admins named by the owner add weeks via setWeeklyTimeStamp"
  claims: "1de981dfdde45e304cc22ac52f3576f663e83d71b0a3851fcc0dff0af529dba2"
related: []
---

## What happens

PxChainlinkManager checks the signer's ECDSA signature for treasure claims, but claims are off: every week's claim window has ended. The owner can open a new week; then a signer that takes real code breaks treasure claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isSignerVerifiedFromSignature](https://etherscan.io/address/0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x0df2d64b5440bf2b4bcc1074ec0e05d6463a9b5c#code) changes the signer; [setWeeklyTimeStamp](https://etherscan.io/address/0x13182b9b97d27c5b09c5809b93c31f745d54ac82#code) opens claim weeks, all ended. The owner, or an admin it names, calls them.
- The signer at the block is [0xa73f…567c](https://etherscan.io/address/0xa73ff0bba02ec7744e09930ae6eb7f76ddfe567c), an account without code.

## Reviewer notes

### Mechanism

isSignerVerifiedFromSignature (contracts/RevisedPixelmonTrainerAdventure/PxChainlinkManager.sol, line 104) recovers a signer on line 120 and tests it on line 122 against the signer it keeps in storage (SIGNER() returns 0xa73ff0bba02ec7744e09930ae6eb7f76ddfe567c). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/RevisedPixelmonTrainerAdventure/PxChainlinkManager.sol, line 94) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the contract it serves, Trainer Adventure (trainerAdventureContractAddress), reaches the check from claimTreasure (PxTrainerAdventure.sol line 132), which reverts outside a week's claim window (line 129). Every one of its 22 weeks was read at the block: the last, week 22, ended at 1688961599 (2023-07-10), week 21 at 1688356804, and weeks 1 to 20 earlier; week 23 and beyond are unset (zero), so no window can pass. An admin can add weeks with setWeeklyTimeStamp (PxWeekManager.sol lines 236-242), and the owner names admins with setAdminWallet (line 189); that owner, an account without code that has sent transactions, also owns this manager. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
