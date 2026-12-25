---
id: contract-8b00f1ad-withdraw-needs-no-code
format: 2
title: "Lock owners who move their account to code cannot withdraw their locks"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a lock owner moves its account to code; then the only withdraw refuses it."
category: migration-notice
pattern: PQ-26
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8b00f1adf224d91fe846b56e908383f998b76ad0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6deb265a76e16676ea71e3805245bb29fad9f002"
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell lock owners to withdraw before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  has: "333b15"
  says: "the runtime code reads the code size of the caller (CALLER, EXTCODESIZE, ISZERO)"
  for:
  - what
  - action
  - evidence-1
- id: gate-reason
  bytecode: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  has: "4e6f20636f6e74726163742063616c6c7320616c6c6f776564"
  says: "the runtime code carries the revert reason No contract calls allowed"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  fn: "withdraw(uint256,uint256,address,bytes)"
  says: "the code has the withdraw function 0xea6dfa4b"
  for:
  - what
  - evidence-1
- id: withdraw-with-code
  call: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  data: "0xea6dfa4b000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000010000000000000000000000002de54285849230dd9b2032f116da1c814e3e7f5000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "No contract calls allowed"
  says: "a withdraw from lock 18 called from an address with code reverts at the code-size check"
  for:
  - what
  - action
  - justification
  - evidence-2
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: withdraw-without-code
  call: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  data: "0xea6dfa4b000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000010000000000000000000000002de54285849230dd9b2032f116da1c814e3e7f5000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2de54285849230dd9b2032f116da1c814e3e7f50"
  reverts_with: "It is not valid rapid Cline! "
  says: "the same withdraw from the lock's owner, which has no code, passes the code-size check and stops at the signature"
  for:
  - what
  - justification
  - evidence-2
- id: owner-code
  code: "0x2de54285849230dd9b2032f116da1c814e3e7f50"
  is: "empty"
  says: "the owner of lock 18 has no code today"
  for:
  - evidence-2
- id: owner-nonce
  nonce: "0x2de54285849230dd9b2032f116da1c814e3e7f50"
  is: 229
  says: "the owner of lock 18 has sent 229 transactions"
  for:
  - notes
- id: lock-18
  call: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  fn: "locks(uint256)(address,uint256,uint256,uint256,uint256,uint256,address,uint256)"
  args: [18]
  is: ["0x000000000000000000000000000000000000dead", 7919010000000001, 1393163466553, 1740493283, 1741789279, 18, "0x2de54285849230dd9b2032f116da1c814e3e7f50", 1]
  says: "lock 18 holds ETH (the 0xdead marker) for its owner 0x2de54285849230dd9b2032f116da1c814e3e7f50, almost none of it withdrawn"
  for:
  - evidence-3
  - whose
  - notes
- id: lock-18-withdrawable
  call: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  fn: "getWithdrawableTokens(uint256)(uint256)"
  args: [18]
  is: "7917616836533448"
  says: "lock 18 lets its owner withdraw about 0.0079 ETH of the 0.0096 ETH the contract holds"
  for:
  - evidence-3
  - whose
  - notes
- id: no-lock-transfer
  selector: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  fn: "transferLockOwnership(uint256,address)"
  absent: true
  says: "the code has no function to hand a lock to another account"
  for:
  - what
  - notes
- id: withdraw-tx
  tx: "0x33671909485d38d196f5ded9e40f1f6d8e4fc6c2c00686ccba9a4088dbd59f6d"
  to: "0x8b00f1adf224d91fe846b56e908383f998b76ad0"
  ok: true
  says: "a lock owner's withdraw succeeded"
  for:
  - notes
- id: real-passes
  call: '0x8b00f1adf224d91fe846b56e908383f998b76ad0'
  data: '0xea6dfa4b000000000000000000000000000000000000000000000000000000000000002100000000000000000000000000000000000000000000000001214f67d4374f80000000000000000000000000a820e69165b3d9746a466b4438f9e175eecb22dd0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004158e9d4a526484e560a06d2b90841656e917d27f206e7d7498f99d7c8b03b4c360b0a97aebdc049d849d37b9b5be636a9a931310f3452b46620fb154a7fb3a0a51c00000000000000000000000000000000000000000000000000000000000000'
  at: 26463834
  from: '0xa820e69165b3d9746a466b4438f9e175eecb22dd'
  is: 0x
  says: a real withdraw passes one block before it was sent
  for:
  - what
  - evidence-2
  - notes
- id: real-with-code
  call: '0x8b00f1adf224d91fe846b56e908383f998b76ad0'
  data: '0xea6dfa4b000000000000000000000000000000000000000000000000000000000000002100000000000000000000000000000000000000000000000001214f67d4374f80000000000000000000000000a820e69165b3d9746a466b4438f9e175eecb22dd0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004158e9d4a526484e560a06d2b90841656e917d27f206e7d7498f99d7c8b03b4c360b0a97aebdc049d849d37b9b5be636a9a931310f3452b46620fb154a7fb3a0a51c00000000000000000000000000000000000000000000000000000000000000'
  at: 26463834
  from: '0xa820e69165b3d9746a466b4438f9e175eecb22dd'
  override:
    '0xa820e69165b3d9746a466b4438f9e175eecb22dd':
      code: '0x00'
  reverts_with: No contract calls allowed
  says: the same withdraw is refused once its sender's account has code
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real withdraw passes and is refused once its sender has code; it is the only payout to a lock owner, no function changes a lock's owner, and the ETH locks add up to the balance."
  claims: "49607801f7def2843b599dc1912b78894e0dbceaea082ddcefe7346745fa6c66"
related: []
---

## What happens

This contract keeps ETH and tokens in time locks and pays them out only through one withdraw that requires the owner's signature and refuses a caller that has code. An owner whose account moves to code cannot withdraw, and no function hands a lock to another account. The code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8b00f1adf224d91fe846b56e908383f998b76ad0#code) reads the caller's code size and reverts with "No contract calls allowed" in its withdraw.
- A [real withdraw](https://etherscan.io/tx/0x33671909485d38d196f5ded9e40f1f6d8e4fc6c2c00686ccba9a4088dbd59f6d) passes one block earlier; the same call reverts with "No contract calls allowed" once its sender's account has code.
- One [lock](https://etherscan.io/address/0x8b00f1adf224d91fe846b56e908383f998b76ad0#code) lets its owner withdraw about 0.0079 ETH of the 0.0096 ETH the contract holds.

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation and its runtime bytecode. withdraw 0xea6dfa4b(uint256 lockId, uint256 amount, address, bytes) starts with CALLER EXTCODESIZE ISZERO and reverts "No contract calls allowed" for a caller with code; it then recovers a signature and requires it to equal the caller ("It is not valid rapid Cline! "), requires the caller to be the lock's owner ("OWNER") and pays the vested share of the lock. locks(id) gives the token (0xdead for ETH), shares deposited and withdrawn, the emission window and the owner. The owner() 0x6deb265a76e16676ea71e3805245bb29fad9f002 sets fees, whitelists, the oracle, a blacklist contract and a migrator; no function in the dispatcher migrates or hands over a lock, and none pays a lock owner. The signature is the owner's own and the owner sends the call, so the amended EIP-8151 vouch would cover it; the code-size gate is what locks.

### Checks

- eth_getCode at block 26,680,000: 14,205 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,680,000: 0x6deb265a76e16676ea71e3805245bb29fad9f002
- Sourcify and Routescan for 0x8b00f1adf224d91fe846b56e908383f998b76ad0: not verified
- value at block 26,680,000: 0.01 ETH + 0 priced tokens = $14
- locks(0) to locks(33) at block 26,680,000: eleven locks still hold shares, seven of them ETH (ids 6, 17, 18, 19, 21, 22, 23) for 0x22e970c8, 0x7230cdf9 and 0x2de54285, and four of tokens (ids 20, 24, 28, 30). Lock 18 alone lets 0x2de54285 withdraw 0.0079 ETH.
- withdraw of lock 18 from WETH reverts "No contract calls allowed"; from its owner 0x2de54285 (no code, 229 transactions) with a zero signature it reverts "It is not valid rapid Cline! ".
- Selectors read from the dispatcher: no migrate, no lock transfer, no ERC-1271. Ruled out: an upgrade, an owner payout to lock owners.
- Counted again from locks(0) to locks(33): the seven ETH locks are owed 0.0096 ETH, which is what the contract holds. No function of the dispatcher writes the owner of a lock.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4709 (census rows whose sampled call recovered its sender's own key): the recovered key is the caller's own, which the amended EIP-8151 covers, but the withdraw also refuses a caller with code.
- 2026-12-23: #4819: confirmed by another agent; a real withdraw run with and without code at its sender, and the 34 locks counted again.
- 2026-12-24: #5097: at 26,690,000, 34 accounts; at 26,699,774, the number refused is not established.
