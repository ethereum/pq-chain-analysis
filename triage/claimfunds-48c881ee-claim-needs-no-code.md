---
id: claimfunds-48c881ee-claim-needs-no-code
format: 2
title: "Holders who move their account to code can no longer claim their allocation"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a holder moves its account to code; then claim, the only payout to it, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  name: "ClaimFunds"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb"
value:
  usd: 155675
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell holders to claim their allocation before moving their account to code; claim refuses any caller with code."
evidence_level: onchain
checks:
- id: not-contract
  source: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  file: "ClaimFunds.sol"
  line: 329
  has: "require(!isContract(msg.sender), \"ClaimFunds: Contract is not allowed\");"
  says: "notContract reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: iscontract
  source: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  file: "ClaimFunds.sol"
  line: 349
  has: "assembly { size := extcodesize(addr) }"
  says: "isContract reads the code size of the address"
  for:
  - what
  - evidence-1
- id: claim-gated
  source: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  file: "ClaimFunds.sol"
  line: 369
  has: "notContract"
  says: "claim carries the notContract check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout
  source: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  file: "ClaimFunds.sol"
  line: 372
  has: "(bool success,) = msg.sender.call{value: _amount}(\"\");"
  says: "claim pays the caller its own allocation"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  data: "0x4e71d92d"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "ClaimFunds: Contract is not allowed"
  says: "claim called from an address with code reverts at the code-size check"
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
  call: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  data: "0x4e71d92d"
  from: "0x788c77f0dc39f1688ddf0b2731be0f0fc0a8ef56"
  reverts_with: "ClaimFunds: User is not present"
  says: "claim called from an account with no code passes the code-size check and reverts only at isClaimer"
  for:
  - evidence-2
  - justification
- id: eoa-code
  code: "0x788c77f0dc39f1688ddf0b2731be0f0fc0a8ef56"
  is: "empty"
  says: "the calling account of the previous check has no code"
  for:
  - evidence-2
- id: owner-sets
  source: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  file: "ClaimFunds.sol"
  line: 353
  has: "function setUsersToAmounts(address[] calldata _users, uint256[] calldata _amounts) external onlyOwner"
  says: "only the owner sets allocations, and it cannot name a different address for a user's allocation"
  for:
  - notes
- id: emergency
  source: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  file: "ClaimFunds.sol"
  line: 382
  has: "function emergencyPullFunds(uint256 _amount) external onlyOwner"
  says: "the owner can pull funds out but nothing pays a user whose account has code"
  for:
  - notes
  - action
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

ClaimFunds holds ETH allocated to named users and pays each only through claim, which refuses any caller that has code. A user whose account takes code can never claim its allocation; the owner can only change the amount or pull the funds.

## Evidence

- The [verified source](https://etherscan.io/address/0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893#code) pays a user only in claim, whose notContract check reverts unless extcodesize(msg.sender) == 0.
- claim called from [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code) reverts "ClaimFunds: Contract is not allowed"; from an account without code it passes.

## Reviewer notes

### Mechanism

claim (line 369) carries notContract (lines 328-331), which reverts with "ClaimFunds: Contract is not allowed" unless isContract(msg.sender) is false, and isContract reads extcodesize of its argument (lines 347-351). claim pays userToAmounts[msg.sender] to msg.sender (lines 369-375). The owner sets amounts (setUsersToAmounts, line 353) and can pull the contract's balance (emergencyPullFunds, line 382), but no path pays an allocation to an account that has code. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: claim called from WETH reverts with "ClaimFunds: Contract is not allowed"; from the account 0x788c77f0dc39f1688ddf0b2731be0f0fc0a8ef56 (no code, 303 transactions sent) it passes that check and reverts with "ClaimFunds: User is not present". Value read: $155,675. The list of allocation holders is kept by the owner's setUsersToAmounts input, not in a public list.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
