---
id: contract-03740e22-withdraw-needs-no-code
format: 2
title: "Lock owners who move their account to code cannot withdraw their locks"
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no lock exists yet. Once one does, a lock owner whose account moves to code cannot withdraw it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x03740e2242cd2e0e65b13bdc920f715fba1c3468"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x03740e2242cd2e0e65b13bdc920f715fba1c3468#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6deb265a76e16676ea71e3805245bb29fad9f002"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Do not open locks here; if you do, tell lock owners to withdraw before they move their accounts to code.'
evidence_level: onchain
checks:
- id: gate
  bytecode: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  has: 333b15
  says: the code reads the code size of the caller
  for:
  - what
  - evidence-1
  - action
- id: gate-reason
  bytecode: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  has: '4e6f20636f6e74726163742063616c6c7320616c6c6f776564'
  says: the runtime code carries the revert reason No contract calls allowed
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  fn: withdraw(uint256,uint256,address,bytes)
  says: the code has the withdraw function 0xea6dfa4b
  for:
  - what
  - evidence-1
- id: withdraw-plain
  call: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  data: '0xea6dfa4b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: 'It is not valid rapid Cline! '
  says: 'withdraw from an account without code passes the code check and stops at the signature'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: withdraw-coded
  call: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  data: '0xea6dfa4b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x1111111111111111111111111111111111111122':
      code: '0x00'
  reverts_with: No contract calls allowed
  says: 'the same call is refused at the code check once the account has code'
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: owner-enables
  call: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  data: '0xed5f615600000000000000000000000011111111111111111111111111111111111111220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6deb265a76e16676ea71e3805245bb29fad9f002'
  is: 0x
  says: 'the owner can let an account create locks'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: lock-refused
  call: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  data: '0xf1c6f1f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000006b299d8700000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111122'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x59dbedd839d5f5e14f06790932ce1bff1b858dde63238b1d1fa2834db68e81cd': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
        '0x7f94739b858e72df9bc5957d5a807ef1cc4d04ad1cb6436487914e0a7725ae26': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: only Oracle
  says: 'today no lock can be made by an account the owner has not enabled'
  for:
  - evidence-2
  - notes
- id: lock-enabled
  call: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  data: '0xf1c6f1f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000006b299d8700000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111122'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x59dbedd839d5f5e14f06790932ce1bff1b858dde63238b1d1fa2834db68e81cd': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
        '0x7f94739b858e72df9bc5957d5a807ef1cc4d04ad1cb6436487914e0a7725ae26': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
    '0x03740e2242cd2e0e65b13bdc920f715fba1c3468':
      stateDiff:
        '0xe2bfd2f8f0ba75e3f397ecc0555993eef0816ff50168980c6aa7935c12e67702': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'an enabled account with 1 USDC can lock it for a user'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: no-lock-transfer
  selector: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  fn: transferLockOwnership(uint256,address)
  absent: true
  says: the code has no function to hand a lock to another account
  for:
  - what
  - notes
- id: no-locks
  storage: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the lock counter is zero, so no lock was ever made here
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x03740e2242cd2e0e65b13bdc920f715fba1c3468'
  fn: owner()(address)
  is: '0x6deb265a76e16676ea71e3805245bb29fad9f002'
  says: the owner is 0x6deb265a
  for:
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x6deb265a76e16676ea71e3805245bb29fad9f002'
  min: 100
  says: the owner is an account that sends transactions
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a34b-9375-727a-83da-89f3f105e675, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The withdraw code-size gate is proven with and without code at the caller, no function moves a lock, and the live owner can enable a lock creator with one call, so the dormant PQ-26 card holds."
  claims: "dbeee645737479b5b6bebf0e5b46b185023e6ce9c76d9fb5e707e7941aae51f3"
related:
- contract-8b00f1ad-withdraw-needs-no-code
---

## What happens

This contract is made to keep ETH and tokens in time locks and pays them out only through one withdraw, which refuses a caller that has code. A lock owner whose account moves to code cannot withdraw. No lock exists yet; the contract's owner can open it at any time.

## Evidence

- The [bytecode](https://etherscan.io/address/0x03740e2242cd2e0e65b13bdc920f715fba1c3468#code) reads the caller's code size in withdraw and reverts with "No contract calls allowed"; the same call without code passes that check.
- The [owner](https://etherscan.io/address/0x6deb265a76e16676ea71e3805245bb29fad9f002) can enable an account by one call, and an enabled account can then lock tokens for a user. No lock exists today.

## Reviewer notes

### Mechanism

The runtime code is byte for byte that of contract-8b00f1ad, which is in use and has a confirmed card. withdraw 0xea6dfa4b refuses a caller with code, then requires the lock owner's own signature and pays the lock. No function hands a lock to another account, and the code cannot change. Locks are made by accounts listed in the mapping at slot 8 ("only Oracle"); the owner lists one with 0xed5f6156(address,bool).

State: dormant. The lock counter (slot 3) is zero, so no lock exists. The owner can list an account with one call, and a listed account can lock tokens for a user, so the path can open.

### Checks

- eth_getCode at block 26,660,000: 14,205 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x6deb265a76e16676ea71e3805245bb29fad9f002
- Sourcify and Etherscan for 0x03740e2242cd2e0e65b13bdc920f715fba1c3468: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Lock run as a read-only call with 1 USDC, its approval and the listing set in the call: it passes with the listing and reverts "only Oracle" without.
- The withdraw selector and the "No contract calls allowed" revert reason are in the runtime code; no selector hands a lock to another account.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4844: filed as a copy of contract-8b00f1ad. Nothing uses it yet; filed because the owner can still open it (the lead's 12:45 ruling on #4825).
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
