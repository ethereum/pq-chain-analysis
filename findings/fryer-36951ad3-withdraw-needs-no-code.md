---
id: fryer-36951ad3-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their USDT back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x36951ad303068f7965e4df62a730e3338acf0504"
  name: "Fryer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x36951ad303068f7965e4df62a730e3338acf0504#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 78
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
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  line: 2120
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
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
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  line: 1933
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000003492408'
  from: '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8'
  is: '0x00000000000000000000000000000000000000000000000000000000034924080000000000000000000000000000000000000000000000000000000003492408'
  says: an account without code can call withdraw for 55.125 USDT
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000003492408'
  from: '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8'
  override:
    '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36951ad303068f7965e4df62a730e3338acf0504'
  is: 77635720
  says: the contract holds 77.6357 USDT
  for:
  - whose
  - notes
  - evidence-2
- id: token
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: token()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the deposit token is USDT
  for:
  - notes
  - what
- id: total
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: totalDeposited()(uint256)
  args: []
  is: 217178600
  says: the contract records 217.179 USDT for depositors
  for:
  - notes
  - whose
- id: impl
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: impl()(address)
  args: []
  is: '0x8fe952be73de98f3e364149f80174df6739ceed2'
  says: the implementation address is 0x8fe952be
  for:
  - notes
- id: impl-code
  code: '0x8fe952be73de98f3e364149f80174df6739ceed2'
  is: empty
  says: the implementation address has no code
  for:
  - notes
- id: impl-nonce
  nonce: '0x8fe952be73de98f3e364149f80174df6739ceed2'
  min: 1
  says: the implementation address has sent transactions
  for:
  - notes
- id: impl-admin
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  line: 756
  has: require(msg.sender == impl, "FORBIDDEN");
  says: the implementation address can change settings
  for:
  - notes
- id: setter
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  line: 1763
  has: function setEmergencyExit(bool _emergencyExit) external requireImpl {
  says: a settings setter is gated to the implementation address
  for:
  - notes
- id: repay
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  lines:
  - 1956
  - 1962
  has: noContractAllowed
  says: repay carries the same check
  for:
  - notes
- id: liquidate
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  lines:
  - 1988
  - 1994
  has: noContractAllowed
  says: liquidate carries the same check
  for:
  - notes
- id: health
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  line: 1941
  has: '"Action blocked: unhealthy collateralization ratio"'
  says: withdraw also refuses an unhealthy account
  for:
  - notes
- id: last-deposit
  source: '0x36951ad303068f7965e4df62a730e3338acf0504'
  file: tests/Fryer.sol
  line: 1928
  has: require(block.number > _cdp.lastDeposit, "");
  says: withdraw refuses a deposit made in the same block
  for:
  - notes
- id: vault-count
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: vaultCount()(uint256)
  args: []
  is: 1
  says: the contract has one vault
  for:
  - notes
- id: vault-0
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: getVaultTotalDeposited(uint256)(uint256)
  args:
  - 0
  is: 139542880
  says: vault 0 records 139.543 USDT
  for:
  - notes
- id: emergency-exit
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: emergencyExit()(bool)
  args: []
  is: false
  says: emergency exit is off
  for:
  - notes
- id: holder-1
  code: '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8'
  is: empty
  says: one of the 2 depositors has no code
  for:
  - notes
- id: holder-2
  code: '0x4140822d1f1bf706619964a330cc622a076d23e2'
  is: empty
  says: one of the 2 depositors has no code
  for:
  - notes
- id: stake-1
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x02a2109e967e4f7374cb19bc64d2b822fdfadbd8'
  is: 110250000
  says: 0x02a2109e has 110.25 USDT in it
  for:
  - notes
- id: stake-2
  call: '0x36951ad303068f7965e4df62a730e3338acf0504'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x4140822d1f1bf706619964a330cc622a076d23e2'
  is: 106928600
  says: 0x4140822d has 106.929 USDT in it
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, its guards, the USDT total, the implementation admin and both depositors' stakes and codes re-run at the block; no other function pays the deposit."
  claims: "1b372c18312377a50b3c23b741fdc9452b999a4e5cb9ee861b0a515a622b4fb7"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, its guards, the USDT total, the implementation admin and both depositors' stakes and codes re-run at the block; no other function pays the deposit."
  claims: "b8ba64591ccdcca22208c0687a0add38165e5bec3195c58b880cc48ca938b2b5"
related: []
---

## What happens

This USDT vault keeps the USDT that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its USDT back.

## Evidence

- [withdraw](https://etherscan.io/address/0x36951ad303068f7965e4df62a730e3338acf0504#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x36951ad303068f7965e4df62a730e3338acf0504#code) holds 77.6357 USDT. 0x02a2109e can take out 55.125 USDT today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. withdraw also refuses a deposit made in the same block and one that would leave the account unhealthy. An implementation admin can change settings, but no function pays one account's deposit for it.

At the block, 2 accounts have a deposit, 217.179 USDT in all; none of them has code. The contract holds 77.6357 USDT, less than the recorded total, so not every deposit can be paid in full, code or not. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. repay and liquidate, which pay down a loan against the deposit, refuse an account with code too.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x02a2109e, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; token, total, implementation admin, guards and depositor codes added.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
