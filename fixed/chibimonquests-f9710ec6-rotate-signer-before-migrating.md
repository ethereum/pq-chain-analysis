---
id: chibimonquests-f9710ec6-rotate-signer-before-migrating
format: 2
title: 'ChibimonQuests: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every quest is used up and over. If the owner refills one, a signer with real code breaks quest claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  name: ChibimonQuests
  code: verified
  code_url: https://etherscan.io/address/0xf9710ec69c6711f077a5d54e614dd28dae41f95d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb62a6f8564db36e8aca8279c78697b834f5094be'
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
  source: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  file: ChibimonQuests.sol
  line: 225
  has: return signer == messageHash.toEthSignedMessageHash().recover(signature);
  says: _verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  file: ChibimonQuests.sol
  line: 115
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  file: 'ChibimonQuests.sol'
  lines:
  - 52
  - 53
  has: 'if( (quests[questId].activeFrom > block.timestamp || quests[questId].activeUntil < block.timestamp) ) revert QuestNotActive();'
  says: 'claim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '1'
  is:
  - 1
  - 0
  - 1673910000
  - 1674514800
  - 5
  says: 'At the block quest 1 has amount 0 and its window ended at 1674514800, in January 2023'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  file: 'ChibimonQuests.sol'
  lines:
  - 86
  - 87
  has: 'function editQuestAmount(uint256 id, uint256 amount) external onlyOwner {'
  says: 'The owner can refill a quest with editQuestAmount'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'owner()(address)'
  is: '0xb62a6f8564db36e8aca8279c78697b834f5094be'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-0
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '0'
  is: 1
  says: 'questIds(0) is 1'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-1
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '1'
  is: 99
  says: 'questIds(1) is 99'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-2
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '2'
  is: 2
  says: 'questIds(2) is 2'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-3
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '3'
  is: 3
  says: 'questIds(3) is 3'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-4
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '4'
  is: 4
  says: 'questIds(4) is 4'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-5
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '5'
  is: 5
  says: 'questIds(5) is 5'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-6
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '6'
  is: 6
  says: 'questIds(6) is 6'
  for:
  - what
  - evidence-2
  - notes
- id: quest-id-7
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '7'
  is: 7
  says: 'questIds(7) is 7'
  for:
  - what
  - evidence-2
  - notes
- id: quest-ids-end
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'questIds(uint256)(uint256)'
  args:
  - '8'
  reverts: true
  says: 'questIds lists eight quests: questIds(8) reverts'
  for:
  - what
  - evidence-2
  - notes
- id: quest-99
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '99'
  is:
  - 99
  - 0
  - 1673857232
  - 1673860832
  - 1
  says: 'Quest 99 has amount 0 and its window ended at 1673860832'
  for:
  - what
  - evidence-2
  - notes
- id: quest-2
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '2'
  is:
  - 2
  - 0
  - 1673910000
  - 1674514800
  - 0
  says: 'Quest 2 has amount 0 and its window ended at 1674514800'
  for:
  - what
  - evidence-2
  - notes
- id: quest-3
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '3'
  is:
  - 3
  - 0
  - 1673910000
  - 1678057200
  - 10
  says: 'Quest 3 has amount 0 and its window ended at 1678057200'
  for:
  - what
  - evidence-2
  - notes
- id: quest-4
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '4'
  is:
  - 4
  - 0
  - 1673910000
  - 1674514800
  - 10
  says: 'Quest 4 has amount 0 and its window ended at 1674514800'
  for:
  - what
  - evidence-2
  - notes
- id: quest-5
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '5'
  is:
  - 5
  - 0
  - 1674514800
  - 1675119600
  - 5
  says: 'Quest 5 has amount 0 and its window ended at 1675119600'
  for:
  - what
  - evidence-2
  - notes
- id: quest-6
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '6'
  is:
  - 6
  - 0
  - 1674514800
  - 1675378800
  - 15
  says: 'Quest 6 has amount 0 and its window ended at 1675378800'
  for:
  - what
  - evidence-2
  - notes
- id: quest-7
  call: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  fn: 'quests(uint256)(uint256,uint256,uint256,uint256,uint256)'
  args:
  - '7'
  is:
  - 7
  - 0
  - 1674514800
  - 1675119600
  - 0
  says: 'Quest 7 has amount 0 and its window ended at 1675119600'
  for:
  - what
  - evidence-2
  - notes
- id: quest-window-setter
  source: '0xf9710ec69c6711f077a5d54e614dd28dae41f95d'
  file: 'ChibimonQuests.sol'
  line: 90
  has: 'function editQuestActiveTimespan(uint256 id, uint256 activeFrom, uint256 activeUntil) external onlyOwner {'
  says: 'The owner can set a quest''s window with editQuestActiveTimespan'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySig (ChibimonQuests.sol:225) checks the ECDSA signer against the stored signer and has no 1271 path; setSigner (line 115) lets the owner, a live account with no code, replace it."
  claims: "f7e835ec34f692fb8c1f21204269f438d25cf3b336df8224aa1cd2e9adc35f0a"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: claim, the signed entry, reverts unless this guard holds; At the block quest 1 has amount 0 and its window ended at 1674514800, in January 2023; The owner can refill a quest with editQuestAmount; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "f10392ce853f0cac6ba58c0e069cc64db36688e7cb4648d1090636e012f6ac45"
related: []
---

## What happens

ChibimonQuests checks the signer's ECDSA signature for quest claims, but each of its eight quests has no amount left and a window that ended by March 2023. The owner can refill one; then a signer that takes real code breaks claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySig](https://etherscan.io/address/0xf9710ec69c6711f077a5d54e614dd28dae41f95d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner, editQuestAmount and editQuestActiveTimespan](https://etherscan.io/address/0xf9710ec69c6711f077a5d54e614dd28dae41f95d#code) change the signer and refill a quest and its window; only the owner can call them.

## Reviewer notes

### Mechanism

_verifySig (ChibimonQuests.sol, line 223) recovers a signer on line 225 and tests it on line 225 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (ChibimonQuests.sol, line 115) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the eight quests in questIds have amount 0 and windows that ended by March 2023, so claim, the signed entry, reverts at lines 52-53. The owner, an account without code that has sent transactions, can set a quest's amount with editQuestAmount (line 86) and its window with editQuestActiveTimespan (line 90); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
