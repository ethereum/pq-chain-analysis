---
id: saturn-43aa26d6-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their ETH
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then transfer, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  name: Saturn
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x43aa26d63e1b245e940ffdf8e394a229069639df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0x756b61319885ac3e04b71f32cceb6daaedad2663'
value:
  usd: 2431
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their balance before they move their accounts to code.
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
  note: "tools/verify_card.py, another model, from --prepare: isAccount extcodesize gate (346-353) on transfer's withdraw branch (474-520), the only player payout; other sends pay feeOwner"
  claims: "0efc98fa6aab8399592eb1c018a67be84a48fb16a2ce3d3a761b89ff56ed79e5"
related: []
checks:
- id: gate-size
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 350
  has: extcodesize(_address)
  says: isAccount reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 351
  has: require(_codeLength == 0 && tx.origin == msg.sender);
  says: isAccount reverts unless the caller has no code and is the transaction sender
  for:
  - what
  - evidence-1
  - justification
- id: transfer-gated
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 474
  has: function transfer(address _to, uint256 _value) isActivated isAccount public returns (bool) {
  says: transfer carries isAccount
  for:
  - what
  - evidence-1
  - justification
  - action
- id: transfer-to-self
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 475
  has: require(_to == address(this));
  says: transfer requires the contract as destination
  for:
  - notes
- id: fee-calc
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 503
  has: 'uint256 _fee = _eth.mul(feeIndex >= feePercents.length ? 0 : feePercents[feeIndex]).div(1000);'
  says: transfer takes the fee percentage from feePercents
  for:
  - notes
- id: transfer-pays
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 509
  has: msg.sender.transfer(_eth);
  says: transfer pays the caller its ETH
  for:
  - what
  - evidence-1
  - notes
- id: fee-send
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 862
  has: feeOwner.transfer(feeAmount);
  says: sendFeeIfAvailable pays feeOwner
  for:
  - whose
  - notes
- id: fee-withdraw
  source: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  file: Saturn.sol
  line: 889
  has: feeOwner.transfer(_amount);
  says: withdrawFee pays feeOwner
  for:
  - whose
  - notes
- id: fee-index
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: feeIndex()(uint256)
  is: 0
  says: feeIndex is 0
  for:
  - notes
- id: fee-percent
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: feePercents(uint256)(uint8)
  args:
  - 0
  is: 150
  says: the first fee is 150 out of 1000
  for:
  - notes
- id: player-info
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: playerOf(address)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7'
  is:
  - 3
  - 1091000001000000000
  - 364637205686370778
  - 0
  - 0
  - 10944361774553537582022
  - 1534896000
  - 950478596257926972146
  says: player 3 has 0.364637205686370778 ETH balance and 10,944.361774553537582022 tokens
  for:
  - evidence-2
  - notes
- id: share-pot
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: sharePot()(uint256)
  is: 4461740191045692579
  says: the share pot holds 4.4617 ETH
  for:
  - evidence-2
  - notes
- id: total-supply
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: totalSupply()(uint256)
  is: 91822154315626316960819
  says: the token supply is 91,822.15 tokens
  for:
  - notes
- id: finish-time
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: finishTime()(uint256)
  is: 1534968192
  says: the game's finish time has passed
  for:
  - notes
- id: winner
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: winner()(address)
  is: '0xea996d31226fda92b599b0e0f3f0cf7d11139030'
  says: the winner is already set
  for:
  - notes
- id: fee-amount
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: feeAmount()(uint256)
  is: 597167445661701833
  says: feeAmount is 0.5972 ETH, held for feeOwner
  for:
  - whose
  - notes
- id: caller-weth
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  - 80000000000000000
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts: true
  says: transfer called from a contract reverts at the code-size check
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
- id: caller-player
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  - 80000000000000000
  from: '0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7'
  is: true
  says: transfer called from player 3, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-player-code
  call: '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x43aa26d63e1b245e940ffdf8e394a229069639df'
  - 80000000000000000
  from: '0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7'
  override:
    '0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7':
      code: '0x00'
  reverts: true
  says: transfer reverts once player 3's account has code
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: '0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7'
  is: empty
  says: player 3's account has no code today
  for:
  - evidence-2
- id: player-nonce
  nonce: '0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7'
  is: 16
  says: player 3's key has sent transactions
  for:
  - notes
---

## What happens

Saturn keeps each player's ETH balance and share of the pot and pays them only in transfer, which refuses a caller that has code. A player whose account moves to code can no longer withdraw its ETH.

## Evidence

- The [verified source](https://etherscan.io/address/0x43aa26d63e1b245e940ffdf8e394a229069639df#code) gates transfer on isAccount, which reverts unless the caller has no code and is the transaction sender.
- Called from a contract, transfer reverts; [player 3](https://etherscan.io/address/0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7), owed 0.762 ETH after a 15% fee, succeeds.

## Reviewer notes

### Mechanism

isAccount reads extcodesize of the caller and requires it to be zero and tx.origin == msg.sender (Saturn.sol lines 346-353). transfer (lines 474-520) carries isActivated and isAccount, requires _to == address(this) (line 475), computes the player's share of sharePot from its token balance and adds its ethBalance (lines 489-499). For the withdraw branch (value 0.08 tokens) it takes feePercents[feeIndex] from the amount (line 503) and pays msg.sender.transfer(_eth) (line 509). feeIndex is 0, so the fee is 150/1000, or 15%. The other ETH sends pay feeOwner (lines 862 and 889), not a player. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: playerOf(0x41cb335e98d2bbcc315fa8b1bac7d6a39954e8e7) is pid 3 with ethBalance 0.364637205686370778 ETH, ethShareWithdraw 0 and tokenBalance 10,944.361774553537582022; sharePot is 4.461740191045692579 ETH and totalSupply is 91,822.154315626316960819 tokens, so the player's share is 0.531798661867810493 ETH and the gross amount is 0.896435867554181271 ETH; with the 15% fee (feeIndex 0, feePercents[0] 150) transfer pays 0.761970487421054081 ETH. The game's finish time has passed and its winner is already set (0xea996d31226fda92b599b0e0f3f0cf7d11139030), so endGame changes nothing. transfer called from WETH reverts; from player 3, which has no code and has sent 16 transactions, it succeeds; from player 3 with a state override that gives the account one byte of code it reverts. feeAmount is 0.597167445661701833 ETH, held for feeOwner.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
