---
id: stakingpoolv2-f26546ee-signed-shortcut-lost
format: 2
title: Stakers lose signed vote delegation if their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nobody can stake until the owner opens a round; a holder that moves to real code would lose only
  signed delegation.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  name: StakingPoolV2
  code: verified
  code_url: https://etherscan.io/address/0xf26546ee9562ed60f680c747f28a6ae67a805c90#code
  copies: 4
  family: 722e9f3269f9389197363dc1817f2faf
  admin: '0xed5d35dc902c543b33496f6feae27b7866525b4f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If staking opens, tell stakers whose accounts take real code to delegate by calling delegate; delegateBySig
  refuses their signatures.
evidence_level: source
checks:
- id: pool-is-token
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/StakingPoolV2.sol
  line: 16
  has: contract StakingPoolV2 is IStakingPoolV2, StakedElyfiToken, Ownable {
  says: the pool is itself the staked token
  for:
  - what
- id: token-votes
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/token/StakedElyfiToken.sol
  line: 10
  has: contract StakedElyfiToken is ERC20, ERC20Permit, ERC20Votes {
  says: the staked token carries permit and votes
  for:
  - what
- id: stake-mints
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/token/StakedElyfiToken.sol
  lines:
  - 111
  - 112
  has: _mint(account, amount);
  says: a deposit mints staked tokens to the staker
  for:
  - what
- id: sig-guards
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 151
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: the only checks before recovery are the signature's own expiry, then the signer's nonce
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 152
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 158
  - 159
  has: return _delegate(signer, delegatee);
  says: after the nonce check, the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct-delegate
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 136
  - 138
  has: return _delegate(_msgSender(), delegatee);
  says: delegate does the same act for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - what
- id: zero-reverts
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, and recover throws it
  for:
  - action
  - justification
  - what
- id: no-override
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/StakingPoolV2.sol
  line: 165
  has: if(emergencyStop == true) revert Emergency();
  says: the emergency flag guards claiming rewards, not delegation
  for:
  - what
- id: permit-recover
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 55
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the owner with ECDSA
  for:
  - evidence-2
- id: approve-reverts
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/token/StakedElyfiToken.sol
  lines:
  - 65
  - 69
  has: function approve(address spender, uint256 amount) public virtual override(ERC20) returns (bool) {
  says: approve is overridden and ends in revert()
  for:
  - evidence-2
- id: transferfrom-reverts
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/token/StakedElyfiToken.sol
  lines:
  - 53
  - 62
  has: revert();
  says: transferFrom is overridden to revert, so no allowance can be spent
  for:
  - evidence-2
- id: allowance-reverts
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/token/StakedElyfiToken.sol
  lines:
  - 72
  - 82
  has: function allowance(address owner, address spender)
  says: allowance is overridden and ends in revert()
  for:
  - evidence-2
- id: code
  code: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  is: contract
  bytes: 12093
  says: the pool's code is deployed at this address
  for:
  - what
- id: sel-delegatebysig
  selector: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: delegateBySig is in the runtime code
  for:
  - what
- id: sel-delegate
  selector: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  fn: delegate(address)
  says: delegate is in the runtime code
  for:
  - what
- id: no-1271
  bytecode: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  has: 0b135d3f
  absent: true
  says: nor in its shifted form
  for:
  - what
- id: owner
  call: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  fn: owner()(address)
  is: '0xed5d35dc902c543b33496f6feae27b7866525b4f'
  says: the pool's owner, who alone can open a round with initNewPool
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  fn: totalSupply()(uint256)
  is: 0
  says: no staked tokens exist at the block
  for:
  - what
- id: pool-flags
  storage: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  slot: '0x18'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'isOpened (byte 0) and isFinished (byte 1) are both false: staking was never opened'
  for:
  - justification
  - what
- id: init-opens
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/StakingPoolV2.sol
  lines:
  - 189
  - 201
  has: _poolData.isOpened = true;
  says: initNewPool, owner-only, opens staking
  for:
  - action
  - justification
  - what
- id: close-finishes
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/StakingPoolV2.sol
  line: 220
  has: _poolData.isFinished = true;
  says: closing a pool sets isFinished, so both flags false means no round was ever opened
  for:
  - what
- id: stake-closed
  source: '0xf26546ee9562ed60f680c747f28a6ae67a805c90'
  file: contracts/StakingPoolV2.sol
  line: 108
  has: if (_poolData.isOpened == false) revert Closed();
  says: stake reverts while staking is not open
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f26546ee, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Stakers lose signed vote delegation if
    their accounts move to real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers via ECDSA.recover with only an expiry guard (ERC20Votes.sol 143-160), delegate (136-138) stays open; slot 0x18 = 0 and totalSupply 0 back the dormant pool state"
  claims: "612167f1651209bb5de829a260c34f1fd602bc94dabff888b8b350fdb464e56b"
related: []
---

## What happens

This staking pool mints staked tokens that carry votes; its owner never opened staking, and none exist at the block. Holders delegate votes by an ECDSA signature, with no pause, or by calling delegate. One whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf26546ee9562ed60f680c747f28a6ae67a805c90#code) recovers the signer with ECDSA and moves its votes, with no pause; delegate does the same for the caller.
- [permit](https://etherscan.io/address/0xf26546ee9562ed60f680c747f28a6ae67a805c90#code) also recovers with ECDSA, but approve, transferFrom and allowance always revert here, so losing it loses nothing.

## Reviewer notes

### Mechanism

StakingPoolV2 inherits StakedElyfiToken (ERC20, ERC20Permit, ERC20Votes from OpenZeppelin). stake mints staked tokens to the caller (_depositFor) and withdraw burns them; transfer, transferFrom, approve and allowance are overridden to revert, so balances move only by stake and withdraw. delegateBySig (ERC20Votes.sol 143-160) checks only the caller-given expiry, recovers the signer with ECDSA.recover (no ERC-1271 path), consumes the signer's nonce and calls _delegate(signer, delegatee), which records the delegate and moves the signer's voting power. delegate (136-138) does the same for msg.sender. Under EIP-8151 ecrecover returns nothing for a signer with real code; tryRecover then reports InvalidSignature and recover reverts (ECDSA.sol 170-172, 188-189). No contract flag sits on this path: emergencyStop guards only _claim (StakingPoolV2.sol 165), and isOpened, isFinished and startTimestamp guard stake, withdraw, claim and initNewPool, not delegation. The owner has no function that sets or blocks delegation. At the block isOpened and isFinished are both false and totalSupply is 0: initNewPool (onlyOwner, the only setter of isOpened) was never called, so stake reverts with Closed and nobody holds votes; the owner can open a round, and delegateBySig runs today but moves no votes. permit also recovers with ECDSA, but the allowance it writes is never usable here.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither delegateBySig nor permit has one, and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: PQ-16 or PQ-21: the act stays open by a direct call (delegate), so a holder that migrates keeps it.
- Ruled out: a meaningful permit loss: approve, transferFrom, allowance, increaseAllowance and decreaseAllowance all revert (StakedElyfiToken.sol 41-106), so a permit allowance cannot be spent.
- Ruled out: a guard on the signed path: StakingPoolV2 does not override delegate or delegateBySig, and emergencyStop is read only in _claim.
- Ruled out: an implementation not used alone: the address is not a proxy target in the dossier and has a constructor and no initializer; it was deployed with its own owner and never opened, which leaves it a dormant pool, not unused implementation code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
