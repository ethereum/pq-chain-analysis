---
id: chibimonquests-5ae36570-rotate-signer-before-migrating
format: 2
title: 'ChibimonQuests: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No listed quest is active. If the owner opens one, a signer with real code breaks claims; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ae36570c69da28e404307eee05d777ef093085e'
  name: ChibimonQuests
  code: verified
  code_url: https://etherscan.io/address/0x5ae36570c69da28e404307eee05d777ef093085e#code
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
  source: '0x5ae36570c69da28e404307eee05d777ef093085e'
  file: contracts/ChibimonQuests.sol
  line: 279
  has: return signer == messageHash.toEthSignedMessageHash().recover(signature);
  says: _verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ae36570c69da28e404307eee05d777ef093085e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ae36570c69da28e404307eee05d777ef093085e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5ae36570c69da28e404307eee05d777ef093085e'
  file: contracts/ChibimonQuests.sol
  line: 131
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: quest-condition
  source: '0x5ae36570c69da28e404307eee05d777ef093085e'
  file: contracts/ChibimonQuests.sol
  line: 62
  has: if( (quests[questId].activeFrom > block.timestamp || quests[questId].activeUntil < block.timestamp) ) revert QuestNotActive();
  says: claim, the caller of _verifySig, runs only while its quest is active
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-active-quest
  call: '0x5ae36570c69da28e404307eee05d777ef093085e'
  fn: getActiveQuests()((uint256,uint32,uint32,uint32,uint32)[])
  is: []
  says: No listed quest is active at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: next-quest-id
  call: '0x5ae36570c69da28e404307eee05d777ef093085e'
  fn: nextQuestId()(uint256)
  is: 18
  says: Quests were created up to id 17
  for:
  - notes
- id: last-quest
  call: '0x5ae36570c69da28e404307eee05d777ef093085e'
  fn: quests(uint256)(uint256,uint32,uint32,uint32,uint32)
  args:
  - 17
  is:
  - 17
  - 1
  - 1676934000
  - 1678143600
  - 5
  says: The last quest created ended at 1678143600 (March 2023)
  for:
  - what
  - notes
- id: quest-setter
  source: '0x5ae36570c69da28e404307eee05d777ef093085e'
  file: contracts/ChibimonQuests.sol
  lines:
  - 101
  - 103
  has: function editQuestActiveTimespan(uint256 id, uint32 activeFrom, uint32 activeUntil) external onlyOwner {
  says: The owner can make a quest active again
  for:
  - what
  - action
  - evidence-2
  - notes
- id: quest-create
  source: '0x5ae36570c69da28e404307eee05d777ef093085e'
  file: contracts/ChibimonQuests.sol
  line: 93
  has: function createQuest(uint32 amount, uint32 activeFrom, uint32 activeUntil, uint32 apeCoinRewards) external onlyOwner {
  says: The owner can create a new quest
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x5ae36570c69da28e404307eee05d777ef093085e'
  fn: owner()(address)
  is: '0xb62a6f8564db36e8aca8279c78697b834f5094be'
  says: The owner can open a quest and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xb62a6f8564db36e8aca8279c78697b834f5094be'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xb62a6f8564db36e8aca8279c78697b834f5094be'
  min: 338
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySig (line 279) compares the ECDSA recovery only to the stored signer, with no 1271 selector; setSigner (line 131) is onlyOwner, and the owner is an EOA with nonce 338, so it can still act."
  claims: "bf586724176882e03afed3425ec6f2ad94af2fae6695f68424f7c7cd1e7a71b2"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySig (ChibimonQuests.sol:279) compares ECDSA recover to stored signer, no 1271 selector; no active quest but EOA owner can reopen one and setSigner (line 131)"
  claims: "2c7a0ebe0e09892c5b8c28a3868b0151e96b9c49e2644ecae6f1faf9dabd548f"
related: []
---

## What happens

ChibimonQuests' claim, its only signed function, succeeds only for an active quest; none listed is active at the block (the last, ID 17, ended in March 2023). The owner can open one; then claims need the stored signer's ECDSA signature, refused if it takes real code. EIP-7702 delegations still work.

## Evidence

- [claim](https://etherscan.io/address/0x5ae36570c69da28e404307eee05d777ef093085e#code) runs only for an active quest and recovers the signature with ECDSA against the stored signer.
- [setSigner, createQuest and editQuestActiveTimespan](https://etherscan.io/address/0x5ae36570c69da28e404307eee05d777ef093085e#code) replace the signer and can open or extend a quest; only the owner can call them.
- No listed quest is active; the owner is [0xb62a…94be](https://etherscan.io/address/0xb62a6f8564db36e8aca8279c78697b834f5094be), an account without code.

## Reviewer notes

### Mechanism

_verifySig (contracts/ChibimonQuests.sol, line 277) recovers a signer on line 279 and tests it on line 279 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ChibimonQuests.sol, line 131) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant as far as listed: claim checks the signature first (line 61) but succeeds only for an active quest (line 62), and getActiveQuests, which reads the listed quest ids, returns none. The edit functions take any id (line 101), so a quest outside the list could only be one the owner set up by hand. The owner, an account without code that has sent transactions, can open or extend one with createQuest or editQuestActiveTimespan; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: second reading states that no listed quest is active and how the owner reopens one; migration notice and rating stand.
