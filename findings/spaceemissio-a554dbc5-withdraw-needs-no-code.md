---
id: spaceemissio-a554dbc5-withdraw-needs-no-code
format: 2
title: "Investors who move their account to code cannot withdraw their dividends"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless an investor moves its account to code; then getMyDividends, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  name: "SpaceEmissio"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa554dbc57d7c20250104611ba9121e904a0358c8#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 491
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell investors to withdraw their dividends before they move their accounts to code."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notFromContract (SpaceEmissio.sol:458-461) gates getMyDividends (552) and doInvest (571); the override call reverts once the investor has code; owner functions are private"
  claims: "3e993e2f70e0d32d481a46da28719ba8a69f0c5d3091eae1e4ca41d0df09acba"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: all five investors read; whose users to mixed, because one is the admin."
  claims: "0639d5ab1dd7293e7d3da640d122764dec14e451f90e9e7feb16e425ec9b5920"
related: []
checks:
- id: "name"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  line: 411
  has: "contract SpaceEmissio"
  says: "the verified source names the contract SpaceEmissio"
  for:
  - "name"
  - "notes"
- id: "gate-code-size"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  line: 164
  has: "assembly { length := extcodesize(addr) }"
  says: "isNotContract reads the code size of its argument"
  for:
  - "what"
  - "evidence-1"
- id: "gate-require"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  line: 459
  has: "require(msg.sender.isNotContract(), \"only externally accounts\");"
  says: "notFromContract reverts unless the caller has no code"
  for:
  - "what"
  - "evidence-1"
  - "justification"
- id: "payout-gated"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  line: 552
  has: "function getMyDividends() public notFromContract balanceChanged {"
  says: "getMyDividends carries the notFromContract modifier"
  for:
  - "what"
  - "evidence-1"
  - "justification"
  - "action"
- id: "payout-line"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  line: 567
  has: "msg.sender.transfer(dividends);"
  says: "getMyDividends pays the caller"
  for:
  - "evidence-1"
  - "notes"
- id: "caller-with-code"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  data: "0xd50030ad"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "only externally accounts"
  says: "getMyDividends called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-without-code"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  data: "0xd50030ad"
  from: "0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548"
  is: "0x"
  says: "getMyDividends called from investor 0xfb7a..., which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548"
  is: "empty"
  says: "the investor's account has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548"
  is: 267
  says: "the investor's key has sent transactions"
  for:
  - "notes"
- id: "caller-code-override"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  data: "0xd50030ad"
  from: "0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548"
  override:
    "0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548":
      code: "0x00"
  reverts_with: "only externally accounts"
  says: "the same call reverts at the code-size check once the investor's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "investor-info"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  fn: "investorInfo(address)(uint256,uint256,bool)"
  args:
  - "0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548"
  is:
  - 10000000000000000
  - 1559659274
  - False
  says: "the investor has 0.01 ETH invested"
  for:
  - "evidence-2"
  - "whose"
  - "notes"
- id: "investor-dividends"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  fn: "investorDividendsAtNow(address)(uint256)"
  args:
  - "0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548"
  is: 7162611715277777
  says: "the investor has 0.00716 ETH of dividends to withdraw"
  for:
  - "evidence-2"
  - "notes"
- id: "investors-number"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  fn: "investorsNumber()(uint256)"
  is: 5
  says: "the contract has five investors"
  for:
  - "notes"
- id: "balance-eth"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  fn: "balanceETH()(uint256)"
  is: 313822164311880086
  says: "the contract reports 0.3138 ETH held"
  for:
  - "notes"
- id: "fallback-routes"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  lines: [471, 472]
  has: "getMyDividends();"
  says: "the fallback with no value calls getMyDividends"
  for:
  - "notes"
- id: "invest-gated"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  line: 571
  has: "function doInvest(address referrerAddr) public payable notFromContract balanceChanged {"
  says: "doInvest, which reinvests dividends and returns excess ETH, carries the same modifier"
  for:
  - "what"
  - "notes"
- id: "owner-private"
  source: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  file: "SpaceEmissio.sol"
  line: 485
  has: "function init(address rev1StorageAddr, uint timestamp) private onlyOwner {"
  says: "the owner functions are private, so no owner path pays out"
  for:
  - "what"
  - "justification"
- id: "fallback-with-code"
  call: "0xa554dbc57d7c20250104611ba9121e904a0358c8"
  data: "0xdeadbeef"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "only externally accounts"
  says: "the fallback, called with data that matches no function from an address with code, reverts at the same check"
  for:
  - "what"
  - "justification"
- id: admin
  call: '0xa554dbc57d7c20250104611ba9121e904a0358c8'
  fn: adminsAddress()(address)
  is: '0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548'
  says: the investor 0xfb7aca19 is the contract's admin address
  for:
  - whose
  - notes
---


## What happens

SpaceEmissio is an investment contract that keeps each investor's deposit and accrued dividends and pays the dividends only in getMyDividends, which refuses a caller that has code. An investor whose account moves to code can no longer withdraw its dividends, and no other function pays them.

## Evidence

- The [verified source](https://etherscan.io/address/0xa554dbc57d7c20250104611ba9121e904a0358c8#code) puts getMyDividends behind notFromContract, whose isNotContract reads the caller's code size and reverts with "only externally accounts".
- Called from a contract, getMyDividends reverts with "only externally accounts"; [investor 0xfb7a...](https://etherscan.io/address/0xfb7aca19ba5e01a410f6f864fb6b9e87ceb84548) succeeds with 0.00716 ETH of dividends; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

notFromContract (SpaceEmissio.sol lines 458-461) calls isNotContract (lines 162-166), which reads extcodesize of msg.sender and returns true only for zero; getMyDividends (line 552) carries the modifier and pays msg.sender.transfer(dividends) (line 567). doInvest (line 571) carries the same modifier, and the fallback with no value calls getMyDividends; no other function pays an investor. An account that adopts code under EIP-8298 keeps it for good, so its dividends stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: getMyDividends called from WETH reverts with "only externally accounts"; from investor 0xfb7a... (no code, 267 transactions) it succeeds; with a state override that gives that account one byte of code it reverts with the same reason. investorInfo gives 0.01 ETH invested; investorDividendsAtNow gives 0.00716 ETH; investorsNumber gives 5; balanceETH gives 0.3138 ETH.
- Whose: all five investors were read; they are owed 0.1635 ETH of dividends, one of them through a 7702 delegation. The investor above is the contract's admin and deployer, owed 0.0072 of the 0.3138 ETH held (2.3%), so mixed.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): source checks of the fallback, doInvest and the private owner functions and a fallback call added.
- 2026-12-20: #3960 read at block 26,670,000 (all 5 investors): 5 investors owed 0.16359742 ETH in dividends; 1 refused today (0.00151458 ETH): 0x9ec7043efb31e7ac8d2982204042ec4904780771 (0.00151458 ETH, delegation to 0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0); 1 delegated, 0 contracts.
- 2026-12-23: #4849: all five investors read; `whose` users to mixed, because one is the admin.
