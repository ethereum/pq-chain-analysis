---
id: fryer-4a0ab5f6-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their USDC back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4a0ab5f62124a7fc263875cc07753966b7ab0688"
  name: "Fryer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a0ab5f62124a7fc263875cc07753966b7ab0688#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 136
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
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: tests/Fryer.sol
  line: 2119
  has: '!address(msg.sender).isContract() && msg.sender == tx.origin,'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: tests/Fryer.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: tests/Fryer.sol
  lines:
  - 1919
  - 1923
  has: noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: tests/Fryer.sol
  line: 1933
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000008c30ac0'
  from: '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8'
  is: '0x0000000000000000000000000000000000000000000000000000000008c30ac40000000000000000000000000000000000000000000000000000000008c30ac0'
  says: an account without code can call withdraw for 147 USDC
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000008c30ac0'
  from: '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8'
  override:
    '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: token
  call: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  fn: 'token()(address)'
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'the deposit token is USDC'
  for:
  - notes
  - what
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  is: 136000300
  says: 'the contract holds 136 USDC'
  for:
  - whose
  - notes
- id: vault
  call: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  fn: 'getVaultTotalDeposited(uint256)(uint256)'
  args:
  - 0
  is: 160000000
  says: '160 USDC sits in the active vault'
  for:
  - notes
- id: total
  call: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  fn: 'totalDeposited()(uint256)'
  is: 296000300
  says: 'the contract records 296 USDC for depositors'
  for:
  - notes
  - whose
- id: impl-admin
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: 'tests/Fryer.sol'
  line: 756
  has: 'require(msg.sender == impl, "FORBIDDEN");'
  says: 'the implementation address can change settings'
  for:
  - notes
- id: setter
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: 'tests/Fryer.sol'
  line: 1763
  has: 'function setEmergencyExit(bool _emergencyExit) external requireImpl {'
  says: 'a settings setter is gated to the implementation address'
  for:
  - notes
- id: repay
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: 'tests/Fryer.sol'
  lines:
  - 1956
  - 1962
  has: 'noContractAllowed'
  says: 'repay carries the same check'
  for:
  - notes
- id: liquidate
  source: '0x4a0ab5f62124a7fc263875cc07753966b7ab0688'
  file: 'tests/Fryer.sol'
  lines:
  - 1988
  - 1994
  has: 'noContractAllowed'
  says: 'liquidate carries the same check'
  for:
  - notes
- id: holder-1
  code: '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8'
  is: empty
  says: 'one of the three depositors has no code'
  for:
  - notes
- id: holder-2
  code: '0xb934c95fe5303400a9a163ba6d84f50f7262e49e'
  is: empty
  says: 'one of the three depositors has no code'
  for:
  - notes
- id: holder-3
  code: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  is: empty
  says: 'one of the three depositors has no code'
  for:
  - notes

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw carries noContractAllowed on extcodesize(msg.sender), pays only msg.sender, and reverts with 'Sorry we do not accept contract!' once the caller has code; a no-code caller takes 147 USDC today. The contract holds 136 USDC and its active vault 160 USDC, against 296 USDC recorded for depositors; the three depositor addresses have no code and no upgrade selector exists. No other card covers this address."
  claims: "e9859ad9c0ccca613dbd42f1573402703143bd4686e418e1ddecc3ae596b3ac8"
related: []
---

## What happens

This Fryer keeps the USDC that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its USDC back.

## Evidence

- [withdraw](https://etherscan.io/address/0x4a0ab5f62124a7fc263875cc07753966b7ab0688#code) refuses any caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x4a0ab5f62124a7fc263875cc07753966b7ab0688#code) lets 0x02a2109e take out 147 USDC today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change settings, but no function pays one account's deposit for it.

At the block, 3 accounts have a deposit, 296 USDC in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. repay and liquidate, which pay down a loan against the deposit, refuse an account with code too. The deposits sit mostly in a strategy, not in this contract.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x02a2109e, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
