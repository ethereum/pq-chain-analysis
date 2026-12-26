---
id: dextokenvault-0746a9bc-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their DWE back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0746a9bc635d7855ff30f2b8f8c654302e858228"
  name: "DexTokenVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0746a9bc635d7855ff30f2b8f8c654302e858228#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x65c96e944f795f4c7b12ca88d629436c78fd7927"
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
  source: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  file: DexTokenVault.sol
  line: 915
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  file: DexTokenVault.sol
  line: 1181
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  file: DexTokenVault.sol
  lines:
  - 1108
  - 1108
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  file: DexTokenVault.sol
  lines:
  - 955
  - 955
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  file: DexTokenVault.sol
  line: 1142
  has: safeTransfer(msg.sender, currentAmount)
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x65c96e944f795f4c7b12ca88d629436c78fd7927'
  is: 0x
  says: an account without code can call withdraw for 0.1 vault shares
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x65c96e944f795f4c7b12ca88d629436c78fd7927'
  override:
    '0x65c96e944f795f4c7b12ca88d629436c78fd7927':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  fn: balanceOf()(uint256)
  is: 41343231931996028874409
  says: the vault counts 41,343.23 DWE for depositors
  for:
  - whose
  - notes
- id: holder-1
  code: '0x65c96e944f795f4c7b12ca88d629436c78fd7927'
  is: empty
  says: the only depositor has no code
  for:
  - notes
- id: owner-rescue
  source: '0x0746a9bc635d7855ff30f2b8f8c654302e858228'
  file: DexTokenVault.sol
  line: 1049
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and withdrawAll, the vault's 41,343.23 DWE and the depositor's code re-run at the block; the admin rescue refuses the deposit token."
  claims: "d0d29243485ae0c1f45a51f43396bb76ccd5c85604e5823be8c372630fdd203a"
related: []
---

## What happens

This vault stakes the DWE that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DWE back.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x0746a9bc635d7855ff30f2b8f8c654302e858228#code) refuse any caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x0746a9bc635d7855ff30f2b8f8c654302e858228#code) lets 0x65c96e94 take out 0.1 vault shares today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw and withdrawAll carry a check that reads the caller's code size, and pay only the caller. The admin's rescue function, inCaseTokensGetStuck, refuses the deposited token.

At the block, 1 account has a deposit, 39,935.92 vault shares in all; it has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. Shares are recorded per account and can't be transferred. The executed calls redeem a small part, because the vault can't pay a full withdrawal now.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x65c96e94, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
