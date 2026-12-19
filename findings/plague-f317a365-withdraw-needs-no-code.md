---
id: plague-f317a365-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then awardByRndNo refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xf317a365cfef0aa4357abd057048808a1d430402"
  name: "Plague"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf317a365cfef0aa4357abd057048808a1d430402#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x00ee67308138958a08c463ed144b86899537c923"
value:
  usd: 27273
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw what the game keeps for them before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 201
  has: "extcodesize("
  says: "onlyHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 202
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "onlyHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: awardbyrndno-gated
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  lines:
  - 426
  - 427
  has: "onlyHuman"
  says: "awardByRndNo carries the onlyHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: awardbyrndno-pays-491
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 491
  has: "msg.sender.transfer(_ethOut);"
  says: "awardByRndNo pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0xf317a365cfef0aa4357abd057048808a1d430402"
  data: "0x80ec35ff0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "awardByRndNo called from an address with code reverts at the code-size check"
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
- id: started
  call: "0xf317a365cfef0aa4357abd057048808a1d430402"
  fn: "isStartGame()(bool)"
  is: true
  says: "the game is started, so awardByRndNo passes its first check"
  for:
  - what
  - notes
- id: owed-by-address
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 442
  has: "playerRound_m[_rndNo][msg.sender].keys"
  says: "awardByRndNo works out what it owes from the caller's own address"
  for:
  - what
  - notes
- id: caller-without-code
  call: "0xf317a365cfef0aa4357abd057048808a1d430402"
  data: "0x80ec35ff0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00a0b711a1960be809ec46711f61fb8277431678"
  is: "0x"
  says: "awardByRndNo for round 5 called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x00a0b711a1960be809ec46711f61fb8277431678"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x00a0b711a1960be809ec46711f61fb8277431678"
  is: 1216
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-owed
  call: "0xf317a365cfef0aa4357abd057048808a1d430402"
  fn: "getPlayerAwardByRndNo(uint256,address)(uint256,uint256,uint256,uint256)"
  args:
  - 5
  - "0x00a0b711a1960be809ec46711f61fb8277431678"
  is:
  - 5551632210138288
  - 382503585937500
  - 0
  - 0
  says: "the player is owed 0.0056 ETH of award and 0.0004 ETH of share in round 5 and has taken none of it"
  for:
  - evidence-2
  - notes
- id: refund-1
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 297
  has: "msg.sender.transfer(_eth.sub(_ethUse));"
  says: "a buy sends back to the buyer what it paid above the price"
  for:
  - notes
- id: refund-2
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 348
  has: "msg.sender.transfer(_eth.sub(_ethUse));"
  says: "the second stage sends back the same way"
  for:
  - notes
- id: fee
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 581
  has: "uint256 _total = (totalEth.mul(5) / (100));"
  says: "the operator's fee is 5% of all ETH paid in"
  for:
  - whose
  - notes
- id: fee-send
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  line: 585
  has: "receiver.transfer(_total.sub(_withdrawed));"
  says: "feeWithdraw sends the fee to receiver"
  for:
  - notes
- id: receiver-owner
  source: "0xf317a365cfef0aa4357abd057048808a1d430402"
  file: "Plague.sol"
  lines:
  - 608
  - 612
  has: "onlyOwner()"
  says: "only the owner may change receiver"
  for:
  - notes
- id: total-eth
  call: "0xf317a365cfef0aa4357abd057048808a1d430402"
  fn: "totalEth()(uint256)"
  is: 222239718599708382505
  says: "222.24 ETH has been paid in, so the fee is 11.112 ETH"
  for:
  - whose
- id: fee-paid
  call: "0xf317a365cfef0aa4357abd057048808a1d430402"
  fn: "ownerWithdraw()(uint256)"
  is: 11111985929985419125
  says: "the whole fee has already been sent out, so what the game holds is the players'"
  for:
  - whose
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyHuman (Plague.sol 201-202) gates awardByRndNo (426-427), which pays msg.sender what its address is owed (442, 491); other sends are refunds within a buy (297, 348) and the operator fee (581, 585); node calls agree"
  claims: "34ebbfa752e863592e5866f4fda7a132be9dce2e54c88ab6222e7ec3680b877f"
related: []
---

## What happens

Plague keeps what each player is owed for a round, its share of the pot, awards and referral rewards, by the player's address, and pays it only in awardByRndNo, which refuses a caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xf317a365cfef0aa4357abd057048808a1d430402#code) puts awardByRndNo behind onlyHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract, awardByRndNo reverts with "sorry humans only"; [a player](https://etherscan.io/address/0x00a0b711a1960be809ec46711f61fb8277431678) owed 0.0059 ETH in round 5 succeeds.

## Reviewer notes

### Mechanism

onlyHuman (Plague.sol lines 201-202) reads the code size of the caller and reverts with "sorry humans only" unless it is zero. awardByRndNo (lines 426-427) carries it, works out what it owes from the caller's own address (lines 442, 445 and 451) and pays msg.sender (line 491). No stored address is involved: a player is its address. The other sends of ETH are refunds of what a buy paid above the price, to the buyer in the same call (lines 297 and 348), and feeWithdraw, which sends 5% of all ETH paid in to receiver (lines 581 and 585); only the owner may change receiver (lines 608-612). totalEth is 222.24 ETH and ownerWithdraw is 11.112 ETH, the whole fee, so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so what it is owed stays here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: isStartGame is true; awardByRndNo called from WETH reverts with "sorry humans only"; awardByRndNo(5) from 0x00a0b711a1960be809ec46711f61fb8277431678, which has no code and has sent 1,216 transactions, succeeds. It is owed 0.0056 ETH of award and 0.0004 ETH of share in round 5 and has taken none of it.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
- 2026-12-19: #3557: the question on other payouts answered from the source (only refunds within a buy and the operator's fee, already paid); confirmed.
