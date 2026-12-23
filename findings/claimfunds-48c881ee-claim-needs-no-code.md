---
id: claimfunds-48c881ee-claim-needs-no-code
format: 2
title: "Holders who move their account to code can no longer claim their allocation"
status: confirmed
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
- id: owner-threshold
  call: '0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs three of its owners to act
  for:
  - notes
- id: owner-owners
  call: '0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb'
  fn: getOwners()(address[])
  is:
  - '0xA9ea9d99949E8d4ce1427E5fFD3B480b40d2d4Fd'
  - '0x3Ba4ca9d4DE043EbEB5437cFa676da77688C618A'
  - '0xb13579BF48b35F40BC6C4e871A41756E07219490'
  - '0x5245af7F133d9a7DA59803eB1fFA0B1709155678'
  - '0xbe62F1CF40c205fa2a7c9002E44b3058eF9D5bB5'
  says: the Safe has five owners
  for:
  - notes
- id: owner-nonce
  storage: '0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb'
  slot: '0x5'
  is: 52
  says: the Safe has executed 52 transactions
  for:
  - notes
- id: noproxy
  source: '0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893'
  file: ClaimFunds.sol
  line: 334
  has: 'require(msg.sender == tx.origin, "ClaimFunds: No proxy is allowed");'
  says: noProxy, which claim also carries, compares the caller with the transaction's origin
  for:
  - notes
- id: not-paused
  call: '0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so claim is open
  for:
  - notes
- id: unclaimed-amount
  storage: '0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893'
  slot: '0x935c87c8ce0e4a5aabf20987c5c22cebd39787beffe3f3b93e4f91cf4d9e4f0b'
  is: 11112803600000000000
  says: userToAmounts of 0x7b93f9f5fd606cc1c9f52e3eee1631b2f413897b (slot 2) holds 11.1128 ETH
  for:
  - whose
  - notes
- id: unclaimed-flag
  storage: '0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893'
  slot: '0xc003a2204561906f0838c7e7ce774cb372ea19a32a429307280de6a49ddbaf45'
  is: 0
  says: claimed of the same address (slot 3) is false, so that allocation is still owed
  for:
  - whose
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS1, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  pattern: PQ-26
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract (328-331, 347-351) gates claim (369), which pays the caller (372); owner paths at 353, 363-365 and 377-382 match the card; node: WETH reverts, a code-less caller passes the gate"
  claims: "9419e4f8ba58a04c76ebc8ff43dd887e6bf97054f8adba622258e33853858a9d"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS1, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled by checks: notContract (EXTCODESIZE) gates claim at ClaimFunds.sol:329/347-351/369, pays only msg.sender (372), the 3-of-5 Safe owner can reassign/zero/pull via setUsersToAmounts/updateUserToAmount/emergencyPullFunds"
  claims: "453dcb12acc0414fb235c01418c1531806ff17ed03d97136dd4a4a650f11a843"
related: []
---

## What happens

ClaimFunds holds ETH allocated to named users and pays each only through claim, which refuses any caller that has code. A user whose account takes code can no longer claim it; the owner can still move an allocation to a new address or pull the funds.

## Evidence

- The [verified source](https://etherscan.io/address/0x48c881ee9bc4a95de428bc0d34fe8e9691f9e893#code) pays a user only in claim, whose notContract check reverts unless extcodesize(msg.sender) == 0.
- claim called from [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code) reverts "ClaimFunds: Contract is not allowed"; from an account without code it passes that check.

## Reviewer notes

### Mechanism

claim (line 369) carries notContract (lines 328-331), which reverts with "ClaimFunds: Contract is not allowed" unless isContract(msg.sender) is false, and isContract reads extcodesize of its argument (lines 347-351). claim also carries noProxy (msg.sender == tx.origin, line 334), which a migrated account sending its own frame transaction passes under EIP-8141; notContract is the check that refuses it. claim pays userToAmounts[msg.sender] to msg.sender (lines 369-375); no other function pays a user. The owner, a 3-of-5 Safe at 0xa8cbed76a221994eab7fa632d85d6bbb54caf9bb that has executed 52 transactions, sets allocations for addresses that have none (setUsersToAmounts, line 353), can change an unclaimed allocation, to zero too (updateUserToAmount, lines 363-365), and can pull any amount of the balance (emergencyPullFunds, line 382). So a migrated user's allocation is out of its own reach, and comes back only if the owner reassigns it to an address without code.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: claim called from WETH reverts with "ClaimFunds: Contract is not allowed"; from the account 0x788c77f0dc39f1688ddf0b2731be0f0fc0a8ef56 (no code) it passes that check and reverts with "ClaimFunds: User is not present". The contract is not paused.
- Whose: the owner Safe's 52 transactions (its SafeMultiSigTransaction logs) set 1,955 allocations of 1,769.75 ETH in all, change one to zero, and send the contract 1,593.01 ETH; no pull. Reading userToAmounts (slot 2) and claimed (slot 3) of each of the 1,955 addresses at the block: 1,304 claimed, 650 unclaimed for 230.34 ETH, more than the 107.61 ETH held. So all of the balance is owed to users.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: checked by a second reader; kept a candidate with the questions above.
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS1 (Claude): the owner is a 3-of-5 Safe that can reassign a migrated user's allocation; the balance is less than the unclaimed allocations, so whose is users. Questions closed.
