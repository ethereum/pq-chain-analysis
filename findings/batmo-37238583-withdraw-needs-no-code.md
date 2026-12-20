---
id: batmo-37238583-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their balance
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  name: "BATMO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37238583c041a2f51964f23fde2710c4fbd29e9e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1140
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (BATMO.sol 193-195) gates withdraw, the only send to a player (493, 522); withdraw succeeds from player 15 and reverts with Safe code or a 7702 designator"
  claims: "e248e0c691baae989b69a46ae4c5938694c410026407fdb67d862299a6609385"
related: []
checks:
- id: gate
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  line: 194
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  line: 195
  has: "require(_codeLength == 0);"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  line: 193
  has: "require (msg.sender == tx.origin);"
  says: "isHuman also requires the caller to be the transaction origin"
  for:
  - notes
- id: withdraw-gated
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  lines:
  - 461
  - 463
  has: "isHuman()"
  says: "withdraw carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays-1
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  line: 493
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: withdraw-pays-2
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  line: 522
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: withdraw-earnings-private
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  lines:
  - 1342
  - 1343
  has: "private"
  says: "withdrawEarnings is private, so only withdraw reaches a player's vaults"
  for:
  - notes
- id: other-send
  source: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  file: "BATMO.sol"
  line: 1154
  has: "admin.transfer(_dev / 2);"
  says: "the other ETH send pays the admin"
  for:
  - notes
- id: activated
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts: true
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  data: "0x3ccfd60b"
  from: "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c"
  is: "0x"
  says: "withdraw called from player 15, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c"
  is: 54
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-info
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  fn: "plyr_(uint256)(address,bytes32,uint256,uint256,uint256,uint256,uint256)"
  args:
  - 15
  is:
  - "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c"
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 526671403512186528
  - 0
  - 0
  - 1
  - 14
  says: "player 15 has 0.526671 ETH in its winnings vault"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 15
  is:
  - 526671403512186528
  - 100132108677940
  - 0
  says: "player 15 has 0.526671 ETH in winnings and 0.000100 ETH in dividends to withdraw"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  data: "0x3ccfd60b"
  from: "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c"
  override:
    "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c":
      code: "0x00"
  reverts: true
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  data: "0x3ccfd60b"
  from: "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c"
  override:
    "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts: true
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  data: "0x3ccfd60b"
  from: "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c"
  override:
    "0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts: true
  says: "the same call reverts at the gate when the account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: contract-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x37238583c041a2f51964f23fde2710c4fbd29e9e"
  is: "729341599112859659"
  says: "the contract holds 0.729342 ETH"
  for:
  - notes
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
---

## What happens

BATMO keeps each player's winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x37238583c041a2f51964f23fde2710c4fbd29e9e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts at the code-size check; [player 15](https://etherscan.io/address/0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c), owed 0.526771 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (BATMO.sol lines 190-198) and reverts unless it is zero; it also requires msg.sender == tx.origin (line 193). withdraw (lines 461-463) carries isHuman and calls withdrawEarnings (lines 1342-1344), which is private, then pays the player's own address with plyr_[_pID].addr.transfer(_eth) (lines 493 and 522). The other ETH sends pay the admins (lines 1154-1155 and 1237) and the ObokContract (lines 1157 and 1263), not a player's vault. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts at the code-size check; from player 15 (0xf84bbb72cbe7469385e01fa765c061a6f2e2d07c), which has no code and has sent 54 transactions, it succeeds; with a state override that gives the account one byte of code it reverts too. getPlayerVaults(15) gives 0.526671 ETH in winnings and 0.000100 ETH in dividends; the contract holds 0.729342 ETH.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder; listed every other ETH send (admins at 1237, ObokContract at 1263).
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 6 players owed 0.56005931 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
