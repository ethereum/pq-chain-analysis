---
id: vestedrewards-5dd8905a-withdraw-needs-no-code
format: 2
title: Holders with code cannot redeem vestedQUARTZ, and some cannot move it either
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to code; one that withdrew before is then stuck with the rest.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  name: VestedRewards
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x5dd8905aec612529361a35372efd5b127bb182b3#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x035f210e5d14054e8ae5a6cfa76d643aa200d56e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before the account moves to code; a holder that never withdrew can also transfer to an account without code.
evidence_level: source
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: no-code-zero
  source: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  file: contracts/VestedRewards.sol
  line: 155
  has: if (!_started() || _beneficiary.isContract()) {
  says: an account with code has nothing it can withdraw
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: nothing
  source: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  file: contracts/VestedRewards.sol
  line: 188
  has: require(amount > 0, "nothing to withdraw");
  says: withdrawing nothing is refused
  for:
  - what
  - evidence-1
  - notes
- id: for-too
  source: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  file: contracts/VestedRewards.sol
  lines:
  - 128
  - 134
  has: _withdraw(_beneficiary);
  says: 'the owner cannot withdraw for a holder that has code either: the same limit is read'
  for:
  - what
  - notes
- id: no-transfer
  source: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  file: contracts/VestedRewards.sol
  line: 78
  has: '"outgoing transfers are locked for this account"'
  says: a holder that has withdrawn once can no longer transfer the rest
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: clawback
  source: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  file: contracts/VestedRewards.sol
  line: 140
  has: function clawback() external onlyAfterGracePeriod onlyOwner
  says: the owner can take the remaining QUARTZ and close the contract
  for:
  - notes
  - justification
- id: stake
  call: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb24864c391f454cfc6135e4d93814c420eab797d'
  is: '222369431750683053104'
  says: 0xb24864c3 still holds 222.37 vestedQUARTZ
  for:
  - evidence-2
  - what
  - notes
- id: withdrew
  call: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  fn: withdrawals(address)(uint256)
  args:
  - '0xb24864c391f454cfc6135e4d93814c420eab797d'
  is: '300691744236100851718'
  says: that holder has withdrawn before, so it cannot transfer
  for:
  - evidence-2
  - what
  - notes
- id: plain
  call: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  data: '0x3ccfd60b'
  is: 0x
  from: '0xb24864c391f454cfc6135e4d93814c420eab797d'
  says: that holder can withdraw today
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  data: '0x3ccfd60b'
  reverts_with: nothing to withdraw
  from: '0xb24864c391f454cfc6135e4d93814c420eab797d'
  override:
    '0xb24864c391f454cfc6135e4d93814c420eab797d':
      code: '0x00'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: move
  call: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xf69ea6646cf682262e84cd7c67133eac59cef07b'
  - '1'
  reverts_with: outgoing transfers are locked for this account
  from: '0xb24864c391f454cfc6135e4d93814c420eab797d'
  says: its transfer to another account is refused
  for:
  - what
  - evidence-2
  - notes
- id: d-code
  code: '0x3ddc75311637b1eba20e5633025b02316b8c0f93'
  is: delegation
  says: a holder that already has code, a delegation
  for:
  - notes
- id: d-zero
  call: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  fn: withdrawable(address)(uint256)
  args:
  - '0x3ddc75311637b1eba20e5633025b02316b8c0f93'
  is: '0'
  says: that delegated holder can withdraw nothing now
  for:
  - notes
- id: d-move
  call: '0x5dd8905aec612529361a35372efd5b127bb182b3'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xf69ea6646cf682262e84cd7c67133eac59cef07b'
  - '1'
  is: 'true'
  from: '0x3ddc75311637b1eba20e5633025b02316b8c0f93'
  says: that delegated holder never withdrew, so it can still transfer to another account
  for:
  - notes
- id: held
  call: '0xba8a621b4a54e61c442f5ec623687e2a942225ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5dd8905aec612529361a35372efd5b127bb182b3'
  is: '4468557434906115653864'
  says: the contract holds 4,468.56 QUARTZ
  for:
  - what
  - whose
  - notes
---

## What happens

This contract gives QUARTZ for vestedQUARTZ, but counts an account with code as having nothing to withdraw. A holder that withdrew once also cannot transfer the rest. If its account moves to code, what it left stays locked, and the owner cannot withdraw it for the holder.

## Evidence

- [withdrawable](https://etherscan.io/address/0x5dd8905aec612529361a35372efd5b127bb182b3#code) returns zero for an account that has code, and withdraw then fails.
- [A holder](https://etherscan.io/address/0xb24864c391f454cfc6135e4d93814c420eab797d) with 222.37 vestedQUARTZ has withdrawn before. It can withdraw the rest today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and the owner's withdrawFor both go through _withdraw, which pays withdrawable(beneficiary); that is zero when the beneficiary has code. _transfer refuses a sender that has withdrawn before. A holder that never withdrew can still move its vestedQUARTZ to an account without code and redeem there, so only earlier withdrawers are stuck. At the block 71 accounts hold 4,468.56 vestedQUARTZ in all; 11 of them, with 644.88, have withdrawn before, and none of the 11 has code. Eleven others have an EIP-7702 delegation, can withdraw nothing while it is set, and never withdrew. The grace period is over: the owner can call clawback, which takes all the QUARTZ and destroys the contract.

### Checks

- eth_getCode at block 26,660,000: 6,281 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x035f210e5d14054e8ae5a6cfa76d643aa200d56e
- Sourcify for 0x5dd8905aec612529361a35372efd5b127bb182b3: verified, name VestedRewards
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block.
- Every holder was found from the token's Transfer events, and its balance, earlier withdrawals and code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
