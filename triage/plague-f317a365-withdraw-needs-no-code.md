---
id: plague-f317a365-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Plague keeps each infected player's share of a round's pot and awards and pays them in awardByRndNo, which refuses any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xf317a365cfef0aa4357abd057048808a1d430402#code) puts awardByRndNo behind onlyHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), awardByRndNo reverts with "sorry humans only".

## Reviewer notes

### Mechanism

onlyHuman (lines 201-202) reads extcodesize of the caller and reverts unless it is zero. awardByRndNo carry it and pay the caller (line 491). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: awardByRndNo called from WETH reverts with "sorry humans only".

### Questions

- Which players hold a balance here, and does any path other than awardByRndNo pay it out, such as an owner function? Not read yet.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
