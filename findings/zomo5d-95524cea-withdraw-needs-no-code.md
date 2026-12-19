---
id: zomo5d-95524cea-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  name: "ZoMo5D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95524cea20f91fcad2c6cc8d6694760c28060088#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 8725
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 213
  has: "extcodesize("
  says: "NotContract reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 214
  has: "contract is not accepted"
  says: "NotContract reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  lines:
  - 569
  - 569
  has: "NotContract"
  says: "withdraw carries the NotContract check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 599
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 629
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "contract is not accepted"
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
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  data: "0x3ccfd60b"
  from: "0xec494f889a8231e016835488852551ffa772d6ef"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xec494f889a8231e016835488852551ffa772d6ef"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xec494f889a8231e016835488852551ffa772d6ef"
  is: 472
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xec494f889a8231e016835488852551ffa772d6ef"
  is: 38
  says: "the address is player 38 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 38
  is:
  - 0
  - 3530692497659982259
  - 0
  says: "player 38 has 3.530692 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  data: "0x3ccfd60b"
  from: "0x153685a03c2025b6825ae164e2ff5681ee487667"
  reverts_with: "contract is not accepted"
  says: "withdraw called by player 71, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x153685a03c2025b6825ae164e2ff5681ee487667"
  is: "delegation"
  says: "player 71's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x153685a03c2025b6825ae164e2ff5681ee487667"
  is: 71
  says: "the delegated address is player 71"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 71
  is:
  - 0
  - 22206378564975
  - 0
  says: "player 71 has 0.000022 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 980
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 985
  has: "plyr_[pID_].addr = _addr;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: grab-new
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 362
  has: "if (_pID_add == 0)"
  says: "GrabName creates an id only for an address that has none"
  for:
  - notes
- id: grab-addr
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 367
  has: "plyr_[pID_].addr = _addr;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: no-playerbook
  selector: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "receivePlayerInfo(uint256,address,bytes32,uint256)"
  absent: true
  says: "the game has no function through which a PlayerBook sends a player's address"
  for:
  - notes
- id: send-375
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 375
  has: "Z5DToken.deposit.value(msg.value)();"
  says: "GrabName sends the name fee to Z5DToken"
  for:
  - notes
- id: send-1117
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 1117
  has: "Z5DToken.deposit.value(z5dgame)();"
  says: "distributeExternal sends the token share to Z5DToken"
  for:
  - notes
- id: decl-token
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 165
  has: "0x8b4f4872434DB00eB34B9420946534179249d676"
  says: "Z5DToken is fixed in the code"
  for:
  - notes
- id: token-send-605
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 605
  has: "Z5DToken.transferTokensFromVault(plyr_[_pID].addr,token_temp);"
  says: "withdraw sends the player's token vault to the same address"
  for:
  - notes
- id: token-send-635
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 635
  has: "Z5DToken.transferTokensFromVault(plyr_[_pID].addr,token_temp);"
  says: "withdraw sends the player's token vault to the same address"
  for:
  - notes
- id: owner-credit
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  lines:
  - 225
  - 250
  has: "plyr_[_pID].win = (plyr_[_pID].win).add(amount_);"
  says: "the owner's distribution functions credit a player's win vault and move no ETH"
  for:
  - notes
- id: pot-kept
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 1045
  has: "plyr_[_winPID].win = _win.add(plyr_[_winPID].win);"
  says: "when a round ends, its shares are credited to the players' vaults"
  for:
  - whose
  - notes
- id: pot-next
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 1061
  has: "round_[_rID].pot = _res;"
  says: "the rest of the pot stays in the game for the next round"
  for:
  - whose
  - notes
- id: book-ctor
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 177
  has: "plyr_[1].addr = 0xEAc1b04cBdd484244fC0dB0A8BEdA6212fFb32b1;"
  says: "the constructor sets player 1's address"
  for:
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e53-0a04-7530-bbcd-e65a70b5c309, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate on withdraw, its full payout and token send, and the game's own write-once player ids; no round-end operator share makes whose users."
  claims: "09cbec16ef049ec1aad6bbcab6dc66a3b69bf273eb408fd28e4ec14a623915ab"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x95524cea20f91fcad2c6cc8d6694760c28060088#code) pays players only in withdraw, whose NotContract check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "contract is not accepted"; [player 38](https://etherscan.io/address/0xec494f889a8231e016835488852551ffa772d6ef), holding 3.530692 ETH, succeeds.
- [Player 71](https://etherscan.io/address/0x153685a03c2025b6825ae164e2ff5681ee487667), whose account already holds an EIP-7702 delegation, is refused today with 0.000022 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (ZoMo5D.sol line 569) carries NotContract, which reads the code size of the caller and reverts with "contract is not accepted" unless it is zero (lines 213-214). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 599 and 629), and sends the player's token vault to the same address through Z5DToken.transferTokensFromVault (lines 605 and 635). The game has no PlayerBook: the constructor sets player 1's address to 0xEAc1b04cBdd484244fC0dB0A8BEdA6212fFb32b1 (line 177), and the game itself creates an id and writes the caller's address when a new caller plays or registers a name (determinePID lines 980 and 985; GrabName lines 362 and 367); no function through which a PlayerBook sends an address exists. The other ETH sends, in GrabName and distributeExternal (lines 375 and 1117), pay Z5DToken only (Z5DToken is fixed in the code, line 165). The owner's distribution functions credit a player's win vault from the game's pools and move no ETH (lines 225-250). When a round ends, its shares are credited to the winning players and key holders and the rest stays in the pot (lines 1031, 1045-1047 and 1061), so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "contract is not accepted"; from player 38 (0xec494f889a8231e016835488852551ffa772d6ef), which has no code and has sent 472 transactions, it succeeds. Its vaults: 3.530692 ETH. Player 71 (0x153685a03c2025b6825ae164e2ff5681ee487667) already holds an EIP-7702 delegation and is refused today with 0.000022 ETH in its vaults; 1 delegated players with a balance in all.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: confirmed.
