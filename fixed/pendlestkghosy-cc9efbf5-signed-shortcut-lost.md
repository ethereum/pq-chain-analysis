---
id: pendlestkghosy-cc9efbf5-signed-shortcut-lost
format: 2
title: SY stk GHO holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  name: PendleStkGHOSY
  code: verified
  code_url: https://etherscan.io/address/0x3ae50112b7efe88b0f6da37b309b12d34b8d160a#code
  proxy_of: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 19
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-builtin
  source: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all gas
  for:
  - what
- id: no-1271
  selector: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - what
- id: mint
  source: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver, so the shares are users'
  for:
  - whose
- id: reward-out
  source: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  file: contracts/pendle/contracts/core/RewardManager/RewardManager.sol
  line: 74
  has: _transferOut(tokens[i], receiver, rewardAmounts[i]);
  says: accrued reward tokens are paid out to the holder that claims them
  for:
  - whose
- id: reward-state
  call: '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  fn: rewardState(address)(uint128,uint128)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is:
  - 156041090324221
  - 170841627222731950
  says: the AAVE reward balance on record equals what the address holds, so it is accrued to holders
  for:
  - whose
- id: aave-held
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  is: 170841627222731950
  says: the address holds AAVE reward tokens at the block
  for:
  - notes
- id: impl
  storage: '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ae50112b7efe88b0f6da37b309b12d34b8d160a'
  says: the proxy runs the implementation whose source the card cites
  for:
  - evidence-1
  - what
- id: name
  call: '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  fn: name()(string)
  is: SY stk GHO
  says: the token's name on chain is SY stk GHO
  for:
  - what
- id: not-paused
  call: '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  fn: totalSupply()(uint256)
  is: 353297077985802914321
  says: shares are outstanding at the block
  for:
  - notes
- id: backing
  call: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  is: 353297077985802914321
  says: the address holds stkGHO equal to the SY supply
  for:
  - notes
- id: pause-hook
  source: '0x3ae50112b7efe88b0f6da37b309b12d34b8d160a'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseWithRewardsUpg.sol
  line: 85
  has: function _beforeTokenTransfer(address from, address to, uint256) internal virtual override whenNotPaused
    {
  says: the pause sits on the transfer hook, not on permit or approve
  for:
  - notes
- id: owner
  call: '0xcc9efbf580120676bfb3420fbd2cfc34019a1967'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner who can pause transfers is set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cc9efbf5b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY stkGHO proxy (implementation 0x3ae50112): permit is ECDSA only, approve stays open, not
    paused: PQ-19 INFORMATIONAL notice. value.usd is the AAVE reward it holds for holders (whose users, from the
    reward state and the reward-claim path); the refuter agreed with whose. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover to equal owner (PendleERC20PermitUpg.sol:51-52); approve (PendleERC20Upg.sol:144-148) sets the same allowance; paused() false, so the path is live"
  claims: "49d99c28358e49154e8ac943e6af5c626d4ef4c6da52cc44e5d96c493b5f986c"
related: []
---

## What happens

This token's permit sets an allowance when the holder's ECDSA signature recovers to the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x3ae50112b7efe88b0f6da37b309b12d34b8d160a#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running PendleStkGHOSY (name SY stk GHO). permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (OpenZeppelin, the ecrecover builtin with all gas, line 139), requires the recovered address to equal owner (line 52) and calls _approve. approve (PendleERC20Upg.sol, lines 144-148) calls the same _approve for msg.sender. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner only. The pause guards the transfer hook and claimRewards, not approvals; paused() is false at the block, 353,297,077,985,802,914,321 base units of shares are outstanding and the address holds the same amount of stkGHO, so the signed path is live. The 0.1708 AAVE it holds equals rewardState(AAVE).lastBalance: rewards accrued to holders, paid out by claimRewards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55), and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 139).
- Ruled out: an unused address: this is the proxy users call; its EIP-1967 slot names the implementation, it is not paused and has shares outstanding. The implementation 0x3ae50112 has no other runner in the study's copies and runs tables.
- Ruled out: a signature held by another party: permit only sets the holder's own allowance in the same call, and the holder can do the same with approve.
- Ruled out: other signed paths: claimOffchainGHORewards is owner-only and passes Merkle proofs to the Angle distributor; no other recovery is in the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
