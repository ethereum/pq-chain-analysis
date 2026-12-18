---
id: flytothemoon-0b588a1d-withdraw-needs-no-code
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
  address: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  name: "FlyToTheMoon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b588a1d41518991a94590a7884f52b8836df38d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1d68e3a2e604fe8805bf815c6483a54f05ff22ca"
value:
  usd: 2951
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their round shares and prizes before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 92
  has: "extcodesize("
  says: "onlyHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 93
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "onlyHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdrawbyrndno-gated
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  lines:
  - 238
  - 239
  has: "onlyHuman"
  says: "withdrawByRndNo carries the onlyHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdrawbyrndno-pays-248
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 248
  has: "msg.sender.transfer(_ethOut);"
  says: "withdrawByRndNo pays the caller"
  for:
  - evidence-1
  - notes
- id: awardbyrndno-gated
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  lines:
  - 265
  - 266
  has: "onlyHuman"
  says: "awardByRndNo carries the onlyHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: awardbyrndno-pays-276
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 276
  has: "msg.sender.transfer(_ethOut);"
  says: "awardByRndNo pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0x0b588a1d41518991a94590a7884f52b8836df38d"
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
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 243
  has: ".mul(60)"
  says: "a key holder's share is 60% of the round's ETH, by its keys"
  for:
  - what
  - notes
- id: prize-35
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 274
  has: ".mul(35)"
  says: "the round's leader gets 35% of the round's ETH"
  for:
  - what
  - notes
- id: fee-5
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 296
  has: "(totalEth.mul(5) / (100))"
  says: "the owner's fee is at most 5% of all ETH taken in"
  for:
  - whose
  - notes
- id: fee-send
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 300
  has: "owner.transfer(_total.sub(_withdrawed));"
  says: "feeWithdraw pays the owner its fee from the same balance"
  for:
  - whose
  - notes
- id: refund-1
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 159
  has: "msg.sender.transfer(_eth.sub(_ethUse));"
  says: "a buyer's unused ETH goes back in the same transaction"
  for:
  - notes
- id: refund-2
  source: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  file: "FlyToTheMoon.sol"
  line: 206
  has: "msg.sender.transfer(_eth.sub(_ethUse));"
  says: "a buyer's unused ETH goes back in the same transaction"
  for:
  - notes
- id: total-eth
  call: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  fn: "totalEth()(uint256)"
  is: 285608040753702563198
  says: "all ETH the game has taken in"
  for:
  - whose
  - notes
- id: owner-withdrawn
  call: "0x0b588a1d41518991a94590a7884f52b8836df38d"
  fn: "ownerWithdraw()(uint256)"
  is: 14280398287685128159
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawByRndNo and awardByRndNo (FlyToTheMoon.sol:238-276) carry onlyHuman (92-93) and are the only holder payouts; owner fee left is 3.75e12 wei, backing whose: users"
  claims: "b5b94e99a05096182974c66a50cffdb1725ec9992c4589d9c7db4baf629432d6"
related: []
---

## What happens

FlyToTheMoon keeps each key holder's 60% share of a round and the round leader's 35% prize, and pays them only in withdrawByRndNo and awardByRndNo, which refuse any caller that has code. A player whose account moves to code can no longer take them out.

## Evidence

- The [verified source](https://etherscan.io/address/0x0b588a1d41518991a94590a7884f52b8836df38d#code) puts withdrawByRndNo and awardByRndNo behind onlyHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdrawByRndNo reverts with "sorry humans only".

## Reviewer notes

### Mechanism

onlyHuman (lines 92-93) reads the code size of the caller and reverts unless it is zero. withdrawByRndNo pays a key holder 60% of a round's ETH in proportion to its keys (line 243), and awardByRndNo pays the round's leader 35% (line 274); both carry onlyHuman and pay the caller (lines 248, 276). The other sends return a buyer's unused ETH in the same transaction (lines 159, 206), and feeWithdraw pays the owner at most 5% of all ETH taken in (lines 296-300). The owner has taken nearly all of its fee, so what the game holds is what key holders and leaders have not taken out.

### Checks

- At block 26,653,800: withdrawByRndNo called from WETH reverts with "sorry humans only".
- totalEth is 285.6080 ETH and ownerWithdraw 14.2804 ETH, so the owner can still take 0.00000375 ETH as its fee.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
- 2026-12-18: #3557: confirmed.
