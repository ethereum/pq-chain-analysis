---
id: rewarddistributor-b63b840c-rotate-signer-before-migrating
format: 2
title: RewardDistributor must rotate its signer before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the default admin can replace the
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  name: RewardDistributor
  code: verified
  code_url: https://etherscan.io/address/0xb63b840c7e1c685ae0758ae56177afbc483ea018#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the default admin replace the signer role with revokeRole and grantRole before the signer account takes
  real code.
evidence_level: source
checks:
- id: claim-entry
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  lines:
  - 84
  - 96
  has: function claim(
  says: claim is the external entry that pays rewards and is open when not paused
  for:
  - evidence-1
  - what
- id: claim-guard
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  line: 93
  has: whenNotPaused
  says: claim is guarded by whenNotPaused
  for:
  - evidence-1
- id: recover
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  line: 129
  has: address signer = ECDSA.recover(keccak256(abi.encode(CHAIN_ID, address(this), user, rewards, deadline)), v,
    r, s);
  says: each claim's signer is recovered with ECDSA over the claim fields
  for:
  - evidence-1
  - what
- id: role-constant
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  line: 17
  has: bytes32 public constant ROLE_SIGNER = keccak256("ROLE_SIGNER");
  says: ROLE_SIGNER is keccak256 of the string ROLE_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  line: 130
  has: 'require(hasRole(ROLE_SIGNER, signer), "_claim: invalid signature");'
  says: the recovered signer must hold the signer role or the claim reverts
  for:
  - evidence-1
  - what
- id: claimfor
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  lines:
  - 98
  - 113
  has: _claim(user, deadline, rewards, staking, v, r, s);
  says: claimFor also calls _claim with the user and the same signature fields
  for:
  - notes
- id: withdraw-role
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  line: 79
  has: function withdraw(IERC20 token, address to, uint256 amount) external onlyRole(ROLE_WITHDRAW) {
  says: withdraw is limited to the withdraw role, not a user claim path
  for:
  - notes
- id: payout
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: contracts/token/RewardDistributor.sol
  lines:
  - 139
  - 144
  has: TOKEN.safeTransfer(user, amount);
  says: with the staking pool unset, a claim transfers the token to the user
  for:
  - notes
- id: ecdsa-ecrecover
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover and treats a zero result as an invalid signature
  for:
  - what
- id: ecdsa-recover
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 183
  - 192
  has: _throwError(error);
  says: ECDSA.recover passes the recovery error to _throwError, which reverts
  for:
  - what
- id: ecdsa-revert
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: the library reverts when the recovery returns no address
  for:
  - what
- id: claim-zero-revert
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: claim(uint256,uint256,bool,uint8,bytes32,bytes32)
  args:
  - 1795969479
  - 1
  - false
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ECDSA: invalid signature'
  says: a claim whose recovery yields no address reverts
  for:
  - what
- id: nonrole-call
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: claim(uint256,uint256,bool,uint8,bytes32,bytes32)
  args:
  - 1795969479
  - 1
  - false
  - 28
  - '0xe5269bd05a7fed0d524e31a72fbe5e93b0badd6b22d0dc91d883d5153f0076f4'
  - '0x0f4d2e0bdb0df0bc2df6f84d35904746486af8088107d4c2f871ad04e3fea39b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '_claim: invalid signature'
  says: a valid signature from an account without the signer role is refused
  for:
  - evidence-1
- id: signer-role
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x749410edf1177aefa27612b24d2d51e6441f89613f5ddf9be1d11dfc0d3e4fea'
  - '0x9226f7df5e316df051f0490ce3b753c51695d0bb'
  is: true
  says: 0x9226f7df5e316df051f0490ce3b753c51695d0bb holds the signer role at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9226f7df5e316df051f0490ce3b753c51695d0bb'
  is: empty
  says: the signer account holds no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x9226f7df5e316df051f0490ce3b753c51695d0bb'
  is: 13
  says: the signer account has sent 13 transactions
  for:
  - notes
- id: admin-role
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x98634f1cfba567ce9aa1be9d3f894e147c881c24'
  is: true
  says: 0x98634f1cfba567ce9aa1be9d3f894e147c881c24 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x98634f1cfba567ce9aa1be9d3f894e147c881c24'
  is: empty
  says: the default admin account has no code at the block
  for:
  - action
- id: admin-nonce
  nonce: '0x98634f1cfba567ce9aa1be9d3f894e147c881c24'
  is: 355
  says: the default admin account has sent 355 transactions
  for:
  - action
- id: role-admin
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x749410edf1177aefa27612b24d2d51e6441f89613f5ddf9be1d11dfc0d3e4fea'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-role
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole lets the role's admin grant the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-role
  source: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole lets the role's admin remove the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 signature check selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 signature check selector
  for:
  - notes
- id: paused
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: token
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: TOKEN()(address)
  is: '0xdeea042ef760ed95b6aab682598de6d0add31a9f'
  says: the reward token is the token at 0xdeea042ef760ed95b6aab682598de6d0add31a9f
  for:
  - evidence-3
- id: symbol
  call: '0xdeea042ef760ed95b6aab682598de6d0add31a9f'
  fn: symbol()(string)
  is: EUSD
  says: the reward token's symbol is EUSD
  for:
  - evidence-3
- id: balance
  call: '0xdeea042ef760ed95b6aab682598de6d0add31a9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  is: 9998239489079799456163370
  says: the EUSD balance the contract holds at the block
  for:
  - evidence-3
- id: total-distributed
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: totalRewardDistributed()(uint256)
  is: 1760510920200543836630
  says: the contract has distributed rewards before the block
  for:
  - notes
- id: staking-pool
  call: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  fn: stakingPool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the staking pool is unset at the block
  for:
  - notes
- id: grant-log
  logs: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x749410edf1177aefa27612b24d2d51e6441f89613f5ddf9be1d11dfc0d3e4fea'
  - '0x0000000000000000000000009226f7df5e316df051f0490ce3b753c51695d0bb'
  from: 15191087
  to: 15191087
  count: 1
  says: the deployment transaction granted the signer role to 0x9226...
  for:
  - notes
- id: admin-log
  logs: '0xb63b840c7e1c685ae0758ae56177afbc483ea018'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000098634f1cfba567ce9aa1be9d3f894e147c881c24'
  from: 15191087
  to: 15191087
  count: 1
  says: the deployment transaction granted the default admin role to 0x9863...
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b63b840c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): RewardDistributor pays rewards on claims signed
    by a holder of its signer role, checked with ECDSA.recover; no ERC-1271 path. At block 26,438,999 the signer
    holder 0x9226f7df... has no code (nonce 13) and holds ROLE_SIGNER (hasRole plus the deployment RoleGranted log;
    AccessControl cannot enumerate holders, so no claim it is the only holder). DEFAULT_ADMIN_ROLE is held by 0x98634f1c...
    (no code, nonce 355), getRoleAdmin(ROLE_SIGNER) is DEFAULT_ADMIN_ROLE, so grantRole and revokeRole can rotate
    the signer; the contract is unpaused and holds about 10 million EUSD (unpriced, value.usd 0). A signer account
    taking real code stops recovering until replaced; an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show claim recovers ECDSA signer with ROLE_SIGNER, signer code-less, admin live can grant/revoke, unpaused holding 10M EUSD."
  claims: "08685af7bc0159bb4c4e6b5b04a54ddbe4d71f5d336da16c7a0ed9921dcc5978"
related: []
---

## What happens

RewardDistributor pays rewards on claims signed by a holder of its signer role. The signer has no code, the contract is unpaused, and the default admin can replace it. If that account takes real code, its signatures stop and the admin can set a new signer key; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xb63b840c7e1c685ae0758ae56177afbc483ea018#code) recovers each claim's signer with ECDSA and requires the signer role.
- The [signer account](https://etherscan.io/address/0x9226f7df5e316df051f0490ce3b753c51695d0bb) holds the signer role at the block and has no code; the [default admin](https://etherscan.io/address/0x98634f1cfba567ce9aa1be9d3f894e147c881c24) can call grantRole and revokeRole.
- The [contract](https://etherscan.io/address/0xb63b840c7e1c685ae0758ae56177afbc483ea018#readContract) is unpaused at the block and holds about 10 million EUSD.

## Reviewer notes

### Mechanism

claim (RewardDistributor.sol line 84) and claimFor (line 98) both call _claim, which recovers the signer with ECDSA.recover(keccak256(abi.encode(CHAIN_ID, address(this), user, rewards, deadline)), v, r, s) (line 129) and requires hasRole(ROLE_SIGNER, signer) (line 130). OpenZeppelin's ECDSA calls ecrecover (ECDSA.sol line 171), treats a zero address as InvalidSignature (lines 172-174), and reverts with 'ECDSA: invalid signature' (line 27). Under EIP-8151 a recovery whose account holds real code returns nothing, so that revert happens; a 7702 delegation still recovers. The constructor grants ROLE_SIGNER to _signer (line 54); deployment logs in block 15,191,087 show the signer role granted to 0x9226... and the default admin role to 0x9863.... At block 26,438,999 hasRole(ROLE_SIGNER, 0x9226...) is true and that account has no code (nonce 13); getRoleAdmin(ROLE_SIGNER) is the zero role, held by 0x9863... (nonce 355, no code), and grantRole and revokeRole (AccessControl.sol lines 144, 159) are onlyRole(getRoleAdmin(role)), so the admin can replace the signer. The contract is unpaused, holds 9,998,239.489 EUSD, and its staking pool is unset, so a claim transfers EUSD to the user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code, and the only recovery in the source is ECDSA.recover at line 129.
- Ruled out: A fixed gas amount: the source calls ECDSA.recover directly with no gas constant; the precompile call is the library's ecrecover builtin (ECDSA.sol line 171).
- Ruled out: A signature checked again later: the voucher signature is checked in the same claim call that pays it; nothing stores a signature.
- Ruled out: An unset or contract signer: hasRole(ROLE_SIGNER, 0x9226...) is true at the block and that account has no code.
- Ruled out: A setter nobody can call: getRoleAdmin(ROLE_SIGNER) is the zero role, 0x9863... holds it at the block (EOA, nonce 355), and grantRole and revokeRole are onlyRole(getRoleAdmin(role)).
- Ruled out: A path closed for good: paused() is false, the signer role is set to an EOA, the contract holds 9,998,239.489 EUSD, and totalRewardDistributed is 1,760.5109 EUSD; open though the dossier's 90-day count is 0 calls.
- Ruled out: A direct user path: claim and claimFor both call _claim; withdraw is onlyRole(ROLE_WITHDRAW) for the role holder, not a user claim.
- Ruled out: Another address running this code: not a proxy, no other copies in the dossier, and the verified source is RewardDistributor itself.
- Ruled out: Other signer holders: plain AccessControl has no role-member enumeration and logs were not scanned widely; the card names the holder found and does not claim it is the only one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
