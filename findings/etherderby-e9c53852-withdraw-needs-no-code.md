---
id: etherderby-e9c53852-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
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
action: "Tell players to withdraw their earnings before they move their accounts to code."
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
- id: gate-origin
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 232
  has: "require(msg.sender == tx.origin, \"Humans only ;)\");"
  says: "isHuman also requires the caller to be the transaction sender"
  for:
  - notes
- id: earnings
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 375
  has: "uint256 earnings = calcPlayerEarnings();"
  says: "withdrawEarnings pays the caller what it has earned and not yet taken"
  for:
  - notes
- id: refund-293
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 293
  has: "msg.sender.transfer(msg.value);"
  says: "a buy in an invalid round returns the ETH sent with it"
  for:
  - notes
- id: refund-344
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 344
  has: "msg.sender.transfer(msg.value);"
  says: "naming a horse returns the ETH sent with it"
  for:
  - notes
- id: dev-constant
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 43
  has: "address constant private DEVADDR"
  says: "the developer address is fixed in the code"
  for:
  - whose
  - notes
- id: dev-share
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  lines:
  - 448
  - 449
  has: "players_[DEVADDR].referrals"
  says: "the developer's 1% of each buy is booked to its own player record"
  for:
  - whose
  - notes
- id: dev-fallback
  source: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  file: "EtherDerby.sol"
  line: 390
  has: "players_[DEVADDR].totalReferrals"
  says: "ETH sent to the contract is booked to the developer"
  for:
  - whose
  - notes
- id: dev-stats
  call: "0xe9c53852adf6b373dfd8403db61356bc601e8234"
  fn: "getPlayerStats()(uint256,uint256,uint256,uint256,uint256)"
  from: "0xc17a40cb38598520bd7c0d5bff97d441a810a008"
  is:
  - 0
  - 0
  - 190896453492858770
  - 0
  - 190896453492858770
  says: "the developer's winnings, dividends, referrals, reinvested and withdrawn amounts"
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawEarnings (EtherDerby.sol:368-378) is the only payout and isHuman reverts for code (230-231, WETH call); no owner path; dev stats back whose: users"
  claims: "54499a772caab1c4916c616771cb712713d9a9b9161c0f8a5ebda7165527b40d"
related: []
---

## What happens

EtherDerby keeps each bettor's winnings, dividends and referral earnings and pays them only in withdrawEarnings, which refuses any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xe9c53852adf6b373dfd8403db61356bc601e8234#code) puts withdrawEarnings behind isHuman, which reverts with "Humans only ;)" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdrawEarnings reverts with "Humans only ;)".

## Reviewer notes

### Mechanism

isHuman (lines 230-232) reads the code size of the caller and reverts unless it is zero; it also requires the caller to be the transaction's sender. withdrawEarnings (lines 368-378) pays the caller what it has earned and not yet withdrawn or reinvested (line 375). The only other sends return the ETH sent with a buy in an invalid round or with naming a horse (lines 293, 344). The developer, an address fixed in the code (line 43), earns 1% of each buy and any ETH sent to the contract, booked to its own player record (lines 390, 448-449) and paid through the same withdrawEarnings. The developer has withdrawn all it earned, so what the game holds is the players'.

### Checks

- At block 26,653,800: withdrawEarnings called from WETH reverts with "Humans only ;)".
- getPlayerStats called as the developer: 0.0000 ETH earned and not yet withdrawn or reinvested.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
- 2026-12-18: #3557: confirmed.
