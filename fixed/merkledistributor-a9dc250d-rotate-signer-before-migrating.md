---
id: merkledistributor-a9dc250d-rotate-signer-before-migrating
format: 2
title: Reward root updates need oracle keys that must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Updates count only oracles recovered by ECDSA; the keeper's owner can replace an oracle key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  name: MerkleDistributor
  code: verified
  code_url: https://etherscan.io/address/0xa9dc250df4ee9273d09cfa455da41fb1cac78d34#code
  copies: 2
  family: bc9137103da9b3878c5b79ac5f016d30
  upgradeable: 'no'
  admin: '0x2685c0e39eeaad383fb71ec3f493991d532a87ae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace any oracle key with removeOracle and addOracle before that oracle's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  file: src/MerkleDistributor.sol
  line: 252
  has: currentOracle = ECDSA.recover(data, signatures[startIndex:startIndex + _signatureLength]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isor
  source: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  file: src/MerkleDistributor.sol
  line: 255
  has: '!_keeper.isOracle(currentOracle)'
  says: the recovered address must be a listed oracle
  for:
  - evidence-1
  - justification
  - what
- id: dline
  source: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  file: src/MerkleDistributor.sol
  line: 91
  has: if (getNextRewardsRootUpdateTimestamp() > block.timestamp) {
  says: an update is refused before the delay has passed
  for:
  - what
- id: min
  call: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  fn: rewardsMinOracles()(uint64)
  is: '6'
  says: 6 signatures are required
  for:
  - what
- id: delay
  call: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  fn: rewardsDelay()(uint64)
  is: '86400'
  says: the delay is 86400 seconds
  for:
  - what
- id: last
  call: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  fn: lastUpdateTimestamp()(uint64)
  is: '1770427679'
  says: the last update time
  for:
  - what
- id: ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block time, later than the last update plus the delay
  for:
  - what
- id: keeper
  bytecode: '0xa9dc250df4ee9273d09cfa455da41fb1cac78d34'
  has: 6b5815467da09daa7dc83db21c9239d98bb487b5
  says: the code holds the address of the keeper whose oracle list it reads
  for:
  - what
- id: rm
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperOracles.sol
  line: 51
  has: function removeOracle(address oracle) external override onlyOwner {
  says: only the keeper's owner removes an oracle
  for:
  - action
  - justification
- id: add
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperOracles.sol
  line: 32
  has: function addOracle(address oracle) external override onlyOwner {
  says: only the keeper's owner adds an oracle
  for:
  - action
  - justification
- id: kowner
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: owner()(address)
  is: '0x144a98cb1CdBb23610501fE6108858D9B7D24934'
  says: the keeper's owner
  for:
  - action
  - justification
- id: kcode
  code: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  is: contract
  says: the keeper's owner is an account with code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa9dc250d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: reward root updates need 6 oracle signatures recovered with ECDSA and listed
    by the keeper; the keeper''s owner can replace oracle keys; the update delay has passed; refuter agreed, no
    objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setRewardsRoot (MerkleDistributor.sol:252,255) ECDSA-recovers 6 signers (rewardsMinOracles=6) against the keeper's list; delay passed (last+86400 < block time); keeper owner-only add/removeOracle."
  claims: "fd00a46787419b14e7a54b010cc11ea8ff0eebc2bd36ae81be13446d055e368c"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All twelve checks re-ran clean at block 26438999. The signature path is real: setRewardsRoot recovers each signature with ECDSA (line 252) and requires the recovered address to be a listed oracle in the keeper (line 255), with 6 required (rewardsMinOracles = 6). The fix path is a simple setting: removeOracle and addOracle on KeeperOracles are onlyOwner, and the keeper's owner 0x144a...934 is a live contract. The claim that the path is open at the block is checked, not asserted: lastUpdateTimestamp 1770427679 plus the 86400-second delay is long past the block timestamp 1794969479. If an oracle's account takes real code its signature stops counting and root updates stall until the keeper owner rotates the key: nothing is taken, nothing is locked, users keep claiming against the standing root. Impact liveness and INFORMATIONAL migration-notice fit PQ-17."
  claims: "fd00a46787419b14e7a54b010cc11ea8ff0eebc2bd36ae81be13446d055e368c"
related: []
---

## What happens

The reward root is updated when 6 oracles sign it, each recovered with ECDSA and looked up in the keeper's oracle list. An oracle whose account moves to real code stops counting. The update delay has passed at the block, so the path is open.

## Evidence

- [setRewardsRoot](https://etherscan.io/address/0xa9dc250df4ee9273d09cfa455da41fb1cac78d34#code) recovers each signature with ECDSA and requires the signer to be a listed oracle.

## Reviewer notes

### Mechanism

ecdsa and isor: each signature is recovered with ECDSA and the address must be listed by the keeper (keeper is the address that bytecode check keeper finds). min: 6 signatures are required. rm and add: the keeper's owner replaces oracles; kowner and kcode: that owner account and its code. delay, last, ts, dline: the delay and the last update.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for oracles with real code: ecdsa shows the recovered address is only compared with the list (isor).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
