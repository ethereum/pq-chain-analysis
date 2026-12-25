---
id: runaway-e8063ee1-withdraw-needs-no-code
format: 2
title: Holders who move their account to code cannot withdraw their income
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  name: RunAway
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe8063ee1fb96e75db6081657444eed133766e0fc#code
  proxy_of:
  copies: 1
  upgradeable: 'no'
  admin:
value:
  usd: 1279
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell holders to withdraw their income before they move their accounts to code.
evidence_level: onchain
sources:
- who: skylenet:T-01a28e6e-b292-71a7-84a1-0cd6786ecf97, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyHuman gate on withdraw (372-385), paying income_ to the caller; the other sends pay the community addresses"
  claims: "7cdbf4f07b1a467f400c762ba9234480127697b62887834cddd01decde5c0a44"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "f01379d62159a0b24d733fbcedf4f469c2770d02c817988798e4e57ad4900572"
related: []
checks:
- id: gate-size
  source: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  file: RunAway.sol
  line: 22
  has: extcodesize(_addr)
  says: onlyHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  file: RunAway.sol
  line: 23
  has: require(_codeLength == 0, "sorry humans only");
  says: onlyHuman reverts with sorry humans only unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  file: RunAway.sol
  lines:
  - 372
  - 376
  has: onlyHuman()
  says: withdraw carries onlyHuman
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays
  source: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  file: RunAway.sol
  line: 382
  has: _customerAddress.transfer(myIncome);
  says: withdraw pays the caller its income
  for:
  - what
  - evidence-1
  - notes
- id: activated
  call: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  fn: activated_()(bool)
  is: true
  says: activated_ is true
  for:
  - notes
- id: income
  call: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  fn: income_(address)(uint256)
  args:
  - '0x6fb39f84d4907b8682435f5e2772e3af6fedca08'
  is: 8998354115490889
  says: the holder has 0.008998 ETH of income to withdraw
  for:
  - evidence-2
  - notes
- id: caller-weth
  call: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from a contract reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the calling address of the previous check has code
  for:
  - evidence-2
- id: caller-holder
  call: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  data: '0x3ccfd60b'
  from: '0x6fb39f84d4907b8682435f5e2772e3af6fedca08'
  is: 0x
  says: withdraw called from the holder, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-holder-code
  call: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  data: '0x3ccfd60b'
  from: '0x6fb39f84d4907b8682435f5e2772e3af6fedca08'
  override:
    '0x6fb39f84d4907b8682435f5e2772e3af6fedca08':
      code: '0x00'
  reverts_with: sorry humans only
  says: withdraw reverts at the check once the holder's account has code
  for:
  - what
  - evidence-2
  - justification
- id: holder-code
  code: '0x6fb39f84d4907b8682435f5e2772e3af6fedca08'
  is: empty
  says: the holder's account has no code today
  for:
  - evidence-2
- id: holder-nonce
  nonce: '0x6fb39f84d4907b8682435f5e2772e3af6fedca08'
  is: 47
  says: the holder's key has sent transactions
  for:
  - notes
- id: comm1-pays
  source: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  file: RunAway.sol
  line: 938
  has: msg.sender.transfer(bal);
  says: withdrawComm1 pays the community address
  for:
  - whose
  - notes
- id: comm2-pays
  source: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  file: RunAway.sol
  line: 951
  has: msg.sender.transfer(bal);
  says: withdrawComm2 pays the community address
  for:
  - whose
  - notes
- id: comm1-balance
  call: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  fn: comm1Balance_()(uint256)
  is: 113719483075126335
  says: comm1Balance_ is 0.1137 ETH
  for:
  - whose
  - notes
- id: comm2-balance
  call: '0xe8063ee1fb96e75db6081657444eed133766e0fc'
  fn: comm2Balance_()(uint256)
  is: 265345460508628164
  says: comm2Balance_ is 0.2653 ETH
  for:
  - whose
  - notes
---

## What happens

RunAway keeps each holder's income and pays it only in withdraw, which refuses a caller that has code. A holder whose account moves to code can no longer withdraw its income.

## Evidence

- The [verified source](https://etherscan.io/address/0xe8063ee1fb96e75db6081657444eed133766e0fc#code) gates withdraw on onlyHuman, which reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [a holder owed 0.008998 ETH](https://etherscan.io/address/0x6fb39f84d4907b8682435f5e2772e3af6fedca08), which has no code, succeeds.

## Reviewer notes

### Mechanism

onlyHuman reads extcodesize of the caller (RunAway.sol lines 18-25) and reverts with "sorry humans only" unless it is zero. withdraw (lines 372-385) carries isActivated, onlyHuman and checkRoundStatus, reads income_[msg.sender] and pays it with _customerAddress.transfer (line 382). The other ETH sends are withdrawComm1 and withdrawComm2 (lines 938 and 951), which also carry onlyHuman but pay the community addresses. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too. A second deployment at 0x692b856117039d424cfac420f93ab2451f3c9eb5 runs the same source with roundDuration_ set to 1 hour and no holder income; the main deployment's runtime code hash is the family id.

### Checks

- At block 26,663,900: activated_ is true; currentRoundID_ is 23 and its round has ended, so checkRoundStatus starts round 24 during the call. income_(0x6fb39f84d4907b8682435f5e2772e3af6fedca08) is 0.008998354115490889 ETH. withdraw called from WETH reverts with "sorry humans only"; from the holder, which has no code and has sent 47 transactions, it succeeds; from the holder with a state override that gives the account one byte of code it reverts with "sorry humans only". comm1Balance_ is 0.113719483075126335 ETH and comm2Balance_ is 0.265345460508628164 ETH, owed to the community addresses.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-24: copies 2 -> 1 (#3670): no other address has this exact code; the earlier count took near copies.
