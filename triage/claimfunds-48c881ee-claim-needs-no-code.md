---
id: claimfunds-48c881ee-claim-needs-no-code
format: 2
title: "Holders who move their account to code can no longer claim their allocation"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a holder's account takes code; then claim refuses it, and only the owner can move the allocation."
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
  whose:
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
  says: "only the owner sets allocations, for addresses that have none yet"
  for:
  - notes
- id: emergency
  source: "0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893"
  file: "ClaimFunds.sol"
  line: 382
  has: "function emergencyPullFunds(uint256 _amount) external onlyOwner"
  says: "the owner can pull any amount of the balance to itself"
  for:
  - notes
  - action
- id: update
  source: '0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893'
  file: ClaimFunds.sol
  lines:
  - 363
  - 365
  has: userToAmounts[_user] = _amount;
  says: the owner can change an unclaimed allocation, to zero too
  for:
  - what
  - notes
- id: owner
  call: '0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893'
  fn: owner()(address)
  is: '0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb'
  says: the owner is 0xa8cb...f9bb
  for:
  - notes
- id: owner-code
  code: '0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb'
  is: contract
  bytes: 171
  says: the owner is a contract
  for:
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract (328-331, 347-351) gates claim (369), which pays the caller (372); owner paths at 353, 363-365 and 377-382 match the card; node: WETH reverts, a code-less caller passes the gate"
  claims: "9419e4f8ba58a04c76ebc8ff43dd887e6bf97054f8adba622258e33853858a9d"
related: []
---

## What happens

ClaimFunds holds ETH allocated to named users and pays each only through claim, which refuses any caller that has code. A user whose account takes code can no longer claim it; the owner can still move an allocation to a new address or pull the funds.

## Evidence

- The [verified source](https://etherscan.io/address/0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893#code) pays a user only in claim, whose notContract check reverts unless extcodesize(msg.sender) == 0.
- claim called from [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code) reverts "ClaimFunds: Contract is not allowed"; from an account without code it passes that check.

## Reviewer notes

### Mechanism

claim (line 369) carries notContract (lines 328-331), which reverts with "ClaimFunds: Contract is not allowed" unless isContract(msg.sender) is false, and isContract reads extcodesize of its argument (lines 347-351). claim pays userToAmounts[msg.sender] to msg.sender (lines 369-375). The owner, a contract at 0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb, sets allocations for addresses that have none (setUsersToAmounts, line 353), can change an unclaimed allocation, to zero too (updateUserToAmount, lines 363-365), and can pull any amount of the balance (emergencyPullFunds, line 382). So it can move a migrated user's allocation to a new address without code.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: claim called from WETH reverts with "ClaimFunds: Contract is not allowed"; from the account 0x788c77f0dc39f1688ddf0b2731be0f0fc0a8ef56 (no code) it passes that check and reverts with "ClaimFunds: User is not present".

### Questions

- Is the allocation locked? The owner can move a migrated user's allocation to a new address (lines 353, 363-365), so the user loses it only if the owner does not act.
- Whose is the ETH? Anyone can send it (receive, line 324), the owner assigns it and can pull all of it (line 377): users, operator or mixed?

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: checked by a second reader; kept a candidate with the questions above.
