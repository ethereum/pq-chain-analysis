---
id: cakevault-a950a019-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their EHX back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; one account with a deposit already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa950a019dce27ee2e867b60c12b0fc9eb5642232"
  name: "CakeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa950a019dce27ee2e867b60c12b0fc9eb5642232#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd933d9e1d526615483165784d89c568cb031b32a"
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
  source: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  file: autocompound.sol
  line: 976
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  file: autocompound.sol
  line: 1233
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  file: autocompound.sol
  line: 1151
  has: function withdraw(uint256 _shares) public notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  file: autocompound.sol
  line: 1015
  has: function withdrawAll() external notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  file: autocompound.sol
  line: 1185
  has: token.safeTransfer(msg.sender, currentAmount);
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x6953ba87386bd829f800c533d73264bfa5d43d6d'
  is: 0x
  says: an account without code can call withdraw for 0.001 EHX vault shares
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x6953ba87386bd829f800c533d73264bfa5d43d6d'
  override:
    '0x6953ba87386bd829f800c533d73264bfa5d43d6d':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  fn: userInfo(address)(uint256)
  args:
  - '0x98cbda9a45955af7722f7515613159d55309f65a'
  is: 61367899807906486538598
  says: 0x98cbda9a has 61,367.9 EHX vault shares in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x98cbda9a45955af7722f7515613159d55309f65a'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x98cbda9a45955af7722f7515613159d55309f65a'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x98cbda9a45955af7722f7515613159d55309f65a'
  override:
    '0x98cbda9a45955af7722f7515613159d55309f65a':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: owner-fn
  source: '0xa950a019dce27ee2e867b60c12b0fc9eb5642232'
  file: autocompound.sol
  line: 1117
  has: function inCaseTokensGetStuck(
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

This vault keeps users' EHX and gives it back only to the user itself, in a call that refuses an account with code. A user whose account moves to code can no longer get its EHX back. One account with a deposit already has code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xa950a019dce27ee2e867b60c12b0fc9eb5642232#code) refuse any caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x98cbda9a45955af7722f7515613159d55309f65a) with 61,367.9 EHX vault shares in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and withdrawAll carry a check that reads the caller's code size, and pay only the caller. The vault holds 61.6 EHX itself and stakes the rest in a farm. The admin can take any token out with inCaseTokensGetStuck, so it could repay a refused user by hand; nothing obliges it to.

At the block, 8 accounts have a deposit, 1,402,313.45 EHX vault shares in all; 1 of them has code, an EIP-7702 delegation, with 61,367.9 EHX vault shares. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x6953ba87, which has no code, can call withdraw, and is refused once it has one byte of code. 0x98cbda9a is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
