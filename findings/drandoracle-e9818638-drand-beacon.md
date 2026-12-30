---
id: drandoracle-e9818638-drand-beacon
format: 2
title: "DrandOracle's BN254 beacon reveals GridMining's winning block in advance"
status: confirmed
severity: CRITICAL
justification: "A drand key holder knows each epoch's winning block before deposits close and takes the pot; nothing here changes it."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  name: "DrandOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
  last:
impact: funds-loss
action: "No setter or upgrade changes the oracle; a new GridMining with a post-quantum beacon is the only fix, and players must stop depositing."
evidence_level: source
checks:
- id: verify
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 65
  has: "function verifyRound(uint64 round, bytes calldata signature) public view returns (bytes32 randomness) {"
  says: verifyRound checks a round's BLS signature over BN254 and returns its randomness
  for: [what, evidence-1]
- id: hash
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 70
  has: "BLS.hashToPoint(DST, abi.encodePacked(keccak256(abi.encodePacked(round))));"
  says: the round is hashed to G1
  for: [what, notes]
- id: key
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 38
  has: "function publicKey() public pure returns (BLS.PointG2 memory) {"
  says: the drand public key is fixed in code
  for: [justification, action, what]
- id: round-for
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 58
  has: "function roundFor(uint256 closeTime) public view returns (uint64) {"
  says: the round is chosen by the close time, and nobody else can pick it
  for: [what, notes]
- id: round-at
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 53
  has: "return GENESIS_TIME + (uint256(round) - 1) * PERIOD;"
  says: the round is published at that time, 3 seconds apart on evmnet
  for: [notes]
- id: too-early
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 83
  has: "if (block.timestamp < roundTime(round)) revert TooEarly();"
  says: a round's signature can only be used once that round is published
  for: [what, notes]
- id: safety
  call: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  fn: "safetyDelay()(uint256)"
  is: 24
  says: the round used sits 24 seconds after the epoch's close
  for: [notes]
- id: no-proxy
  storage: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action, notes]
- id: admin-slot
  storage: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: no proxy admin
  for: [justification, action]
- id: no-owner
  call: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  fn: "owner()(address)"
  reverts: true
  says: the oracle has no owner to change the key or the code
  for: [justification, action, notes]
- id: no-upgrade
  bytecode: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  has: "4f1ef286"
  absent: true
  says: no upgradeToAndCall in the oracle
  for: [justification, action]
- id: oracle-immutable
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 63
  has: "IRandomnessOracle public immutable oracle;"
  says: GridMining's oracle is immutable, set once in its constructor
  for: [what, notes]
- id: oracle-call
  call: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  fn: "oracle()(address)"
  is: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  says: the consumer runs this oracle
  for: [what, evidence-1]
- id: no-set-oracle
  selector: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  fn: "setOracle(address)"
  absent: true
  says: the owner cannot point the game at another oracle
  for: [justification, action]
- id: blocks
  call: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  fn: "BLOCKS()(uint256)"
  is: 25
  says: the draw picks one of 25 blocks
  for: [what]
- id: deploy-payable
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 299
  has: "function deploy(uint32 mask, address referrer) external payable {"
  says: anyone stakes on chosen blocks with ETH
  for: [what, evidence-2]
- id: deploy-epoch
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 305
  has: "_deploy(msg.sender, currentEpoch(), mask, uint64(perBlock / UNIT), false);"
  says: a stake goes into the epoch that is open when it is sent
  for: [what, evidence-2]
- id: epoch-close
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 246
  has: "return genesis + (epoch + 1) * epochDuration;"
  says: an epoch closes five minutes after it starts
  for: [what]
- id: settle
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 394
  has: "function settle(uint256 epoch, bytes calldata signature) external nonReentrant {"
  says: anyone may settle a closed epoch with the round's signature
  for: [what, evidence-3]
- id: winning
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 404
  has: "uint8 winning = uint8(uint256(keccak256(abi.encode(rand, uint256(0)))) % BLOCKS);"
  says: the round's randomness fixes the winning block
  for: [what, evidence-3]
- id: winnings
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 529
  has: "ethWon = (uint256(ep.winnersPool) * pos.units) / winnerUnits;"
  says: the epoch's pooled stake goes to the units on the winning block
  for: [what, evidence-3]
- id: no-exit
  source: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  file: GridMining.sol
  line: 512
  has: "if (!ep.settled) return;"
  says: a stake cannot be taken back or credited before its epoch settles
  for: [what, notes]
- id: grid-owner
  call: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  fn: "owner()(address)"
  is: "0x10A2353dAaA1D477154aDb15b60306CeA99B7e2E"
  says: one owner sets the launcher, the fee collector and the gas allowance, and none of them is the oracle
  for: [notes]
- id: grid-no-upgrade
  bytecode: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  has: "52d1902d"
  absent: true
  says: the game is not an upgradeable proxy
  for: [action, justification]
- id: grid-no-pause
  bytecode: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  has: "8456cb59"
  absent: true
  says: the owner cannot pause deposits or settlement
  for: [notes, action]
- id: grid-slots
  storage: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the game is not an EIP-1967 proxy either
  for: [notes, action]
- id: grid-epoch
  call: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  fn: "currentEpoch()(uint256)"
  is: 7302
  says: "the game is in epoch 7302"
  for: [notes]
- id: grid-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x25a149077d6dff602bbd7660190597cc47fd6f0e"]
  is: 0
  says: "the game holds no ETH"
  for: [notes]
- id: grid-token
  call: "0x25a149077d6dff602bbd7660190597cc47fd6f0e"
  fn: "token()(address)"
  is: "0x9687e5acd21e8ce760982918e5144373cebc6f2c"
  says: "its token, GRID"
  for: [notes]
- id: grid-token-held
  call: "0x9687e5acd21e8ce760982918e5144373cebc6f2c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25a149077d6dff602bbd7660190597cc47fd6f0e"]
  is: 0
  says: "the game holds none of it"
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GridMining settles an epoch on keccak256(drand, 0) % 25 (404) from an oracle it sets immutably (63); stakes lock until settle (512) and no setter changes the key or the oracle."
  claims: "3b7fcad14112c2aabe7f076e10dee715a495e76c594f7f60a39c6a45f8692098"
- who: "skylenet:T-01a2c841-5519-7119-83d9-9c1b662f9fa5, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run: GridMining currentEpoch is 7302, ETH balance 0, token() is 0x9687...6f2c (GRID) and its GRID balance is 0; source checks and immutability hold."
  claims: "2b694e2b473fef9658f0e5fef9e3f08884027bf5dd776f15219075fb0366f697"
related: []
---

## What happens

GridMining settles each five-minute epoch on a drand evmnet round read from this oracle. The round is published after deposits close, but an attacker with that classical computing who recovers drand's key computes it early, stakes on the winning block and takes the epoch's pooled stake.

## Evidence

- [verifyRound](https://etherscan.io/address/0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144#code) hashes the round to G1 and checks its 64-byte signature with a BLS pairing against a key fixed in code.
- [deploy](https://etherscan.io/address/0x25a149077d6dff602bbd7660190597cc47fd6f0e#code) puts a stake on chosen blocks in the epoch that is open when it is sent, one entry per wallet.
- [settle](https://etherscan.io/address/0x25a149077d6dff602bbd7660190597cc47fd6f0e#code) turns the round into the winning block and pays that block's units the epoch's pooled stake.

## Reviewer notes

### Mechanism

DrandOracle is a stateless evmnet verifier (BLS on BN254, PERIOD 3 s, GENESIS_TIME 1727521075): roundFor (58-62) picks the first round published at or after `closeTime + safetyDelay`, the 24 s immutable from the constructor; randomnessFor (77-85) reverts TooEarly before that round's time and returns keccak256(signature) after verifyRound (65-74) checks it against the constant key publicKey() returns (38-49). No owner, no proxy, no upgrade, no setter.

GridMining 0x25a14907…6f0e (verified, 0.8.26) is the consumer: `oracle` is immutable (63), set in the constructor (199), and no setter moves it. deploy (299-306) stakes into currentEpoch() one position per wallet; epochClose (245-247) is genesis + (epoch+1)*300 s. settle (394-404) is permissionless once the epoch closed and sets `winning = keccak256(abi.encode(rand, 0)) % 25`; _winnings (521-540) pays a position on that block `winnersPool * units / winnerUnits`, and _checkpoint (507-519) returns while `!ep.settled`, so a position is locked until settlement and a loser gets nothing. The losing stake funds the pool minus a 1% admin fee and a 10% treasury cut (415-417).

With drand's key the holder computes the round for epochClose(E)+24 s during epoch E, learns `winning`, and deploys mask 1<<winning in that epoch; at settle it takes about 90% of the other players' stake and the emission, and nobody could withdraw in between. GridMining's owner sets only the launcher, the fee collector and the gas allowance (210-225), so neither contract can replace the verification.

At block 26,588,000 GridMining is in epoch 7302 and holds no ETH and no GRID. Nothing is at stake then, which decides neither the finding nor its rating.

### Checks

- both contracts verified at the block; six standard slots zero on both, no proxy upgrade path in either; DrandOracle 19,663 bytes, GridMining 15,115 bytes.
- DrandOracle: owner() reverts, safetyDelay() 24, PERIOD 3, key from a pure function.
- GridMining: owner() 0x10a2353daaa1d477154adb15b60306cea99b7e2e (EOA, nonce 32), BLOCKS() 25, potOdds 100, minUnits 100 (0.0001 ETH), token 0x9687e5acd21e8ce760982918e5144373cebc6f2c (GRID, balance 0); no pause, no upgradeToAndCall, no setOracle.
- txs_90d 5 is the study's trace count; the chain shows one transaction to the oracle in the 90 days and five settles on 2026-11-13. Left as scaffolded; the lead may want it set to 1.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: question answered: the consumer is GridMining 0x25a149077d6dff602bbd7660190597cc47fd6f0e, whose settle pays the epoch's pooled stake to the units on keccak256(drand randomness, 0) % 25 while no position can be withdrawn before settlement. Rated CRITICAL, wording moved to classical computing, proxy/owner/pause/upgrade checks added, confirmed at block 26,588,000.
- 2026-12-29: checks added for what the game holds, and counts without a check taken out (batch 28, #6034).
