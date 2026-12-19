---
id: wlfistaking-196fee96-rotate-signer-before-migrating
format: 2
title: WLFI staking reward claims stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the reward signer's account takes real code; the admin Safe can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x196fee96efeaad585483a6d950e70286b6851923'
  name: WLFIStaking
  project: world-liberty-financial
  code: verified
  code_url: https://etherscan.io/address/0xf757d680b6b9fa5be2068e7b794754de90b840ec#code
  proxy_of: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  copies: 1
  upgradeable: 'yes'
  admin: '0x638820b90a9352295d75efbf80001bfdd2d6c504'
value:
  usd: 12214810
  whose: users
  basis: held
activity:
  txs_90d: 1228
impact: liveness
action: Set a new reward signer with adminSetRewardSigner from the admin Safe before moving the current signer's
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/WLFIStakingAccountingLib.sol
  lines:
  - 919
  - 920
  has: (address recovered, ECDSA.RecoverError recoverError) = ECDSA.tryRecover(_digest, _signature); if (recoverError
    != ECDSA.RecoverError.NoError || recovered != _rewardSigner) {
  says: the claim authorization is recovered with ECDSA and must equal the reward signer
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/WLFIStakingAccountingLib.sol
  line: 179
  has: _validateClaimAuthorization(_issuedAt, _deadline, _digest, _signature, $.rewardSigner);
  says: the signer compared is the one kept in storage
  for:
  - evidence-1
  - what
- id: claimpaths
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/WLFIStaking.sol
  lines:
  - 534
  - 543
  has: return WLFIStakingAccountingLib.claimRewards(
  says: both claim functions go through the library's claimRewards with the caller's lock and digest
  for:
  - what
- id: lib
  bytecode: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  has: 73f76e7ade36c2e9a43d1192a17478a6900acce8ed
  says: the implementation calls the accounting library at 0xf76e7ade, whose code is the deployed claim check
  for:
  - evidence-1
  - what
- id: libsel
  selector: '0xf76e7ade36c2e9a43d1192a17478a6900acce8ed'
  fn: claimRewards(uint256,uint256,uint256,bytes32,bytes)
  says: the library's deployed code has claimRewards
  for:
  - notes
- id: setter
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/WLFIStaking.sol
  lines:
  - 138
  - 146
  has: function adminSetRewardSigner(address _rewardSigner) external onlyRole(DEFAULT_ADMIN_ROLE) { if (_rewardSigner
    == address(0) || _rewardSigner.code.length != 0) { revert InvalidRewardSigner(); } StakingStorage storage $
    = WLFIStakingStorageLib.get(); $.rewardSigner = _rewardSigner;
  says: the default admin can store a new reward signer, which must have no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hasrole
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  is: true
  says: the Safe 0x5be9a495 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setcall
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  data: '0x06eb8ed80000000000000000000000001234567890123456789012345678901234567890'
  from: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  is: ''
  says: adminSetRewardSigner with a fresh EOA succeeds when the admin Safe calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setdeny
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  data: '0x06eb8ed80000000000000000000000001234567890123456789012345678901234567890'
  from: '0x1234567890123456789012345678901234567890'
  reverts_with: is missing role
  says: a plain address cannot set the signer
  for:
  - evidence-2
- id: threshold
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 signatures
  for:
  - evidence-2
- id: owners
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getOwners()(address[])
  is:
  - '0x0cb30cc659e9cfa2a4bea140eb3577a51aa2f661'
  - '0xc0670953bc75aaa28f93464bb6907154a035b576'
  - '0x2adacc76089b26b03189d999991134052458e515'
  - '0x2652067bc90dd89bb67ae6f08a723d58b05e543b'
  - '0x407f66afb4f9876637accc3246099a2f9705c178'
  says: the admin Safe has five owners
  for:
  - evidence-2
- id: owner5nonce
  nonce: '0x407f66afb4f9876637accc3246099a2f9705c178'
  min: 1
  says: a Safe owner has sent transactions, so the Safe is live
  for:
  - notes
- id: proxyadmin
  call: '0x638820b90a9352295d75efbf80001bfdd2d6c504'
  fn: owner()(address)
  is: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  says: the proxy's ProxyAdmin is owned by the same Safe
  for:
  - notes
- id: signer
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  fn: rewardSigner()(address)
  is: '0x42809fe33982bcc1b5ef439d4a09f0b28b740c16'
  says: the stored reward signer
  for:
  - notes
- id: signercode
  code: '0x42809fe33982bcc1b5ef439d4a09f0b28b740c16'
  is: empty
  says: the reward signer has no code today
  for:
  - notes
- id: signernonce
  nonce: '0x42809fe33982bcc1b5ef439d4a09f0b28b740c16'
  is: 0
  says: the reward signer only signs off chain
  for:
  - notes
- id: epoch
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  fn: rewardSignerEpoch()(uint256)
  is: 1
  says: the signer has never been replaced
  for:
  - notes
- id: paused
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  fn: paused()(bool)
  is: false
  says: staking is not paused
  for:
  - notes
- id: backend
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/interfaces/IWLFIStaking.sol
  lines:
  - 409
  - 410
  has: The backend requires one vote for every completed 90 days actually staked.
  says: claim authorizations come from the operator's backend
  for:
  - notes
- id: signereoa
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/interfaces/IWLFIStaking.sol
  line: 25
  has: /// @notice EOA that signs reward claim authorizations.
  says: the reward signer is one EOA set by the admin
  for:
  - notes
- id: unlock
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/WLFIStaking.sol
  lines:
  - 335
  - 349
  has: function unlock() external nonReentrant {
  says: a matured staker can take back the principal without a signature
  for:
  - what
- id: forfeit
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/WLFIStaking.sol
  line: 551
  has: WLFIStakingAccountingLib.forfeitLockRewards(_lockId);
  says: unlocking forfeits the lock's unclaimed rewards
  for:
  - what
- id: forfeitdoc
  source: '0xf757d680b6b9fa5be2068e7b794754de90b840ec'
  file: contracts/wlfi-staking/WLFIStakingAccountingLib.sol
  line: 107
  has: /// @notice Moves a closing lock's unclaimed rewards to the remaining stakers.
  says: forfeited rewards go to the other stakers
  for:
  - what
- id: positions
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  fn: totalSupply()(uint256)
  is: 866
  says: 866 staking positions exist
  for:
  - evidence-3
  - whose
- id: staked
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  fn: totalActiveWlfi()(uint256)
  is: '234254034929412523703559630'
  says: 234,254,034.93 WLFI is staked by users
  for:
  - evidence-3
  - whose
- id: rewardstate
  call: '0x196fee96efeaad585483a6d950e70286b6851923'
  fn: rewardState(address)(uint32,uint64,uint256,uint64,uint64,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  is:
  - 3
  - 5
  - 3
  - 4108188
  - 4617109
  - '136468157187827413165539517117954266642856735725952089'
  - '1425000000000000000000000'
  - 0
  - '439851298544159568019798'
  - '439851298544159568019798899206191396051784272301486285292060'
  - '985148701455840431980202'
  - '985148701455840431980201100793808603948215727698513714707940'
  - 0
  - '1425000000000000000000000'
  - 0
  says: 'USD1 rewards (a static struct, read as its fields): 1,425,000 funded, 439,851 released, 0 claimed'
  for:
  - evidence-3
- id: usd1bal
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x196fee96efeaad585483a6d950e70286b6851923'
  is: '1425000000000000000000000'
  says: it holds 1,425,000 USD1 funded as rewards
  for:
  - notes
- id: wlfibal
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x196fee96efeaad585483a6d950e70286b6851923'
  is: '234254034929412523703559630'
  says: the WLFI it holds is exactly the users' staked principal
  for:
  - evidence-3
  - whose
- id: wlfiname
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: name()(string)
  is: World Liberty Financial
  says: the staked token is World Liberty Financial's WLFI
  for:
  - notes
- id: wlfiowner
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: owner()(address)
  is: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  says: the WLFI token's owner is the same Safe that administers this staking contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-196fee96, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WLFIStaking (proxy of verified 0xf757...; 866 positions, 234.25M WLFI; 439,851 USD1 rewards released,
    none claimed): every reward claim needs an ECDSA authorization from the stored reward signer 0x4280...0c16 (an
    EOA of WLFI''s backend, nonce 0). Moved from signer-upgrade-only to rotate-signer-before-migrating, PQ-17, INFORMATIONAL:
    the old note''s ''no setter'' is wrong; adminSetRewardSigner (DEFAULT_ADMIN_ROLE, held by the 3-of-5 Safe 0x5be9...)
    replaces it without an upgrade, and a call from the Safe succeeds at the block (the setter refuses addresses
    with code, so the new signer must be a plain EOA). Impact liveness: claims stop until rotation, unlock() returns
    principal without a signature, rewards stay owed. The signature gates the staker''s act (authorization binds
    the caller), so PQ-17 not PQ-19. Refuter agreed with no objection; reader read the sheet.'
related: []
---

## What happens

Stakers claim their rewards only with an authorization from the stored reward signer, checked with ECDSA. If that signer's account takes real code, every claim fails until the admin Safe sets a new signer; an EIP-7702 delegation keeps working. Unlocking without a claim forfeits rewards.

## Evidence

- The [verified source](https://etherscan.io/address/0xf757d680b6b9fa5be2068e7b794754de90b840ec#code) recovers each claim authorization with ECDSA and requires the stored reward signer.
- adminSetRewardSigner replaces the signer; the [admin Safe](https://etherscan.io/address/0x5be9a4959308a0d0c7bc0870e319314d8d957dbb), 3 of 5 owners, holds the role that calls it.
- Its 866 [positions](https://etherscan.io/address/0x196fee96efeaad585483a6d950e70286b6851923) hold 234.25M WLFI; 439,851 USD1 of rewards are released and none is claimed yet.

## Reviewer notes

### Mechanism

claimRewardsAndRestake and claimRewardsAndUnlockWlfi (WLFIStaking.sol 352-380) build an EIP-712 digest over the caller, its lock ID, the signer epoch, issue time and deadline, then delegate to WLFIStakingAccountingLib.claimRewards (library 0xf76e7ade36c2e9a43d1192a17478a6900acce8ed, a constant in the implementation's code). claimRewards passes $.rewardSigner to _validateClaimAuthorization (lines 903-923), which calls ECDSA.tryRecover and reverts InvalidClaimAuthorization unless the recovered address equals the stored signer. There is no ERC-1271 branch and no code check at claim time, so a signer that later takes an EIP-7702 delegation keeps working, while one with real code recovers nothing under EIP-8151. adminSetRewardSigner (WLFIStaking.sol 138-146, DEFAULT_ADMIN_ROLE) stores a new signer and bumps the epoch; it refuses any address with code, so the replacement must be a plain EOA. At the block: signer 0x42809fe33982bcc1b5ef439d4a09f0b28b740c16, no code, nonce 0, epoch 1 (never rotated); the Safe 0x5be9a495 (3 of 5 EOA owners) holds DEFAULT_ADMIN_ROLE, owns the ProxyAdmin 0x638820b9 and owns the WLFI token; not paused. unlock() (lines 335-349) returns the principal without any signature after maturity, but _unlockWlfi calls forfeitLockRewards, which hands the lock's unclaimed rewards to the remaining stakers. The interface says the signer is an EOA that the backend uses to authorize claims, so the key is the operator's, not the stakers'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old note's 'no setter, upgrade only': adminSetRewardSigner replaces the signer (WLFIStaking.sol 138-146) and succeeds from the admin Safe at the block, so the root issue is rotate-signer-before-migrating. The same Safe could also upgrade.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validateClaimAuthorization uses ECDSA.tryRecover only (lines 919-920).
- Ruled out: the key being unset or already code: rewardSigner() is 0x42809fe3, an account with no code and nonce 0.
- Ruled out: a dead admin: the admin Safe has threshold 3 and five EOA owners; a plain address calling the setter reverts (missing role).
- Ruled out: a signature others already relied on (rated issue): each authorization covers one claim by the caller in the same call and lasts at most one day; nothing is acted on before the on-chain check.
- Ruled out: a direct path to the same act: no function pays rewards without the signer's authorization; unlock() returns only the principal and forfeits the rewards.
- Ruled out: breaks by itself: the recovery forwards all gas through the library call, with no fixed gas amount; no replays are listed for this code, and no claim has happened yet (totalClaimed 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
