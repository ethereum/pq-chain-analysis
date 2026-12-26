---
id: dextokenvault-4c11221d-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their MARCO back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4c11221d39fce56d12e46dec799f73029859b974"
  name: "DexTokenVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c11221d39fce56d12e46dec799f73029859b974#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb6eeb3ab9695979f5b2ef6df4112e63212e33ee0"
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
  source: '0x4c11221d39fce56d12e46dec799f73029859b974'
  file: cakeVault.sol
  line: 905
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x4c11221d39fce56d12e46dec799f73029859b974'
  file: cakeVault.sol
  line: 1171
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x4c11221d39fce56d12e46dec799f73029859b974'
  file: cakeVault.sol
  lines:
  - 1098
  - 1098
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x4c11221d39fce56d12e46dec799f73029859b974'
  file: cakeVault.sol
  lines:
  - 945
  - 945
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x4c11221d39fce56d12e46dec799f73029859b974'
  file: cakeVault.sol
  line: 1132
  has: safeTransfer(msg.sender, currentAmount)
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x4c11221d39fce56d12e46dec799f73029859b974'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000079b0d8f9cf5e01ad826d'
  from: '0xb6eeb3ab9695979f5b2ef6df4112e63212e33ee0'
  is: 0x
  says: an account without code can call withdraw for 574,668.61 vault shares
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x4c11221d39fce56d12e46dec799f73029859b974'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000079b0d8f9cf5e01ad826d'
  from: '0xb6eeb3ab9695979f5b2ef6df4112e63212e33ee0'
  override:
    '0xb6eeb3ab9695979f5b2ef6df4112e63212e33ee0':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x4c11221d39fce56d12e46dec799f73029859b974'
  fn: balanceOf()(uint256)
  is: 9671673694406895581602500
  says: the vault counts 9,671,673.69 MARCO for depositors
  for:
  - whose
  - notes
- id: holder-1
  code: '0xb6eeb3ab9695979f5b2ef6df4112e63212e33ee0'
  is: empty
  says: one of the two depositors has no code
  for:
  - notes
- id: holder-2
  code: '0xe669b954c0685646193f94d565c407704eb72471'
  is: empty
  says: one of the two depositors has no code
  for:
  - notes
- id: owner-rescue
  source: '0x4c11221d39fce56d12e46dec799f73029859b974'
  file: cakeVault.sol
  line: 1039
  has: require(_token != address(token), "Token cannot be same as deposit token");
  says: the admin's rescue refuses the deposit token
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and withdrawAll, the vault's 9,671,673.69 MARCO and the two depositors' code re-run at the block; the admin rescue refuses the deposit token."
  claims: "682b40e76e2dbf311a23e4970f786e803c24cc9a905390566486d6d5b920230d"
related: []
---

## What happens

This vault stakes the MARCO that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its MARCO back.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x4c11221d39fce56d12e46dec799f73029859b974#code) refuse any caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x4c11221d39fce56d12e46dec799f73029859b974#code) lets 0xb6eeb3ab take out 574,668.61 vault shares today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw and withdrawAll carry a check that reads the caller's code size, and pay only the caller. The admin's rescue function, inCaseTokensGetStuck, refuses the deposited token.

At the block, 2 accounts have a deposit, 574,668.67 vault shares in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. Shares are recorded per account and can't be transferred.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xb6eeb3ab, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
