---
id: liquiditypool-308861a4-validator-approval-key
format: 2
title: "One forged approval key sends ether.fi stakers' ETH to an attacker's validator"
status: confirmed
severity: LOW
justification: "New stake is taken after a false approval; ether.fi can give the role to a post-quantum contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x308861a430be4cce5502d0a12724771fc6daf216"
  name: "LiquidityPool"
  project: etherfi
  label:
  code: verified
  code_url: https://etherscan.io/address/0x308861a430be4cce5502d0a12724771fc6daf216#code
  proxy_of: "0x17a16747d03006c9754548ac0d0aff48783a4a45"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 16365
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the approval role only to a contract that checks a post-quantum signature, or prove the withdrawal address on chain."
evidence_level: executed
checks:
- id: approve
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 412
  has: 'roleRegistry.onlyOracleOperations(msg.sender)'
  says: "the oracle operations role, or the admin contract, approves and funds a validator"
  for: [what, evidence-1]
- id: create
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 390
  has: 'onlyOracleOperations {'
  says: "the same role has the first ETH deposited"
  for: [what, notes]
- id: trust
  source: '0x6515b41bdcf83be5543b88591bc0bc34d844c9c2'
  file: src/staking/StakingManager.sol
  line: 205
  has: 'front-run by a malicious operator'
  says: "the code leaves it to that role to spot a key somebody registered first"
  for: [what, evidence-1, notes]
- id: role
  call: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe04627ac7a10b0a9db5fa2746383dd87425afe4c7fe0a07b97e3996bc31be8cf'
  - '0x62a44d2493afc2b25b51b01706ed7ea10cf80e34'
  is: true
  says: "this account holds the role"
  for: [what, evidence-1, notes]
- id: role-key
  code: '0x62a44d2493afc2b25b51b01706ed7ea10cf80e34'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, evidence-1, notes]
- id: role-sent
  nonce: '0x62a44d2493afc2b25b51b01706ed7ea10cf80e34'
  min: 100
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: role-owner
  call: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  fn: owner()(address)
  is: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  says: "the owner of the roles, a timelock, changes who holds one"
  for: [action, justification, notes]
- id: role-wait
  call: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  fn: getMinDelay()(uint256)
  is: 864000
  says: "a change waits ten days"
  for: [notes]
- id: team
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 9
  has: '@etherfi/core/interfaces/IeETH.sol'
  says: "the source is ether.fi's"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-etherfi-output.txt'
  says: "on a fork, the approver sends 1 and then 31 ETH to a key an attacker registered first; strangers can't"
  for: [what, evidence-2, justification, notes]
- id: pool-paused
  call: '0x308861a430be4cce5502d0a12724771fc6daf216'
  fn: paused()(bool)
  is: false
  says: "the pool is not paused at the block"
  for: [what, notes]
- id: total-in-lp
  call: '0x308861a430be4cce5502d0a12724771fc6daf216'
  fn: totalValueInLp()(uint256)
  is: 10629920020047285543
  says: "10.63 ETH is the pool's total value in ETH"
  for: [whose, notes]
- id: lp-src
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 586
  has: 'totalValueInLp += uint128(_amountInLp);'
  says: "ETH users deposit is added to the ETH held in the pool"
  for: [whose, notes]
- id: mint-src
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 592
  has: 'eETH.mintShares(_recipient, share);'
  says: "the depositor receives eETH shares"
  for: [whose, notes]
- id: role-safe
  call: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe04627ac7a10b0a9db5fa2746383dd87425afe4c7fe0a07b97e3996bc31be8cf'
  - '0x2aca71020de61bb532008049e1bd41e451ae8adc'
  is: true
  says: "a Safe holds the oracle operations role too"
  for: [what, notes]
- id: role-safe-thr
  call: '0x2aca71020de61bb532008049e1bd41e451ae8adc'
  fn: getThreshold()(uint256)
  is: 4
  says: "that Safe acts on four signatures"
  for: [notes]
- id: role-safe-owners
  call: '0x2aca71020de61bb532008049e1bd41e451ae8adc'
  fn: getOwners()(address[])
  is:
  - '0xde3bf1fa3b3829342bc4356592bb7cf3baad8264'
  - '0xe63794cf405678382764a4dec1e56c43b45605c9'
  - '0x566e58ac0f2c4bcaf6de63760c56cc3f825c48f5'
  - '0x84997ff27ef5d5e0a40a52aa06ddb7fcb35266ff'
  - '0x5dfb8bc4830ccf60d469d546aec36531c97b96b5'
  - '0xfa238cb37e58556b23ea45643ffe4da382162a53'
  - '0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42'
  says: "the seven owners of the role Safe; four of them make it act"
  for: [notes]
- id: timelock-proposer
  call: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xcdd57d11476c22d265722f68390b036f3da48c21'
  is: true
  says: "a Safe that acts on six signatures proposes role changes"
  for: [action, justification, notes]
- id: timelock-executor
  call: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xcdd57d11476c22d265722f68390b036f3da48c21'
  is: true
  says: "the same Safe executes them"
  for: [action, justification, notes]
- id: timelock-canceller
  call: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783'
  - '0xcdd57d11476c22d265722f68390b036f3da48c21'
  is: true
  says: "the same Safe cancels them"
  for: [notes]
- id: timelock-safe-thr
  call: '0xcdd57d11476c22d265722f68390b036f3da48c21'
  fn: getThreshold()(uint256)
  is: 6
  says: "the timelock Safe acts on six signatures"
  for: [action, justification, notes]
- id: timelock-safe-owners
  call: '0xcdd57d11476c22d265722f68390b036f3da48c21'
  fn: getOwners()(address[])
  is:
  - '0xcb3bd5d7c40844fb599c14413f281a0241c45dfb'
  - '0xde3bf1fa3b3829342bc4356592bb7cf3baad8264'
  - '0xa195d4a57c4802651f67fb56349e10a7addadd82'
  - '0x9506429a421757711806c5caf25ba1830e349b09'
  - '0x4507cfb4b077d5dbddd520c701e30173d5b59fad'
  - '0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42'
  - '0x0fce5cd3fb6f3b3fb7f0f707070a0a7e2442f444'
  - '0x648aa14e4424e0825a5ce739c8c68610e143fb79'
  - '0x2f2806e8b288428f23707a69faa60f52bc565c17'
  - '0x173286fafabea063eeb3726ee5efd4ff414057b9'
  says: "the ten owners of the timelock Safe; six of them make it act"
  for: [action, justification, notes]
- id: canceller-2
  call: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783'
  - '0x055a8b2b65d0ab4e0c17a0168d032464b7e97bdf'
  is: true
  says: "a second Safe can cancel a scheduled change"
  for: [notes]
- id: canceller-2-thr
  call: '0x055a8b2b65d0ab4e0c17a0168d032464b7e97bdf'
  fn: getThreshold()(uint256)
  is: 4
  says: "that Safe acts on four signatures"
  for: [notes]
- id: canceller-2-owners
  call: '0x055a8b2b65d0ab4e0c17a0168d032464b7e97bdf'
  fn: getOwners()(address[])
  is:
  - '0xd31801147f32a908e036db05845288c42eba7b16'
  - '0xba1a5e7f38c9550e930dd383c16c88c8fd4a6f8c'
  - '0xa195d4a57c4802651f67fb56349e10a7addadd82'
  - '0xf5c923735dbd50c73c81e93763b140f366436056'
  - '0x58fd66349bd894c7c39351db563d06e379c416a3'
  - '0x0d27c09c8f1f0cf36b0bd7e69fba67d58944f1fa'
  says: "the six owners of the second cancelling Safe; four of them make it act"
  for: [notes]
- id: role-src
  source: '0x3b44a093b9736af765f98f3245998f63bc757970'
  file: src/governance/RoleRegistry.sol
  line: 83
  has: 'function grantRole(bytes32 role, address account) public {'
  says: "the role registry grants a role"
  for: [action, justification, notes]
- id: role-owner-src
  source: '0x3b44a093b9736af765f98f3245998f63bc757970'
  file: lib/solady/src/auth/EnumerableRoles.sol
  line: 209
  has: 'if (!_enumerableRolesSenderIsContractOwner()) _revertEnumerableRolesUnauthorized();'
  says: "only the role registry's owner grants or revokes a role"
  for: [action, justification, notes]
- id: spawner-registered
  call: '0x308861a430be4cce5502d0a12724771fc6daf216'
  fn: validatorSpawner(address)(bool)
  args:
  - '0xa8304775e435146650a7ae65aa39b2a38f0152ae'
  is: true
  says: "the run's spawner is registered"
  for: [what, notes]
- id: spawner-safe-thr
  call: '0xa8304775e435146650a7ae65aa39b2a38f0152ae'
  fn: getThreshold()(uint256)
  is: 2
  says: "the spawner Safe acts on two signatures"
  for: [notes]
- id: spawner-safe-owners
  call: '0xa8304775e435146650a7ae65aa39b2a38f0152ae'
  fn: getOwners()(address[])
  is:
  - '0x3c56ae1600a9d0e24dca07355cc5fd2b6bf3618e'
  - '0xe13456c1de1e04a5f7de5db6757eb9239ab9be56'
  - '0xec561a77f560dd313a08151e805b83c1351e8214'
  - '0x16ed64fe72cf4d4e3b673b01ee3fc101d64d1099'
  says: "the four owners of the spawner Safe; two of them make it act"
  for: [notes]
- id: init-deposit
  call: '0x6515b41bdcf83be5543b88591bc0bc34d844c9c2'
  fn: INITIAL_DEPOSIT_AMOUNT()(uint256)
  is: 1000000000000000000
  says: "the first deposit is 1 ETH"
  for: [notes]
- id: min-size
  call: '0x6515b41bdcf83be5543b88591bc0bc34d844c9c2'
  fn: MIN_VALIDATOR_SIZE_WEI()(uint256)
  is: 32000000000000000000
  says: "a validator is at least 32 ETH"
  for: [notes]
- id: max-size
  call: '0x6515b41bdcf83be5543b88591bc0bc34d844c9c2'
  fn: MAX_VALIDATOR_SIZE_WEI()(uint256)
  is: 2048000000000000000000
  says: "a validator is at most 2,048 ETH"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,740,000: a plain role holder and a four-of-seven Safe, 10.63 ETH in totalValueInLp, and the role owner's ten-day timelock."
  claims: "2eb5372676d2f3b3ed24421d5dc19a2f0230af3a922a1204cb2b0438dc14e515"
related: []
---

## What happens

This pool first puts 1 ETH of its stakers on a new validator key. It adds the rest once an account with the approval role says nobody else registered the key first. An attacker who recovers a listed key registers it first with his own address, and with the account's key forged too the pool funds it.

## Evidence

- [The code](https://etherscan.io/address/0x6515b41bdcf83be5543b88591bc0bc34d844c9c2#code) says it expects the approver to leave out a key that somebody else registered first. One approver is a plain account.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-etherfi-output.txt), the approver's calls put 32 ETH of a user's deposit on a key the attacker had registered first.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

batchRegister lists a key, which only a registered spawner can do; the run's spawner is a Safe that acts on two signatures. batchCreateBeaconValidators (line 386) deposits 1 ETH on it and confirmAndFundBeaconValidators (line 408) the rest, up to 2,047 ETH more a key. Both take the oracle operations role. Nothing on chain compares the withdrawal address the key has on the beacon chain. The attacker needs the BLS secret of a listed key as well, which a quantum computer gets from the public key.

Rating: LOW, one known operator changes a setting: the owner of the roles, a timelock, can take the role from the plain account and give it to a contract, after ten days. A Safe that acts on six of ten signatures proposes, executes and cancels its calls; a second Safe that acts on four signatures can cancel too.

### Checks

- In the run, a spawner lists a test key, which stands for a listed key whose secret the attacker has. A user's 100 ETH stand for new stake. The beacon chain's part ran with the consensus spec's code.
- The pool is not paused and held 10.63 ETH at the block, all in totalValueInLp; deposits mint eETH shares to the depositor.
- A Safe that needs four of seven signatures holds the role too. The role registry's owner is a timelock with a ten-day wait; a Safe that needs six of ten signatures proposes and executes its calls, and a Safe that needs four of six signatures can cancel them.
- eth_getCode at block 26,740,000: 845 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x17a16747d03006c9754548ac0d0aff48783a4a45
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: no answer
- the verified source of 0x17a16747d03006c9754548ac0d0aff48783a4a45 can upgrade: _authorizeUpgrade in LiquidityPool does not always revert
- Sourcify for 0x308861a430be4cce5502d0a12724771fc6daf216: verified, name UUPSProxy
- Sourcify for 0x17a16747d03006c9754548ac0d0aff48783a4a45: verified, name LiquidityPool
- value at block 26,740,000: 10.63 ETH + 3 priced tokens = $16,365

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
- 2027-01-01: #7098: confirmed by a second reader (not the finder): every fact and check re-read at the block; LOW stands.
