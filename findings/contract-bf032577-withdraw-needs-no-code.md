---
id: contract-bf032577-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never claim their winnings"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then awardByRndNo refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbf0325775f276f1a4649f4b61c61e00fb1a4488f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x008895de040436831c4519747b09d57cc5b1af82"
value:
  usd: 846
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to claim what the game owes them before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for: [what, evidence-1]
- id: gate-reason
  bytecode: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for: [what, evidence-1]
- id: award-selector
  selector: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  fn: "awardByRndNo(uint256)"
  says: "the contract has an awardByRndNo(uint256) function"
  for: [what, evidence-1]
- id: started
  call: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  fn: "isStartGame()(bool)"
  is: true
  says: "the game is started, so awardByRndNo passes its first check"
  for: [what, notes]
- id: caller-with-code
  call: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  data: "0x80ec35ff0000000000000000000000000000000000000000000000000000000000000005"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "awardByRndNo called from an address with code reverts at the code-size check"
  for: [what, evidence-2, justification]
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for: [evidence-2]
- id: caller-without-code
  call: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  data: "0x80ec35ff0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x002f3f0752e66f41b7add937bd68695a5ada09c4"
  is: "0x"
  says: "awardByRndNo for round 5 called from the player, which has no code, succeeds"
  for: [evidence-2, justification]
- id: player-code
  code: "0x002f3f0752e66f41b7add937bd68695a5ada09c4"
  is: "empty"
  says: "the player's account has no code today"
  for: [evidence-2]
- id: player-nonce
  nonce: "0x002f3f0752e66f41b7add937bd68695a5ada09c4"
  is: 4
  says: "the player's key has sent transactions"
  for: [notes]
- id: player-given-code
  call: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  data: "0x80ec35ff0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x002f3f0752e66f41b7add937bd68695a5ada09c4"
  override:
    "0x002f3f0752e66f41b7add937bd68695a5ada09c4":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code"
  for: [what, evidence-2, justification, action]
- id: player-owed
  call: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  fn: "getPlayerAwardByRndNo(uint256,address)(uint256,uint256,uint256,uint256)"
  args:
  - 5
  - "0x002f3f0752e66f41b7add937bd68695a5ada09c4"
  is:
  - 0
  - 125645344107294160
  - 21000000000000000
  - 0
  says: "the player is owed 0.1466 ETH in round 5: share of the pot and referral reward, none taken"
  for: [evidence-2, notes]
- id: total-eth
  call: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  fn: "totalEth()(uint256)"
  is: 4351913000000000000
  says: "totalEth is 4.351913 ETH, the ETH paid in; the operator's fee is 5% of it"
  for: [whose, notes]
- id: fee-paid
  call: "0xbf0325775f276f1a4649f4b61c61e00fb1a4488f"
  fn: "ownerWithdraw()(uint256)"
  is: 217557650000000000
  says: "ownerWithdraw is 0.21755765 ETH, almost the whole 5% fee, already sent out"
  for: [whose, notes]
sources:
- who: "skylenet:T-01a28e9c-0aac-7284-945a-3e59b7d059ee, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate 33803b and reason in bytecode; awardByRndNo(5) reverts from WETH and from the player given code, succeeds from the player as it is"
  claims: "eca060bc4883c2a9b24828971bb68327402545982d5baaf7b7d17fcd5233cd22"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate 33803b and reason in bytecode; awardByRndNo(5) reverts from WETH and from the player given code, succeeds as it is; decompile shows no other payout"
  claims: "1577071ef373cdb1f21479000dea0266d2ed665f5bb41efd93a2c1d1f37a531d"
related: []
---

## What happens

This unverified Plague-family game keeps what each player is owed for a round, its share of the pot and referral rewards, by the player's address, and pays it in awardByRndNo, which refuses a caller that has code. A player whose account moves to code can never take out what the game keeps for it.

## Evidence

- The [bytecode](https://etherscan.io/address/0xbf0325775f276f1a4649f4b61c61e00fb1a4488f#code) reads the caller's code size and reverts with "sorry humans only"; awardByRndNo is the payout function.
- Called from a contract, awardByRndNo reverts with "sorry humans only"; [this player](https://etherscan.io/address/0x002f3f0752e66f41b7add937bd68695a5ada09c4), owed 0.1466 ETH in round 5, succeeds.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the awardByRndNo(uint256) selector. Called from WETH, awardByRndNo(5) reverts with that reason; called from a player without code, it succeeds. The decompiled awardByRndNo works out what the caller is owed from its own address and pays msg.sender; the other sends are feeWithdraw, 5% of totalEth to receiver, and refunds within a buy. An account that adopts code under EIP-8298 keeps it for good, so what the game keeps for it stays here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: isStartGame is true; awardByRndNo(5) from WETH reverts with "sorry humans only"; from 0x002f3f0752e66f41b7add937bd68695a5ada09c4 (no code, 4 transactions) it succeeds; with a state override that gives that account one byte of code it reverts with "sorry humans only". getPlayerAwardByRndNo(5, player) is 0 award, 0.12564534410729416 ETH share of the pot and 0.021 ETH referral reward, 0 withdrawn.
- Player scan: the game's 130 transactions give 19 callers; getPlayerAwardByRndNo for rounds 1 to 9 finds 12 (round, player) pairs owed 0.4133 ETH in all. Round 1 reverts with INVALID (no keys in that round). owner() is 0x008895de040436831c4519747b09d57cc5b1af82.
- Decompiled with heimdall: the only ETH sends are awardByRndNo (to the caller), feeWithdraw (to receiver, capped at 5% of totalEth less ownerWithdraw) and refunds within buyKeyByAddr; no function lets the owner move the rest.

### History

- 2026-12-19: read from its decompilation and filed from #3691; #3563 left it as a lead after awardByRndNo for round 1 hit INVALID.
- 2026-12-19: review answered the open question from a heimdall decompilation (see Checks).
