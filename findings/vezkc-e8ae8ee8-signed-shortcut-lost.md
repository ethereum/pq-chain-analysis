---
id: vezkc-e8ae8ee8-signed-shortcut-lost
format: 2
title: veZKC stakers whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation stops for a staker whose account takes real code; the direct delegation calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8ae8ee8ffa57f6a79b6cbe06bafc0b05f3ffbf4'
  name: veZKC
  code: verified
  code_url: https://etherscan.io/address/0xd40ffc5910aa6e520c9fca68424a17404040af06#code
  proxy_of: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stakers whose accounts take real code to call delegate and delegateRewards directly; signed delegation
  stops for them.
evidence_level: source
checks:
- id: impl
  storage: '0xe8ae8ee8ffa57f6a79b6cbe06bafc0b05f3ffbf4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d40ffc5910aa6e520c9fca68424a17404040af06'
  says: the proxy runs the veZKC code at 0xd40ffc59 as its implementation
  for:
  - evidence-3
  - what
- id: token
  call: '0xe8ae8ee8ffa57f6a79b6cbe06bafc0b05f3ffbf4'
  fn: zkcToken()(address)
  is: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  says: the proxy is initialized and the token it stakes is the one at 0x000006c2
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  fn: symbol()(string)
  is: ZKC
  says: the staked token's symbol is ZKC
  for:
  - evidence-3
  - what
- id: held
  call: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe8ae8ee8ffa57f6a79b6cbe06bafc0b05f3ffbf4'
  is: '19621757463714390203767710'
  says: the staking contract holds 19621757463714390203767710 base units of ZKC at the block
  for:
  - evidence-3
  - what
  - whose
- id: live
  call: '0xe8ae8ee8ffa57f6a79b6cbe06bafc0b05f3ffbf4'
  fn: getTotalStakingRewards()(uint256)
  is: '15969384455597379998487710'
  says: total reward power is above zero at the block, so a position that is active and not withdrawing exists
  for:
  - what
- id: admin-holds
  call: '0xe8ae8ee8ffa57f6a79b6cbe06bafc0b05f3ffbf4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb13573c6ceb505a7bdd4fa3ad7b473c5c5d36b19'
  is: false
  says: 0xb13573c6, the address tried as the admin, does not hold the admin role at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  has: 1626ba7e
  absent: true
  says: the code that runs holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector which newer OpenZeppelin code compiles to
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: vote-recover
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Votes.sol
  line: 64
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: delegateBySig recovers the signer of a vote delegation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: vote-act
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Votes.sol
  lines:
  - 51
  - 70
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the voting power of whoever signed, compared with no other address
  for:
  - evidence-1
  - what
- id: vote-direct
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Votes.sol
  lines:
  - 45
  - 48
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate moves the caller's own voting power without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reward-recover
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Rewards.sol
  line: 80
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: delegateRewardsBySig recovers the signer of a reward delegation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: reward-act
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Rewards.sol
  lines:
  - 67
  - 86
  has: _delegateRewards(signer, delegatee);
  says: delegateRewardsBySig moves the reward power of whoever signed, compared with no other address
  for:
  - evidence-1
  - what
- id: reward-direct
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Rewards.sol
  lines:
  - 61
  - 64
  has: address account = _msgSender(); _delegateRewards(account, delegatee);
  says: delegateRewards moves the caller's own reward power without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/veZKC.sol
  lines:
  - 67
  - 69
  has: return msg.sender;
  says: the caller the direct functions act for is msg.sender, with no forwarder
  for:
  - action
  - evidence-2
  - what
- id: ecrecover
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: ECDSA.recover calls ecrecover with no fixed gas amount and refuses an empty result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-version
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.1.0) (utils/cryptography/ECDSA.sol)
  says: the library is OpenZeppelin's ECDSA, last updated in v5.1.0, used without SignatureChecker
  for:
  - evidence-1
- id: guard-expiry-vote
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Votes.sol
  lines:
  - 55
  - 57
  has: if (block.timestamp > expiry) {
  says: guard on the signed vote delegation, a deadline the signer writes into the signed message
  for:
  - what
- id: guard-expiry-reward
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Rewards.sol
  lines:
  - 71
  - 73
  has: if (block.timestamp > expiry) {
  says: guard on the signed reward delegation, a deadline the signer writes into the signed message
  for:
  - what
- id: guard-nonce
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Storage.sol
  lines:
  - 48
  - 53
  has: uint256 currentNonce = _nonces[owner]++; if (nonce != currentNonce) {
  says: guard on both signed functions, the signed nonce must equal the signer's own counter, which they share
  for:
  - what
- id: guard-position-vote
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Votes.sol
  lines:
  - 75
  - 76
  has: if (tokenId == 0) revert IStaking.NoActivePosition();
  says: guard on the signed and the direct vote delegation alike, the delegator has an active position
  for:
  - what
- id: guard-withdraw-vote
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Votes.sol
  line: 80
  has: if (stake.withdrawalRequestedAt != 0) revert CannotDelegateVotesWhileWithdrawing();
  says: guard on the signed and the direct vote delegation alike, the delegator's position is not withdrawing
  for:
  - what
- id: guard-position-reward
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Rewards.sol
  lines:
  - 92
  - 93
  has: if (tokenId == 0) revert IStaking.NoActivePosition();
  says: guard on the signed and the direct reward delegation alike, the delegator has an active position
  for:
  - what
- id: guard-withdraw-reward
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Rewards.sol
  line: 97
  has: if (stake.withdrawalRequestedAt != 0) revert CannotDelegateRewardsWhileWithdrawing();
  says: guard on the signed and the direct reward delegation alike, the delegator's position is not withdrawing
  for:
  - what
- id: live-means
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/libraries/Checkpoints.sol
  lines:
  - 295
  - 308
  has: 'uint256 newEffectiveAmount = newStake.withdrawalRequestedAt > 0 ? 0 : newStake.amount;'
  says: the global reward amount adds up the stakes of positions that are not withdrawing
  for:
  - what
- id: stake-in
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Staking.sol
  lines:
  - 173
  - 177
  has: StakeManager.transferTokensIn(IERC20(address(_zkcToken)), user, amount);
  says: stake pulls the staker's ZKC into the contract
  for:
  - evidence-3
  - what
  - whose
- id: unstake-out
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Staking.sol
  lines:
  - 135
  - 149
  has: StakeManager.transferTokensOut(IERC20(address(_zkcToken)), user, stakeInfo.amount);
  says: completeUnstake pays the staked amount back to the caller, with no signature
  for:
  - evidence-3
  - whose
- id: unstake-direct
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Staking.sol
  lines:
  - 110
  - 114
  has: uint256 tokenId = _userActivePosition[msg.sender];
  says: initiateUnstake acts for the caller, with no signature
  for:
  - notes
- id: undelegate-first
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Staking.sol
  lines:
  - 117
  - 122
  has: revert MustUndelegateVotesFirst();
  says: initiateUnstake wants delegations to others undone first, which the direct calls do
  for:
  - notes
- id: permit-forward
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/components/Staking.sol
  line: 65
  has: try _zkcToken.permit(msg.sender, address(this), amount, permitDeadline, v, r, s) {} catch {}
  says: stakeWithPermit hands the permit to the ZKC token and ignores its failure; that recovery is the token's
  for:
  - notes
- id: upgrade-auth
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/veZKC.sol
  line: 86
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(ADMIN_ROLE) {}
  says: an upgrade is authorised for holders of the admin role, the only role-gated function of veZKC
  for:
  - notes
- id: admin-role
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/veZKC.sol
  line: 32
  has: bytes32 public constant ADMIN_ROLE = DEFAULT_ADMIN_ROLE;
  says: the admin role is AccessControl's default admin role, the zero role
  for:
  - notes
- id: upgrade-fn
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/UUPSUpgradeable.sol
  lines:
  - 92
  - 95
  has: _authorizeUpgrade(newImplementation);
  says: upgradeToAndCall replaces the implementation after that authorisation
  for:
  - notes
- id: init-admin
  source: '0xd40ffc5910aa6e520c9fca68424a17404040af06'
  file: src/veZKC.sol
  lines:
  - 48
  - 59
  has: _grantRole(ADMIN_ROLE, _admin);
  says: initialize grants the admin role to the address given at deployment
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
- who: r-e8ae8ee8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: veZKC staking proxy: delegateBySig and delegateRewardsBySig (OpenZeppelin ECDSA 5.1.0) move the
    signer''s own voting and reward power; delegate and delegateRewards do the same by a direct call, and staking
    and exit need no signature. No pause or cap, and reward power is above zero at the block, so the signed path
    is live. PQ-19 INFORMATIONAL: a staker loses signed delegation only by moving its own account to real code.
    Fix: tell stakers to use the direct calls. The header''s admin stays empty: the deployer no longer holds the
    upgrade role, and the refuter named the current holder only from an explorer''s logs. No correction by the reader.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig and delegateRewardsBySig recover with ECDSA and move the signer's power; delegate and delegateRewards stay; no ERC-1271; stated live: no pause, reward power above zero"
  claims: "27da9a7c051596ea25fb6ee07f18c619b6ccd5e23f4fe87e3c8426a032e0bbd1"
related: []
---

## What happens

veZKC holds stakers' ZKC and lets a staker delegate voting and reward power with an ECDSA signature. Both signed functions are live for stakers with an active position. A staker whose account takes real code loses them and keeps the direct delegation calls; an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig and delegateRewardsBySig](https://etherscan.io/address/0xd40ffc5910aa6e520c9fca68424a17404040af06#code) recover the signer with ECDSA and move that signer's power; the code has no ERC-1271 call.
- [delegate and delegateRewards](https://etherscan.io/address/0xd40ffc5910aa6e520c9fca68424a17404040af06#code) do the same for the caller without a signature.
- [The staking contract](https://etherscan.io/address/0xe8ae8ee8ffa57f6a79b6cbe06bafc0b05f3ffbf4) holds the staked ZKC and pays each stake back to its staker in completeUnstake.

## Reviewer notes

### Mechanism

The proxy runs veZKC. delegateBySig (Votes.sol 51-71) and delegateRewardsBySig (Rewards.sol 67-87) check the expiry, build an EIP-712 digest, recover the signer with OpenZeppelin ECDSA.recover (ECDSA.sol 148: ecrecover, zero address refused), consume the signer's nonce (Storage.sol 48-53, one counter for both) and run _delegate or _delegateRewards for the signer. The recovered address is compared with nothing: whoever signed is the delegator, and needs an active position that is not withdrawing (Votes.sol 75-80, Rewards.sol 92-97). No pause, flag, cap or window is on the path. delegate (Votes.sol 45-48) and delegateRewards (Rewards.sol 61-64) run the same internal functions for msg.sender (veZKC.sol 67-69). Under EIP-8151 an account with real code recovers as nothing, ECDSA.recover reverts, and the direct calls remain; an EIP-7702 delegation still recovers. Staking and exit need no signature; initiateUnstake wants delegations undone first (Staking.sol 117-122), which the direct calls do. Upgrades: upgradeToAndCall asks DEFAULT_ADMIN_ROLE (veZKC.sol 32, 86), first granted in initialize (line 59). 0xb13573c6, the admin argument in the proxy's creation data on Sourcify, does not hold it at the block; who does is shown only by RoleGranted logs, which were not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with real code: no source file has isValidSignature, SignatureChecker or a code-length test, and the bytecode holds none of 1626ba7e, 0b135d3f, 20c13b0b.
- Ruled out: a break with nobody migrating: ECDSA.recover uses Solidity's ecrecover (ECDSA.sol 148), which fixes no gas amount; the dossier lists no replay for this row.
- Ruled out: a signature another party relies on and the contract rechecks later: each signed delegation is checked in the call that uses it, and the delegator can redelegate by direct call.
- Ruled out: an exit that needs the staker's signature: initiateUnstake and completeUnstake act for msg.sender (Staking.sol 110-152).
- Ruled out: the staking functions that take a permit: they hand it to the ZKC token inside try/catch (Staking.sol 65, 85, 104); that recovery is the token's own (card zkcfreeze-000006c2-signed-shortcut-lost).
- Ruled out: a closed or paused path: the source has no pause, end time or cap on staking or delegation, and total reward power at the block is above zero.
- Ruled out: an owner function that moves the staked ZKC: the only role-gated function of veZKC is the upgrade authorisation (veZKC.sol 86).
- Ruled out: the implementation 0xd40ffc59 alone: its own row was settled as not in use; this card is the proxy's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
