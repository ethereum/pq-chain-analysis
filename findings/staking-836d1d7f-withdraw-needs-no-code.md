---
id: staking-836d1d7f-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their ETF back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 13 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x836d1d7f46aa5f047a060675de0bd074eae911a7"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x836d1d7f46aa5f047a060675de0bd074eae911a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8feb7de4e499fa33ab6e7f062f673e01f8f696e8"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  lines:
  - 644
  - 646
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  lines:
  - 668
  - 670
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 655
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002f3a1fd54afc0a7dbe00'
  from: '0x89022fa9e95630662a6fe25705f908711adf210d'
  is: 0x
  says: an account without code can call withdraw for 223,023.43 ETF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002f3a1fd54afc0a7dbe00'
  from: '0x89022fa9e95630662a6fe25705f908711adf210d'
  override:
    '0x89022fa9e95630662a6fe25705f908711adf210d':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  is: 8999000000000000000000
  says: 0x56abbf32 has 8,999 ETF in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001e7d63665412c3c0000'
  from: '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001e7d63665412c3c0000'
  from: '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  override:
    '0x56abbf32376d57b1c6ea2ebeb939f4256e536817':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x2fcbd5a6eb694d573d280664393681cb52b9a98b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  is: 890631116786311772114838
  says: the contract holds 890,631.12 ETF
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 735
  has: function removeTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: owner()(address)
  args: []
  is: '0x8feb7de4e499fa33ab6e7f062f673e01f8f696e8'
  says: the owner is the Safe at 0x8feb7de4
  for:
  - notes
- id: owner-code
  code: '0x8feb7de4e499fa33ab6e7f062f673e01f8f696e8'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: owner-threshold
  call: '0x8feb7de4e499fa33ab6e7f062f673e01f8f696e8'
  fn: getThreshold()(uint256)
  args: []
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - notes
- id: owner-owners
  call: '0x8feb7de4e499fa33ab6e7f062f673e01f8f696e8'
  fn: getOwners()(address[])
  args: []
  is:
  - '0xd84509573bb190e5f7e543f866c0857501d7c880'
  - '0x3460adcb43bc13234ef647bcf82053f173a1220c'
  - '0xacfc7576f1895201f10bfbebe3af1d5f8f08233b'
  says: the owner Safe has three signers
  for:
  - notes
- id: total
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: totalSupply()(uint256)
  args: []
  is: 319426875565869886203000
  says: the pool records 319,427 ETF staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: fee
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: earlyUnstakeFee()(uint256)
  args: []
  is: 0
  says: emergencyWithdraw takes no fee
  for:
  - notes
- id: lock
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 651
  has: require(block.timestamp >= periodFinish, "Lock Time is not over");
  says: withdraw waits for the lock to end
  for:
  - notes
- id: locked
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: locked()(bool)
  args: []
  is: false
  says: the pool is not locked
  for:
  - notes
- id: period-finish
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: periodFinish()(uint256)
  args: []
  is: 1730239259
  says: the reward period has ended at the block
  for:
  - notes
- id: owner-take
  source: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  file: Staking.sol
  line: 739
  has: require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");
  says: the owner can take tokens out after the reward period
  for:
  - notes
- id: code-2
  code: '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673'
  is: 1000000000000000000
  says: 0x05dc467b has 1 ETF in it
  for:
  - notes
- id: code-3
  code: '0x0c66a047dcf775550b0ca77b1b2b65c63449cca0'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c66a047dcf775550b0ca77b1b2b65c63449cca0'
  is: 1000000000004000000
  says: 0x0c66a047 has 1 ETF in it
  for:
  - notes
- id: code-4
  code: '0x134d0698e39839fceb54d3a66f1f177c85ebc683'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-4
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x134d0698e39839fceb54d3a66f1f177c85ebc683'
  is: 1000000000003500000
  says: 0x134d0698 has 1 ETF in it
  for:
  - notes
- id: code-5
  code: '0x2c62c2482ebfda9a120d0d5e802bac2a8b75d512'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-5
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c62c2482ebfda9a120d0d5e802bac2a8b75d512'
  is: 1000000000000000000
  says: 0x2c62c248 has 1 ETF in it
  for:
  - notes
- id: code-6
  code: '0x2dfda8db71bdbeb43bbacaed68e47351e7217a80'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-6
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2dfda8db71bdbeb43bbacaed68e47351e7217a80'
  is: 1000000000002500000
  says: 0x2dfda8db has 1 ETF in it
  for:
  - notes
- id: code-7
  code: '0x3f3a64c8bbac60a4d756aed973fbda1582df825c'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-7
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f3a64c8bbac60a4d756aed973fbda1582df825c'
  is: 1000000000000000000
  says: 0x3f3a64c8 has 1 ETF in it
  for:
  - notes
- id: code-8
  code: '0x5f881cd28943525fccb3543e92eaf30a06198961'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-8
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f881cd28943525fccb3543e92eaf30a06198961'
  is: 1820000382379078700000
  says: 0x5f881cd2 has 1,820 ETF in it
  for:
  - notes
- id: code-9
  code: '0x62cddc591a5361c8b5f4a4ab0c9b78c06fd7fc3d'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-9
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x62cddc591a5361c8b5f4a4ab0c9b78c06fd7fc3d'
  is: 1000000000000000000
  says: 0x62cddc59 has 1 ETF in it
  for:
  - notes
- id: code-10
  code: '0x8aff07a77c81c5130a1c90b98e13946f861a4b86'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-10
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8aff07a77c81c5130a1c90b98e13946f861a4b86'
  is: 1000000000000270000
  says: 0x8aff07a7 has 1 ETF in it
  for:
  - notes
- id: code-11
  code: '0x99f2da74b6021ce80df53df02ddd0700e5ae2f06'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-11
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99f2da74b6021ce80df53df02ddd0700e5ae2f06'
  is: 1000000000000000000
  says: 0x99f2da74 has 1 ETF in it
  for:
  - notes
- id: code-12
  code: '0xac40d87fdb0982474758c936bacd1badef41df49'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-12
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac40d87fdb0982474758c936bacd1badef41df49'
  is: 1000000000000000000
  says: 0xac40d87f has 1 ETF in it
  for:
  - notes
- id: code-13
  code: '0xbf7125bb605b3d4efe305b53d132a248c6c4b300'
  is: delegation
  says: one of the 13 stakers with code has a delegation
  for:
  - notes
- id: stake-13
  call: '0x836d1d7f46aa5f047a060675de0bd074eae911a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf7125bb605b3d4efe305b53d132a248c6c4b300'
  is: 2204000000000000000000
  says: 0xbf7125bb has 2,204 ETF in it
  for:
  - notes
- id: head-code
  code: '0x56abbf32376d57b1c6ea2ebeb939f4256e536817'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the owner Safe, the lock, the owner's rescue and all 13 coded stakers' stakes and codes re-run at the block."
  claims: "5ae3a644a0394cfa3d30f520839917f8639a7e70772ccc711df77b478934f673"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the owner Safe, the lock, the owner's rescue and all 13 coded stakers' stakes and codes re-run at the block."
  claims: "1f80b1b4cd7d0e8d6f8ecd3d1080fa39f543d7f01b01df06882f7de00e99d724"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "4979c9e548f7f36f1acf2ab2cd459e91834ed2c7662543ac22cfeaa94a465462"
related: []
---

## What happens

This ETF staking pool keeps the ETF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its ETF back. 13 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x836d1d7f46aa5f047a060675de0bd074eae911a7#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x56abbf32376d57b1c6ea2ebeb939f4256e536817) with 8,999 ETF in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size; withdraw pays the caller and emergencyWithdraw pays the caller in full; the pool is not locked at the block. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 137 accounts have a stake, 319,426.88 ETF in all; 13 of them have code, EIP-7702 delegations, with 13,033 ETF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 13 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x89022fa9, which has no code, can call withdraw, and is refused once it has one byte of code. 0x56abbf32 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, total, fee, lock, owner rescue and every coded staker added.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 137 accounts; at 26,699,774, 13 have EIP-7702 delegations: 0x56abbf32376d57b1c6ea2ebeb939f4256e536817, 0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673, 0x0c66a047dcf775550b0ca77b1b2b65c63449cca0, 0x134d0698e39839fceb54d3a66f1f177c85ebc683, 0x2c62c2482ebfda9a120d0d5e802bac2a8b75d512, 0x2dfda8db71bdbeb43bbacaed68e47351e7217a80, 0x3f3a64c8bbac60a4d756aed973fbda1582df825c, 0x5f881cd28943525fccb3543e92eaf30a06198961, 0x62cddc591a5361c8b5f4a4ab0c9b78c06fd7fc3d, 0x8aff07a77c81c5130a1c90b98e13946f861a4b86, 0x99f2da74b6021ce80df53df02ddd0700e5ae2f06, 0xac40d87fdb0982474758c936bacd1badef41df49, 0xbf7125bb605b3d4efe305b53d132a248c6c4b300.
