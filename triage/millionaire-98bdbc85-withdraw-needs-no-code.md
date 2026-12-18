---
id: millionaire-98bdbc85-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x98bdbc858822415c626c13267594fbc205182a1f"
  name: "Millionaire"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x98bdbc858822415c626c13267594fbc205182a1f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 895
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
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 177
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 178
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  lines:
  - 265
  - 268
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays-274
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 274
  has: "msg.sender.transfer(amount);"
  says: "withdraw pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Millionaire keeps each player's earnings and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x98bdbc858822415c626c13267594fbc205182a1f#code) puts withdraw behind isHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdraw reverts with "sorry humans only".

## Reviewer notes

### Mechanism

isHuman (lines 177-178) reads extcodesize of the caller and reverts unless it is zero. withdraw carry it and pay the caller (line 274). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only".

### Questions

- Which players hold a balance here, and does any path other than withdraw pay it out, such as an owner function? Not read yet.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
