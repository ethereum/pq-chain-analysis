---
id: flytothemars-d0063fa5-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdrawByRndNo and awardByRndNo refuse it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  name: "FlyToTheMars"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0063fa52dc63dca7523d8bcf02b8ef54633937e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x38008b4b0b187f4748a0cf63b1b3e028b0db0a40"
value:
  usd: 618
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their round shares and prizes before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 114
  has: "extcodesize("
  says: "onlyHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 115
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "onlyHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdrawbyrndno-gated
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  lines:
  - 271
  - 272
  has: "onlyHuman"
  says: "withdrawByRndNo carries the onlyHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdrawbyrndno-pays-286
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 286
  has: "msg.sender.transfer(_ethOut);                                             //\u8bf4\u4e86\u8fd9\u4e48\u591a\uff0c\u8f6c\u94b1\u5427"
  says: "withdrawByRndNo pays the caller"
  for:
  - evidence-1
  - notes
- id: awardbyrndno-gated
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  lines:
  - 301
  - 302
  has: "onlyHuman"
  says: "awardByRndNo carries the onlyHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: awardbyrndno-pays-312
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 312
  has: "msg.sender.transfer(_ethOut);                               //\u8f6c\u8d26\uff0c\u63a5\u597d\u4e86"
  says: "awardByRndNo pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  data: "0x528ce7de0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdrawByRndNo called from an address with code reverts at the code-size check"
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
- id: share-60
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 278
  has: ".mul(60)"
  says: "a key holder's share is 60% of the round's ETH, by its keys"
  for:
  - what
  - notes
- id: prize-35
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 310
  has: ".mul(35)"
  says: "the round's leader gets 35% of the round's ETH"
  for:
  - what
  - notes
- id: fee-5
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 332
  has: "(totalEth.mul(5) / (100))"
  says: "the owner's fee is at most 5% of all ETH taken in"
  for:
  - whose
  - notes
- id: fee-send
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 338
  has: "owner.transfer(_total.sub(_withdrawed));"
  says: "feeWithdraw pays the owner its fee from the same balance"
  for:
  - whose
  - notes
- id: refund-1
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 187
  has: "msg.sender.transfer(_eth.sub(_ethUse));"
  says: "a buyer's unused ETH goes back in the same transaction"
  for:
  - notes
- id: refund-2
  source: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  file: "FlyToTheMars.sol"
  line: 240
  has: "msg.sender.transfer(_eth.sub(_ethUse));"
  says: "a buyer's unused ETH goes back in the same transaction"
  for:
  - notes
- id: total-eth
  call: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  fn: "totalEth()(uint256)"
  is: 6208968060000000000
  says: "all ETH the game has taken in"
  for:
  - whose
  - notes
- id: owner-withdrawn
  call: "0xd0063fa52dc63dca7523d8bcf02b8ef54633937e"
  fn: "ownerWithdraw()(uint256)"
  is: 537500500000000
  says: "the fee the owner has already taken"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawByRndNo and awardByRndNo (FlyToTheMars.sol:271-312) carry onlyHuman (114-115) and are the only payouts to holders; feeWithdraw pays only the owner's 5%, backing whose: mixed"
  claims: "04febf75f305a99e731ef66fd66e6ac60438649dafb2761fefb1d9ae71267a9e"
related: []
---

## What happens

FlyToTheMars keeps each key holder's 60% share of a round and the round leader's 35% prize, and pays them only in withdrawByRndNo and awardByRndNo, which refuse any caller that has code. A player whose account moves to code can no longer take them out.

## Evidence

- The [verified source](https://etherscan.io/address/0xd0063fa52dc63dca7523d8bcf02b8ef54633937e#code) puts withdrawByRndNo and awardByRndNo behind onlyHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdrawByRndNo reverts with "sorry humans only".

## Reviewer notes

### Mechanism

onlyHuman (lines 114-115) reads the code size of the caller and reverts unless it is zero. withdrawByRndNo pays a key holder 60% of a round's ETH in proportion to its keys (line 278), and awardByRndNo pays the round's leader 35% (line 310); both carry onlyHuman and pay the caller (lines 286, 312). The other sends return a buyer's unused ETH in the same transaction (lines 187, 240), and feeWithdraw pays the owner at most 5% of all ETH taken in (lines 332-338). So the owner's unpaid fee is the operator's part of the balance, and the rest is what key holders and leaders have not taken out.

### Checks

- At block 26,653,800: withdrawByRndNo called from WETH reverts with "sorry humans only".
- totalEth is 6.2090 ETH and ownerWithdraw 0.0005 ETH, so the owner can still take 0.30991090 ETH as its fee.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
- 2026-12-18: #3557: confirmed.
