---
id: lastunicorn-a2fddd12-withdraw-needs-no-code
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
  address: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  name: "LastUnicorn"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa2fddd12b9a9fef488e24d446b8baf48a294a65c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 847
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw; other sends pay only TeamUnicorn (1135, 1244, corrected); player 62 withdraws without code and reverts with Safe code or a 7702 designator"
  claims: "3e063e5a83d2bdc3f171c13963746d336c3ed7bb2eac622faa2e09d49d3e5557"
related: []
checks:
- id: gate
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  line: 177
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  line: 178
  has: "require(_codeLength == 0, \"non smart contract address only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  line: 173
  has: "require (_addr == tx.origin);"
  says: "isHuman also requires the caller to be the transaction origin"
  for:
  - notes
- id: withdraw-gated
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  lines:
  - 444
  - 446
  has: "isHuman()"
  says: "withdraw carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays-1
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  line: 473
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: withdraw-pays-2
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  line: 501
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: withdraw-earnings-private
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  lines:
  - 1322
  - 1323
  has: "private"
  says: "withdrawEarnings is private, so only withdraw reaches a player's vaults"
  for:
  - notes
- id: activated
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "non smart contract address only"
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
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  data: "0x3ccfd60b"
  from: "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0"
  is: "0x"
  says: "withdraw called from player 62, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0"
  is: 7
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-info
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  fn: "plyr_(uint256)(address,bytes32,uint256,uint256,uint256,uint256)"
  args:
  - 62
  is:
  - "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0"
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  - 400000000000000000
  - 0
  - 1
  says: "player 62 has 0.4 ETH in its general vault"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 62
  is:
  - 0
  - 400000000000000000
  - 0
  says: "player 62 has 0.4 ETH in its vaults to withdraw"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  data: "0x3ccfd60b"
  from: "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0"
  override:
    "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0":
      code: "0x00"
  reverts_with: "non smart contract address only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  data: "0x3ccfd60b"
  from: "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0"
  override:
    "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "non smart contract address only"
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  data: "0x3ccfd60b"
  from: "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0"
  override:
    "0xc1c23a1e067ae05481dc7682c105b5051a4b94f0":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "non smart contract address only"
  says: "the same call reverts at the gate when the account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: contract-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  is: "541616378029178247"
  says: "the contract holds 0.541616 ETH"
  for:
  - notes
- id: other-send
  source: "0xa2fddd12b9a9fef488e24d446b8baf48a294a65c"
  file: "LastUnicorn.sol"
  line: 1135
  has: "if (!address(TeamUnicorn).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "the other ETH sends pay TeamUnicorn, not a player"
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

LastUnicorn keeps each player's winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xa2fddd12b9a9fef488e24d446b8baf48a294a65c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "non smart contract address only"; [player 62](https://etherscan.io/address/0xc1c23a1e067ae05481dc7682c105b5051a4b94f0), owed 0.4 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (LastUnicorn.sol lines 171-180) and reverts with "non smart contract address only" unless it is zero; it also requires the caller to be the transaction origin (line 173). withdraw (lines 444-446) carries isHuman and calls withdrawEarnings (lines 1322-1324), which is private, then pays the player's own address with plyr_[_pID].addr.transfer(_eth) (lines 473 and 501). The other ETH sends pay TeamUnicorn (lines 1135 and 1244), not a player's vault. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "non smart contract address only"; from player 62 (0xc1c23a1e067ae05481dc7682c105b5051a4b94f0), which has no code and has sent 7 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerVaults(62) gives 0.4 ETH; the contract holds 0.541616 ETH.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder; corrected the notes: TeamUnicorn is paid at lines 1135 and 1244, so withdraw is the only send to a player.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 7 players owed 0.54161638 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
