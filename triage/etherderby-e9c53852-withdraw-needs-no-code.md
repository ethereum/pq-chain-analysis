---
id: etherderby-e9c53852-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdrawEarnings refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  name: "EtherDerby"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9c53852adf6b373dfd8403db61356bc601e8234#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 749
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
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 230
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 231
  has: "require(codeLength == 0, \"Humans only ;)\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdrawearnings-gated
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  lines:
  - 368
  - 370
  has: "isHuman"
  says: "withdrawEarnings carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdrawearnings-pays-378
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 378
  has: "msg.sender.transfer(earnings);"
  says: "withdrawEarnings pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  data: "0xb73c6ce9"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Humans only ;)"
  says: "withdrawEarnings called from an address with code reverts at the code-size check"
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

EtherDerby keeps each bettor's winnings and referral earnings and pays them in withdrawEarnings, which refuses any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xe9c53852adf6b373dfd8403db61356bc601e8234#code) puts withdrawEarnings behind isHuman, which reverts with "Humans only ;)" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdrawEarnings reverts with "Humans only ;)".

## Reviewer notes

### Mechanism

isHuman (lines 230-231) reads extcodesize of the caller and reverts unless it is zero. withdrawEarnings carry it and pay the caller (line 378). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdrawEarnings called from WETH reverts with "Humans only ;)".

### Questions

- Which players hold a balance here, and does any path other than withdrawEarnings pay it out, such as an owner function? Not read yet.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
