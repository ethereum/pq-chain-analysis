---
id: star3dlong-64c6ba14-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, its only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  name: "Star3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before their accounts take code.
evidence_level: onchain
checks:
- id: gate
  source: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  file: "Star3Dlong.sol"
  line: 279
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  file: "Star3Dlong.sol"
  line: 280
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  file: "Star3Dlong.sol"
  lines:
  - 564
  - 566
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  file: "Star3Dlong.sol"
  line: 596
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  file: "Star3Dlong.sol"
  line: 624
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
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
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  data: "0x3ccfd60b"
  from: "0x459b5286e28d0dd452af4f38ffed4d302fc833c8"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x459b5286e28d0dd452af4f38ffed4d302fc833c8"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x459b5286e28d0dd452af4f38ffed4d302fc833c8"
  is: 203
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x459b5286e28d0dd452af4f38ffed4d302fc833c8"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 3428857132434778
  - 7600000000000
  says: "player 1 has 0.0034 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  data: "0x3ccfd60b"
  from: "0xa3934bc9a903b57e10e37a412bfec994eb0306ce"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 4, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xa3934bc9a903b57e10e37a412bfec994eb0306ce"
  is: "delegation"
  says: "player 4's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa3934bc9a903b57e10e37a412bfec994eb0306ce"
  is: 4
  says: "the delegated address is player 4"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 4
  is:
  - 0
  - 0
  - 2280000000000
  says: "player 4 has 0.00000228 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: vaults
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  line: 1534
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  line: 1353
  has: CompanyShare.deposit.value(_com)();
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  line: 1448
  has: CompanyShare.deposit.value(_aff)();
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-3
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  line: 1476
  has: CompanyShare.deposit.value(_dev)();
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-to-1
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  line: 190
  has: CompanyShareInterface constant private CompanyShare = CompanyShareInterface(0x
  says: the fee address is a constant of the code
  for:
  - what
  - notes
- id: name-fee
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  line: 772
  has: CompanyShare.deposit.value(msg.value)();
  says: a name registration sends its own fee to the fixed company address, not a player's vault
  for:
  - evidence-1
  - what
  - notes
- id: destroy
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  lines:
  - 1600
  - 1601
  has: suicide(0x7ce07aa2fc356fa52f622c1f4df1e8eaad7febf0);
  says: one fixed admin address can destroy the game and send its whole balance to itself
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  file: Star3Dlong.sol
  line: 1262
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: no-playerbook
  selector: '0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c'
  fn: receivePlayerInfo(uint256,address,bytes32,uint256)
  absent: true
  says: the game has no function through which a PlayerBook sends a player's address
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw, the only payout of the vaults; every other ETH send and admin path the card names pays no player; node checks all pass"
  claims: "c2a402ebc55d13cd5cd7e0d8dcf5ba9ff1cee10ffd53b21b64b1a946191b9f80"
related: []
---

## What happens

Star3Dlong keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x64c6ba14ef4e77ae7d61687382ec0aa58a73544c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x459b5286e28d0dd452af4f38ffed4d302fc833c8), holding 0.0034 ETH, succeeds.
- [Player 4](https://etherscan.io/address/0xa3934bc9a903b57e10e37a412bfec994eb0306ce), whose account already holds an EIP-7702 delegation, is refused today with 0.00000228 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 564-566) carries isHuman, which reads the caller's code size (lines 279-280) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1534 (lines 596 and 624). Its other ETH sends pay a company address fixed in the code (line 190; lines 1353, 1448 and 1476). Registering a name sends that payment's own fee to the same company address (line 772). One fixed admin address can destroy the game and send its whole balance to itself (lines 1600-1601); that pays no player. The game writes a player's address when a new caller first plays (line 1262), and no PlayerBook can send one.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x459b5286e28d0dd452af4f38ffed4d302fc833c8), which has no code and has sent 203 transactions, it succeeds. Its vaults: 0.0034 ETH. Player 4 (0xa3934bc9a903b57e10e37a412bfec994eb0306ce) already holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and is refused today with 0.00000228 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
