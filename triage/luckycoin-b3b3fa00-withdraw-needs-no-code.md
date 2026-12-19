---
id: luckycoin-b3b3fa00-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their balance
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  name: "LuckyCoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2665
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
reviews: []
related: []
checks:
- id: gate
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 148
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 149
  has: "require(_codeLength == 0, \"sorry humans only=================\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 147
  has: "require(tx.origin == msg.sender"
  says: "isHuman also requires the caller to be the transaction origin"
  for:
  - notes
- id: withdraw-gated
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  lines:
  - 347
  - 349
  has: "isHuman()"
  says: "withdraw carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 363
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: withdraw-earnings-private
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  lines:
  - 398
  - 399
  has: "private"
  says: "withdrawEarnings is private, so only withdraw reaches a player's vaults"
  for:
  - notes
- id: other-send-community
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 550
  has: "community_addr.transfer(_com);"
  says: "the other ETH send pays community_addr"
  for:
  - notes
- id: other-send-prize
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 586
  has: "prize_addr.transfer(prize_callback);"
  says: "the prize send pays prize_addr"
  for:
  - notes
- id: caller-with-code
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only================="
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
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is: "0x"
  says: "withdraw called from player 7, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is: 514
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-info
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  fn: "getPlayerInfoByAddress(address)(uint256,bytes32,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is:
  - 7
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  - 0
  - 0
  - 1704191924393800227
  - 0
  - 1
  says: "player 7 has 1.704192 ETH in its affiliate vault"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  override:
    "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e":
      code: "0x00"
  reverts_with: "sorry humans only================="
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
---

## What happens

LuckyCoin keeps each player's winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only================="; [player 7](https://etherscan.io/address/0x180a14af38384dc15ce96cbcabcfc8f47794ac3e), owed 1.704192 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (LuckyCoin.sol lines 144-151) and reverts with "sorry humans only=================" unless it is zero; it also requires tx.origin == msg.sender (line 147). withdraw (lines 347-349) carries isHuman and calls withdrawEarnings (lines 398-400), which is private, then pays the player's own address with plyr_[_pID].addr.transfer(_eth) (line 363). The other ETH sends pay community_addr (lines 550 and 553) or prize_addr (lines 586 and 595), not a player's vault. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only================="; from player 7 (0x180a14af38384dc15ce96cbcabcfc8f47794ac3e), which has no code and has sent 514 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerInfoByAddress gives player 7 an affiliate vault of 1.704192 ETH; the contract holds 1.704192 ETH.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
