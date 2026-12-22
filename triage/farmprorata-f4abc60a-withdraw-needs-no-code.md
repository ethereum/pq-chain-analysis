---
id: farmprorata-f4abc60a-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf4abc60a08b546fa879508f4261eb4400b55099d"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4abc60a08b546fa879508f4261eb4400b55099d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 21
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  file: browser/staking6.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  file: browser/staking6.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  file: browser/staking6.sol
  line: 941
  has: function withdraw(uint amountToWithdraw) public noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  file: browser/staking6.sol
  line: 960
  has: function emergencyWithdraw(uint amountToWithdraw) public noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  file: browser/staking6.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000cade661784d9'
  from: '0xb334d9468382f6e57a9738e93c527e01dbaed13e'
  is: 0x
  says: an account without code can call emergencyWithdraw for 0.000223057 DYP/USDT LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000cade661784d9'
  from: '0xb334d9468382f6e57a9738e93c527e01dbaed13e'
  override:
    '0xb334d9468382f6e57a9738e93c527e01dbaed13e':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x76911e11fddb742d75b83c9e1f611f48f19234e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  is: 316193195080900
  says: the contract holds 0.000316193 DYP/USDT LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0xf4abc60a08b546fa879508f4261eb4400b55099d'
  file: browser/staking6.sol
  line: 1189
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This DYP farm keeps the DYP/USDT LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xf4abc60a08b546fa879508f4261eb4400b55099d#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xf4abc60a08b546fa879508f4261eb4400b55099d#code) holds 0.000316193 DYP/USDT LP tokens. 0xb334d946 can take out 0.000223057 DYP/USDT LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 5 accounts have a stake, 0.000316193 DYP/USDT LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xb334d946, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
