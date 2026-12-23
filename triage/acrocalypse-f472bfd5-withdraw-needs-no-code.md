---
id: acrocalypse-f472bfd5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake their Acrocalypse NFTs'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 44 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad"
  name: "Acrocalypse"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad#code
  proxy_of: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb945a518d3b2ef8a1ad7d5d3bbe646c48075f4a8"
value:
  usd: 385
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
  storage: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b40e270c98d2f3d966a03da5f56c034303645fa0'
  says: the proxy runs the code at 0xb40e270c
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 112
  has: require(!_isContract(_msgSender()), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-claimandunstake
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  lines:
  - 245
  - 245
  has: callerIsUser
  says: claimAndUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 316
  has: delete stakedTokens[tokenIds[i]];
  says: unstaking clears the token's stake record
  for:
  - what
  - notes
- id: plain-stake
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xc0788555000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x0000000000000000000000002f4aaebffef8f7130c31c64d3469ab83b70bac15000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000034e8b88cee2d40000000000000000000000000000000000000000000000000002017a67f73174000000000000000000000000000000000000000000000000000000000000664836a70000000000000000000000000000000000000000000000000000000066bedda70000000000000000000000000000000000000000000000000000000000000000'
  says: 0x2f4aaebf has 478 Acrocalypse NFTs staked
  for:
  - notes
- id: plain
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  from: '0x2f4aaebffef8f7130c31c64d3469ab83b70bac15'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  from: '0x2f4aaebffef8f7130c31c64d3469ab83b70bac15'
  override:
    '0x2f4aaebffef8f7130c31c64d3469ab83b70bac15':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x9e456247026ac3a6f38b4885e6a593089732861d'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xc07885550000000000000000000000000000000000000000000000000000000000000061'
  is: '0x0000000000000000000000009e456247026ac3a6f38b4885e6a593089732861d000000000000000000000000000000000000000000000000000000000000006100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000034e8b88cee2d40000000000000000000000000000000000000000000000000002017a67f73174000000000000000000000000000000000000000000000000000000000000653dc3830000000000000000000000000000000000000000000000000000000065b46a8300000000000000000000000000000000000000000000000000000000667795c7'
  says: 0x9e456247 has 199 Acrocalypse NFTs staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000061'
  from: '0x9e456247026ac3a6f38b4885e6a593089732861d'
  reverts_with: Contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000061'
  from: '0x9e456247026ac3a6f38b4885e6a593089732861d'
  override:
    '0x9e456247026ac3a6f38b4885e6a593089732861d':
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

This collection holds the Acrocalypse NFTs that users stake and releases them when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the owner ends its stake. 44 stakers already have code.

## Evidence

- [claimAndUnstake](https://etherscan.io/address/0xb40e270c98d2f3d966a03da5f56c034303645fa0#code) refuses any caller that has code. claim, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0x9e456247026ac3a6f38b4885e6a593089732861d) with 199 Acrocalypse NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xb40e270c. claimAndUnstake and claim carry callerIsUser, which reads the caller's code size; only the recorded staker can end its own stake with them. The owner can end anyone's stake with unstakeAdmin, and the proxy's admin can replace the code; nothing obliges either to.

At the block, 423 accounts have 3,221 Acrocalypse NFTs staked; 44 of them have code, all of it EIP-7702 delegations, with 450 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x2f4aaebf, which has no code, can leave, and is refused once it has one byte of code. 0x9e456247 is refused as it is.
- Every token was listed, and its recorded staker and that staker's code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
