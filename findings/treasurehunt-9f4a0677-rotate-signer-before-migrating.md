---
id: treasurehunt-9f4a0677-rotate-signer-before-migrating
format: 2
title: Ape treasure hunt bonus claims stop if its puzzle key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a puzzle key's account takes real code; the owner can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  name: TreasureHunt
  project: yuga-labs
  code: verified
  code_url: https://etherscan.io/address/0x9f4a06774b30177206685840e31269ac1ef234e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9cae573c0c75f6b1a54162b7bdffca8993296a15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a puzzle key with setBonusKey or setKey before unpausing if that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/TreasureHunt.sol
  lines:
  - 85
  - 86
  has: address puzzleKey = _recoverSigner(digest, signature);
  says: claimReward recovers the signer of the sender's digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: branchmain
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/TreasureHunt.sol
  lines:
  - 88
  - 91
  has: if (puzzleKey == key) {
  says: a match with the stored key makes the sender the winner, once
  for:
  - evidence-1
  - what
- id: claimed
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/TreasureHunt.sol
  line: 89
  has: require(winner == address(0), "Reward has already been claimed");
  says: the main reward can be claimed only while winner is unset
  for:
  - what
- id: branchbonus
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/TreasureHunt.sol
  lines:
  - 94
  - 110
  has: '} else if (puzzleKey == bonusKey) {'
  says: a match with the bonus key adds the sender to the bonus solvers
  for:
  - evidence-1
  - what
- id: setkey
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/TreasureHunt.sol
  lines:
  - 49
  - 52
  has: function setKey(address puzzleKey) external onlyOwner {
  says: the owner can replace the main puzzle key
  for:
  - action
  - evidence-2
  - justification
- id: setbonus
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/TreasureHunt.sol
  lines:
  - 54
  - 57
  has: function setBonusKey(address puzzleKey) external onlyOwner {
  says: the owner can replace the bonus puzzle key
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/BaseContract.sol
  lines:
  - 9
  - 11
  has: function togglePausedState() external onlyOwner {
  says: the owner can pause or unpause the contract
  for:
  - action
  - evidence-2
  - what
- id: team
  source: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  file: contracts/TreasureHunt.sol
  lines:
  - 14
  - 15
  has: Y u g a
  says: the verified source carries the Yuga Labs banner
  for:
  - project
  - what
- id: paused
  call: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: winner
  call: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  fn: winner()(address)
  is: '0xb905576a1d9bff3b7f3a69764913037ea18f01da'
  says: the main reward has a winner
  for:
  - what
- id: solvers
  call: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  fn: numBonusSolvers()(uint256)
  is: 1816
  says: 1,816 bonus solvers are recorded
  for:
  - what
- id: bonuskey
  call: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  fn: bonusKey()(address)
  is: '0x19b11fa9480ce0b01f9a536d9d60a9aa7d52a970'
  says: the stored bonus puzzle key
  for:
  - what
- id: bonuscode
  code: '0x19b11fa9480ce0b01f9a536d9d60a9aa7d52a970'
  is: empty
  says: the bonus key's account has no code at the block
  for:
  - what
- id: owner
  call: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  fn: owner()(address)
  is: '0x9cae573c0c75f6b1a54162b7bdffca8993296a15'
  says: the owner that can replace the keys and lift the pause
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x9cae573c0c75f6b1a54162b7bdffca8993296a15'
  is: 5
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap
  bytecode: '0x9f4a06774b30177206685840e31269ac1ef234e7'
  has: 7f0000000000000000000000000000000000000000000000000000000000000fa0
  says: the code holds 4,000 as a 32-byte constant, read as the bonus solver cap
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f4a06774b30177206685840e31269ac1ef234e7'
  is: 0
  says: the contract holds no ETH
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
- who: r-9f4a0677, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: Yuga Labs TreasureHunt adds bonus solvers only on a plain ECDSA signature
    from its stored bonus key (no ERC-1271); the owner can replace it with setBonusKey. Paused at the block; the
    owner can unpause.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward (TreasureHunt.sol:85-115) checks ECDSA signer against owner-replaceable key/bonusKey (lines 49-57); paused, winner set, 1816 bonus solvers, owner live, read at block"
  claims: "c9b1ffd56e7386a3bc6fc358ddd1ff052b61ddaf9d34a2a8f58f7165809fc174"
related: []
---

## What happens

This Yuga Labs treasure hunt records an ape holder as a solver when their address is signed with a stored puzzle key (ECDSA). It is paused, its main reward claimed; the owner can unpause it for bonus claims. If the bonus key takes real code, bonus claims stop; an EIP-7702 delegation keeps working.

## Evidence

- [claimReward](https://etherscan.io/address/0x9f4a06774b30177206685840e31269ac1ef234e7#code) recovers the signer with ECDSA and compares it with the stored key and bonus key.
- The [owner](https://etherscan.io/address/0x9cae573c0c75f6b1a54162b7bdffca8993296a15) can replace both keys with setKey and setBonusKey, and toggle the pause.

## Reviewer notes

### Mechanism

claimReward (TreasureHunt.sol, lines 75-119) needs the contract unpaused, a BAYC balance, both keys set and an hour since the sender's last wrong try. It recovers the signer of keccak256(sender) with OpenZeppelin ECDSA (line 86). A match with key makes the sender the winner, once (lines 88-93); a match with bonusKey adds the sender to the bonus solvers, one per ape, up to an immutable cap (lines 94-115). Any other signer only records the time of the try. setKey and setBonusKey (lines 49-57) are onlyOwner. togglePausedState (BaseContract.sol, line 9) lets the owner pause or unpause. At the block the contract is paused, winner is set, so the main branch reverts for good, and 1,816 bonus solvers are recorded; the code holds 0xfa0 (4,000) as a 32-byte constant, read as the cap, so the bonus branch can reopen if the owner unpauses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: claimReward has none, only ECDSA recover (line 86).
- Ruled out: a direct path: nothing adds a bonus solver without a signature by the bonus key (lines 94-115).
- Ruled out: path closed for good: the owner, an account with no code and a nonce of 5, can call togglePausedState; only the main reward branch is closed for good, because winner is set and nothing resets it.
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA through a plain staticcall with all gas, no fixed gas amount; no signature another party holds is checked later on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
