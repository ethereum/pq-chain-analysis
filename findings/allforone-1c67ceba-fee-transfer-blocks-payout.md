---
id: allforone-1c67ceba-fee-transfer-blocks-payout
format: 2
title: "Players' bets stay locked if the owner's wallet takes code refusing its share"
status: confirmed
severity: HIGH
justification: "Up to 99 players' bets would be locked for good; only the owner prevents it, by handing the role to a plain account."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-28
block: 26726393
contract:
  address: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  name: "AllForOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1c67ceba2f78e8af111279dc6d59fa5ef1707781#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x38349ab77efc329bfd751387497de3bcae6a775f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Transfer ownership to an account that stays plain before the owner's wallet takes real code."
evidence_level: source
checks:
- id: fee
  source: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  file: "AllForOne.sol"
  line: 83
  has: "owner.transfer(currentBet * 1);"
  says: "the owner's share goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for: [what, evidence-1, justification, action]
- id: round
  source: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  file: "AllForOne.sol"
  lines: [78, 87]
  has: "if (playerCount[contractAddress] == currentPlayersRequired[contractAddress]) {"
  says: "the bet that fills the round pays the winner and the owner in the same call"
  for: [what, evidence-1, justification]
- id: prize
  source: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  file: "AllForOne.sol"
  line: 82
  has: "_winningAddress.transfer(currentBet * 99);"
  says: "the prize is 99 bets"
  for: [what, notes]
- id: once
  source: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  file: "AllForOne.sol"
  line: 63
  has: "require (playerRegistrationStatus[msg.sender] < currentGame[contractAddress]);"
  says: "a player bets once per round, so those already in can't send the last bet"
  for: [notes]
- id: handover-src
  source: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  file: "AllForOne.sol"
  lines: [28, 32]
  has: "function transferOwnership(address newOwner) public onlyOwner {"
  says: "only the owner can name the next owner, the wallet that gets the share"
  for: [justification, action, evidence-2, notes]
- id: hundred
  call: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  fn: "currentPlayersRequired(address)(uint256)"
  args: ["0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"]
  is: 100
  says: "a round needs 100 players"
  for: [what, evidence-1]
- id: players
  call: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  fn: "playerCount(address)(uint256)"
  args: ["0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"]
  is: 0
  says: "no bet is waiting in a round at the block"
  for: [notes]
- id: bet
  call: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  fn: "currentBet()(uint256)"
  is: 5000000000000000
  says: "a bet is 0.005 ETH"
  for: [notes]
- id: owner
  call: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  fn: "owner()(address)"
  is: "0x38349ab77efc329bfd751387497de3bcae6a775f"
  says: "the wallet that gets the share"
  for: [evidence-2, notes]
- id: owner-code
  code: "0x38349ab77efc329bfd751387497de3bcae6a775f"
  is: "empty"
  says: "the owner has no code at the block"
  for: [evidence-2]
- id: handover
  call: "0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x38349ab77efc329bfd751387497de3bcae6a775f"
  is: "0x"
  says: "the owner can name another owner"
  for: [justification, action, evidence-2]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x1c67ceba2f78e8af111279dc6d59fa5ef1707781"]
  is: 0
  says: "the contract holds no ETH"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bf21-c5ae-76ea-aa91-eafe6e56c8b3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet's 100th-bet branch pays winner and owner by 2,300-gas transfer in the same call; one bet per round and no refund lock the 99 players' bets if the owner's plain wallet takes code."
  claims: "66662d73f01a2587d922e21ec16763e0309f7b500bf362b89e0f0fb8a24e82f4"
related: []
---

## What happens

AllForOne takes equal bets until 100 players have joined. The last bet then pays the winner 99 bets and the owner one, each by a transfer that carries 2,300 gas. If the owner's wallet takes code that can't run on that, the last bet always reverts, and the other players' 99 bets stay in the contract.

## Evidence

- The [bet that fills a round](https://etherscan.io/address/0x1c67ceba2f78e8af111279dc6d59fa5ef1707781#code) pays the owner with transfer in the same call, so the round can't end if that payment fails.
- The [owner's wallet](https://etherscan.io/address/0x38349ab77efc329bfd751387497de3bcae6a775f) has no code today, and only the owner can hand the role to another account.

## Reviewer notes

### Mechanism

placeBet counts the bet, and when the count reaches 100 it sends the prize (line 82) and the owner's share (line 83) before it resets the round. Both are Solidity transfers, so either failure reverts the whole call.

The players already in the round lose by it. They can't send the last bet themselves (line 63 allows one bet per round), and the source has no refund. A new player who sends the last bet only sees it revert.

transferOwnership (lines 28-32) is the only way out, before or after a round is stuck: a plain new owner lets the last bet through. It is a setting that only the live owner can change, hence HIGH.

At the block no bet is waiting and the contract holds no ETH. A new bet can still be placed.

### Checks

- eth_getCode at block 26,726,393: 1,708 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,726,393: 0x38349ab77efc329bfd751387497de3bcae6a775f
- Sourcify for 0x1c67ceba2f78e8af111279dc6d59fa5ef1707781: verified, name AllForOne
- value at block 26,726,393: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another function that pays players: the whole source has none, and placeBet is its only payable function.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973: filed as a candidate, from the 2,300-gas pushes in code called from block 26,720,600 on.
- 2026-12-28: #6041: INFORMATIONAL to HIGH after two readings outside parithosh: the players lose, not the owner, and only the owner's setting prevents it. $0 at the block does not change that.
- 2026-12-28: a simulation no check re-ran is dropped (#6034).
