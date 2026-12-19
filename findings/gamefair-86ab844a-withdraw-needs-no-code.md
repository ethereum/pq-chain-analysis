---
id: gamefair-86ab844a-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw or redeem
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdrawProfit and redeem refuse it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  name: GameFair
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86ab844a067094ec2c5a4bade21fcf2aeee32122#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0xb61f5a335acb482c23af25e76d7c7b3fea873059'
value:
  usd: 21755
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their profits and redeem their unlocks before they move their accounts to code.
evidence_level: onchain
sources:
- who: skylenet:T-01a28e6e-b292-71a7-84a1-0cd6786ecf97, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman extcodesize gate (362-370) on withdrawProfit and redeem, both paying msg.sender; only other send is the dev fee"
  claims: "4fcca8d34d539ca77945fafbab5862419b01b4c6b1a875dbfe0b4c3ec291ae09"
related: []
checks:
- id: gate-size
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 366
  has: extcodesize(addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 367
  has: require(codeLength == 0, "sorry humans only");
  says: isHuman reverts with sorry humans only unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 368
  has: require(tx.origin == msg.sender, "sorry, human only");
  says: isHuman also requires the caller to be the transaction sender
  for:
  - notes
- id: withdrawprofit-gated
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  lines:
  - 505
  - 507
  has: isHuman()
  says: withdrawProfit carries isHuman
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdrawprofit-pays
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 520
  has: sendMoneyToUser(msg.sender, resultMoney);
  says: withdrawProfit pays the caller
  for:
  - evidence-1
  - notes
- id: payout-transfer
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 538
  has: userAddress.transfer(money);
  says: the payout transfers ETH to the user's address
  for:
  - evidence-1
  - notes
- id: redeem-gated
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 653
  has: function redeem() public isHuman() {
  says: redeem carries isHuman
  for:
  - what
  - evidence-1
  - justification
  - action
- id: redeem-pays
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 670
  has: sendMoneyToUser(msg.sender, resultMoney);
  says: redeem pays the caller
  for:
  - evidence-1
  - notes
- id: game-info
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  fn: getGameInfo()(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is:
  - 1
  - 6
  - 1577189550
  - 13887500000000000000
  - 15490250000000000000
  - 7
  - 17000000000000000000
  - 7
  - 17000000000000000000
  - 100
  - 1
  - 80
  says: the game is in status 1 with 13.8875 ETH and 15.49 ETH of user assets
  for:
  - what
  - notes
- id: player-id
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  fn: indexMapping(uint256)(address)
  args:
  - 2
  is: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  says: address 0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26 is player 2
  for:
  - evidence-2
  - notes
- id: player-info
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  fn: getUserInfo(address,uint256)(uint256[11],uint256,string,string)
  args:
  - '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  - 0
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is:
  - - 2
    - 0
    - 2
    - 9000000000000000000
    - 0
    - 9000000000000000000
    - 315000000000000000
    - 46500000000000000
    - 315000000000000000
    - 46500000000000000
    - 9
  - 3
  - cc9e26
  - '873059'
  says: player 2 has 9 ETH unlocked and 0.315 ETH static plus 0.0465 ETH dynamic profit
  for:
  - evidence-2
  - notes
- id: unlock
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  fn: getLatestUnlockAmount(address)(uint256)
  args:
  - '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is: 9000000000000000000
  says: player 2 has 9 ETH unlocked to redeem
  for:
  - what
  - evidence-2
  - justification
- id: player3-info
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  fn: getUserInfo(address,uint256)(uint256[11],uint256,string,string)
  args:
  - '0x0e891382f0400c7d48a605bd6e051ce3d16ad5b8'
  - 0
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is:
  - - 3
    - 0
    - 1
    - 1000000000000000000
    - 0
    - 1000000000000000000
    - 25000000000000000
    - 3750000000000000
    - 25000000000000000
    - 3750000000000000
    - 1
  - 1
  - 6ad5b8
  - cc9e26
  says: player 3 has 1 ETH unlocked and 0.02875 ETH of profit
  for:
  - notes
- id: player4-info
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  fn: getUserInfo(address,uint256)(uint256[11],uint256,string,string)
  args:
  - '0xebff8530aaf8564055e8dedb56aed5b6b83e1eb4'
  - 0
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is:
  - - 4
    - 0
    - 1
    - 2000000000000000000
    - 0
    - 2000000000000000000
    - 50000000000000000
    - 0
    - 50000000000000000
    - 0
    - 2
  - 0
  - 3e1eb4
  - 6ad5b8
  says: player 4 has 2 ETH unlocked and 0.05 ETH of profit
  for:
  - notes
- id: player5-info
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  fn: getUserInfo(address,uint256)(uint256[11],uint256,string,string)
  args:
  - '0xf63ad3a4849bbe365b69c2d84a2d2f1c46abcf05'
  - 0
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is:
  - - 5
    - 0
    - 1
    - 2000000000000000000
    - 0
    - 2000000000000000000
    - 50000000000000000
    - 0
    - 50000000000000000
    - 0
    - 2
  - 0
  - abcf05
  - cc9e26
  says: player 5 has 2 ETH unlocked and 0.05 ETH of profit
  for:
  - notes
- id: caller-weth-withdrawprofit
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  data: '0x959499b6'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdrawProfit called from a contract reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the calling address of the previous check has code
  for:
  - evidence-2
- id: caller-player-withdrawprofit
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  data: '0x959499b6'
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is: 0x
  says: withdrawProfit called from player 2, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-player-code-withdrawprofit
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  data: '0x959499b6'
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  override:
    '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26':
      code: '0x00'
  reverts_with: sorry humans only
  says: withdrawProfit reverts at the check once player 2's account has code
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is: empty
  says: player 2's account has no code today
  for:
  - evidence-2
- id: player-nonce
  nonce: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is: 2
  says: player 2's key has sent transactions
  for:
  - notes
- id: caller-weth-redeem
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  data: '0xbe040fb0'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: redeem called from a contract reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: caller-player-redeem
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  data: '0xbe040fb0'
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  is: 0x
  says: redeem called from player 2, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-player-code-redeem
  call: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  data: '0xbe040fb0'
  from: '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26'
  override:
    '0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26':
      code: '0x00'
  reverts_with: sorry humans only
  says: redeem reverts at the check once player 2's account has code
  for:
  - what
  - evidence-2
  - justification
- id: other-send
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 759
  has: devAddr.transfer(amount.div(16));
  says: the only other ETH send pays devAddr
  for:
  - notes
- id: other-send-site
  source: '0x86ab844a067094ec2c5a4bade21fcf2aeee32122'
  file: GameFair.sol
  line: 431
  has: sendFeetoAdmin(msg.value);
  says: that send runs only in seizeInvest
  for:
  - notes
---

## What happens

GameFair keeps each player's profit and unlocked stake and pays them only in withdrawProfit and redeem, which refuse a caller that has code. A player whose account moves to code can no longer collect either.

## Evidence

- The [verified source](https://etherscan.io/address/0x86ab844a067094ec2c5a4bade21fcf2aeee32122#code) gates withdrawProfit and redeem on isHuman, which reverts unless the caller has no code.
- Called from a contract, both revert with "sorry humans only"; [player 2](https://etherscan.io/address/0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26), owed 9 ETH unlocked plus 0.3615 ETH of profit, succeeds.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (GameFair.sol lines 362-370) and reverts with "sorry humans only" unless it is zero; it also requires tx.origin == msg.sender (line 368). withdrawProfit (lines 505-527) and redeem (lines 653-679) both carry isHuman and pay msg.sender through sendMoneyToUser, which calls userAddress.transfer (lines 537-539). The only other ETH send is sendFeetoAdmin, which pays devAddr (line 759) from seizeInvest (line 431). An account that adopts code under EIP-8298 keeps it for good, so its profit and unlocked stake stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: getGameInfo gives rid 1, six users, 13.8875 ETH balance, 15.49025 ETH of user assets and gameStatus 1. Player 2 (0xa9dff09a3dc51f9b1d725fd7ac0f5fc328cc9e26) has 9 ETH unlocked (getLatestUnlockAmount) and 0.315 ETH static plus 0.0465 ETH dynamic profit (getUserInfo); players 3, 4 and 5 hold 1, 2 and 2 ETH unlocked with 0.02875, 0.05 and 0.05 ETH of profit. withdrawProfit and redeem called from WETH revert with "sorry humans only"; called from player 2, which has no code and has sent 2 transactions, both succeed; called from player 2 with a state override that gives the account one byte of code, both revert with "sorry humans only". Players 1 to 6 all have no code today.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
