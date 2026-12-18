---
id: flytothemoon-0b588a1d-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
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
action: "Tell players to withdraw what the game keeps for them before they move their accounts to code."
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

FlyToTheMoon keeps each key holder's share of a round's pot and pays it in withdrawByRndNo, and the round's prize in awardByRndNo, which refuse any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x0b588a1d41518991a94590a7884f52b8836df38d#code) puts withdrawByRndNo and awardByRndNo behind onlyHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdrawByRndNo reverts with "sorry humans only".

## Reviewer notes

### Mechanism

onlyHuman (lines 92-93) reads extcodesize of the caller and reverts unless it is zero. withdrawByRndNo and awardByRndNo carry it and pay the caller (lines 248, 276). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdrawByRndNo called from WETH reverts with "sorry humans only".

### Questions

- Which players hold a balance here, and does any path other than withdrawByRndNo and awardByRndNo pay it out, such as an owner function? Not read yet.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
