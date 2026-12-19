---
id: fsbook-b440cf08-withdraw-needs-no-code
format: 2
title: Affiliates who move their account to code cannot withdraw their balance
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless an affiliate moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  name: "FSBook"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2586
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell affiliates to withdraw their unpaid balance before they move their accounts to code.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: gate
  source: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  file: "FSBook.sol"
  line: 84
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  file: "FSBook.sol"
  line: 85
  has: "require(_codeLength == 0, \"Human only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  file: "FSBook.sol"
  line: 81
  has: "require (_addr == tx.origin, \"Human only\");"
  says: "isHuman also requires the caller to be the transaction origin"
  for:
  - notes
- id: withdraw-gated
  source: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  file: "FSBook.sol"
  lines:
  - 384
  - 386
  has: "isHuman()"
  says: "withdraw carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-balance
  source: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  file: "FSBook.sol"
  line: 393
  has: "plyr_[_pID].aff).sub(plyr_[_pID].withdrawnAff)"
  says: "withdraw pays the affiliate's unpaid affiliate balance"
  for:
  - evidence-1
  - notes
- id: withdraw-pays
  source: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  file: "FSBook.sol"
  line: 396
  has: "address(msg.sender).transfer(_remainValue);"
  says: "withdraw pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Human only"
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
- id: caller-without-code
  call: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  data: "0x3ccfd60b"
  from: "0x2d379d1e7287b318ef76f7a3a298f270f45c369e"
  is: "0x"
  says: "withdraw called from affiliate 32, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x2d379d1e7287b318ef76f7a3a298f270f45c369e"
  is: "empty"
  says: "the affiliate's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x2d379d1e7287b318ef76f7a3a298f270f45c369e"
  is: 9
  says: "the affiliate's key has sent transactions"
  for:
  - notes
- id: player-info
  call: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  fn: "plyr_(uint256)(address,bytes32,bool,uint256,uint256,uint256,uint256,uint256)"
  args:
  - 32
  is:
  - "0x2d379d1e7287b318ef76f7a3a298f270f45c369e"
  - "0x6e62616d61737465720000000000000000000000000000000000000000000000"
  - true
  - 1013100000000000000
  - 0
  - 0
  - 0
  - 1
  says: "affiliate 32 has 1.0131 ETH of unpaid affiliate balance"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91"
  data: "0x3ccfd60b"
  from: "0x2d379d1e7287b318ef76f7a3a298f270f45c369e"
  override:
    "0x2d379d1e7287b318ef76f7a3a298f270f45c369e":
      code: "0x00"
  reverts_with: "Human only"
  says: "the same call reverts at the code-size check once the affiliate's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
---

## What happens

FSBook keeps each affiliate's unpaid share of affiliate payments and pays it only in withdraw, which refuses a caller that has code. An affiliate whose account moves to code can no longer collect its balance.

## Evidence

- The [verified source](https://etherscan.io/address/0xb440cf08bc2c78c33f3d29726d6c8ba5cbaa4b91#code) pays an affiliate's unpaid share only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "Human only"; [affiliate 32](https://etherscan.io/address/0x2d379d1e7287b318ef76f7a3a298f270f45c369e), owed 1.0131 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (FSBook.sol lines 79-87) and reverts with "Human only" unless it is zero; it also requires the caller to be the transaction origin (line 81). withdraw (lines 384-386) carries isHuman and pays plyr_[_pID].aff minus plyr_[_pID].withdrawnAff to msg.sender (lines 393-396). No other function sends ETH out. An account that adopts code under EIP-8298 keeps it for good, so its unpaid affiliate balance stays here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "Human only"; from affiliate 32 (0x2d379d1e7287b318ef76f7a3a298f270f45c369e), which has no code and has sent 9 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. plyr_(32) gives aff 1.0131 ETH and withdrawnAff 0; the contract holds 1.654 ETH.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
