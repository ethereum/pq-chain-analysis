---
id: dcbvault-09148910-withdraw-needs-no-code
format: 2
title: 'Stakers of this Decubate vault whose account has code cannot leave'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 3 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x091489106a7fda3f78e6de19b22bc746b4b66d34"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x091489106a7fda3f78e6de19b22bc746b4b66d34#code
  proxy_of: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x94bc6ef6fd7062698f91ee5aa2c92f0d1bf4aca4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  storage: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009847526aea83fee3a442f1fc77b4eb794c1f0f94'
  says: the proxy runs the code at 0x9847526a
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 52
  has: require(!msg.sender.isContract(), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 45
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  lines:
  - 218
  - 218
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  lines:
  - 121
  - 121
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 240
  has: token.safeTransfer(msg.sender, currentAmount);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a4a582d84a9d89f510de5bc21ad5ace7d5e181be'
  is: '0x0000000000000000000000000000000000000000000007c1a715a10c7c0559b1000000000000000000000000000000000000000000000000000000006617dcd70000000000000000000000000000000000000000000007c1a959d04b277300000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xa4a582d8 has 36,628.83 vault shares in pool 3
  for:
  - notes
- id: plain
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000007c1a715a10c7c0559b1'
  from: '0xa4a582d84a9d89f510de5bc21ad5ace7d5e181be'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000007c1a715a10c7c0559b1'
  from: '0xa4a582d84a9d89f510de5bc21ad5ace7d5e181be'
  override:
    '0xa4a582d84a9d89f510de5bc21ad5ace7d5e181be':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x959f593150b07f0f881f733dc0dafc63e7508967'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000959f593150b07f0f881f733dc0dafc63e7508967'
  is: '0x0000000000000000000000000000000000000000000006b7fcfaa09bf3f94a2900000000000000000000000000000000000000000000000000000000661a3fcf0000000000000000000000000000000000000000000006b9f6a7f9d4948e00000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x959f5931 has 31,728.18 vault shares in pool 1
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000006b7fcfaa09bf3f94a29'
  from: '0x959f593150b07f0f881f733dc0dafc63e7508967'
  reverts_with: contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000006b7fcfaa09bf3f94a29'
  from: '0x959f593150b07f0f881f733dc0dafc63e7508967'
  override:
    '0x959f593150b07f0f881f733dc0dafc63e7508967':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Decubate staking vault gives users their stake back only when the user itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 3 stakers already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x9847526aea83fee3a442f1fc77b4eb794c1f0f94#code) refuse any caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0x959f593150b07f0f881f733dc0dafc63e7508967) with 31,728.18 vault shares in pool 1 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x9847526a. withdraw, withdrawAll and harvest carry notContract, which reads the caller's code size, and pay only the caller. The staked tokens sit in Decubate's master contract, not here. The proxy's admin can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 22 accounts have a stake in 4 pools; 3 of them have code, all of it EIP-7702 delegations. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xa4a582d8, which has no code, can leave, and is refused once it has one byte of code. 0x959f5931 is refused as it is.
- Every account that ever sent the vault a transaction was listed, and its shares in the first 30 pools and its code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
