---
id: yvsvault-0b1b5c66-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their usdn3CRV back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf"
  name: "YvsVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  source: '0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf'
  file: localhost/vault.sol
  line: 215
  has: 'require(!address(msg.sender).isContract() && msg.sender == tx.origin, "withdraw: !no contract");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf'
  file: localhost/libs/erc20.sol
  line: 112
  has: extcodesize(
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf'
  file: localhost/vault.sol
  line: 214
  has: function withdraw(uint256 _amount)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf'
  file: localhost/vault.sol
  line: 269
  has: token.safeTransfer(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd57e3cc447e207645fdd84de8b1ef3ef84a64649'
  is: 0x
  says: an account without code can call withdraw for 1e-18 usdn3CRV
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd57e3cc447e207645fdd84de8b1ef3ef84a64649'
  override:
    '0xd57e3cc447e207645fdd84de8b1ef3ef84a64649':
      code: '0x00'
  reverts_with: 'withdraw: !no contract'
  says: the same call is refused once that account has one byte of code
  for: *id001
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

YvsVault keeps the usdn3CRV that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its usdn3CRV back.

## Evidence

- [withdraw](https://etherscan.io/address/0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf#code) refuses any caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x0b1b5c66b519bf7b586fff0a7bace89227ac5eaf#code) lets 0xd57e3cc4 take out 1e-18 usdn3CRV today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. withdrawAll calls withdraw, so it is refused too. Governance can take out other tokens with salvage, but not a user's deposit.

At the block, 4 accounts have a deposit, 2,136.69 usdn3CRV in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. A withdrawal also burns the vault shares the deposit gave; the large depositors have moved theirs elsewhere and must bring them back first, so the executed call takes out the smallest unit.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xd57e3cc4, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
