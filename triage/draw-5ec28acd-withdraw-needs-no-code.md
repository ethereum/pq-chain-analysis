---
id: draw-5ec28acd-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withDraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  name: "Draw"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 272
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
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 191
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 192
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  lines:
  - 468
  - 470
  has: "isHuman"
  says: "withDraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays-487
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 487
  has: "msg.sender.transfer(vault);"
  says: "withDraw pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  data: "0x0fdb1c10"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withDraw called from an address with code reverts at the code-size check"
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

Draw keeps each player's vault and pays it in withDraw, which refuses any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22#code) puts withDraw behind isHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withDraw reverts with "sorry humans only".

## Reviewer notes

### Mechanism

isHuman (lines 191-192) reads extcodesize of the caller and reverts unless it is zero. withDraw carry it and pay the caller (line 487). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withDraw called from WETH reverts with "sorry humans only".

### Questions

- Which players hold a balance here, and does any path other than withDraw pay it out, such as an owner function? Not read yet.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
