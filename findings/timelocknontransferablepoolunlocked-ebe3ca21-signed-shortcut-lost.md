---
id: timelocknontransferablepoolunlocked-ebe3ca21-signed-shortcut-lost
format: 2
title: Staked MC LP holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed vote delegation stops; delegating and withdrawing by direct call keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xebe3ca21e37723e0be0f519724798fe8eeff83d1"
  name: "TimeLockNonTransferablePoolUnlocked"
  project: merit-circle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1cf0494e03516ce466780d34c1f96269eb47edbc#code
  proxy_of: "0x1cf0494e03516ce466780d34c1f96269eb47edbc"
  copies: 2
  family: 15d197859e0880d0084b60653b254e0c
  upgradeable: "yes"
  admin: "0x56234f99393c2af40a3fe901dceef0b03d61a219"
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate votes by a direct delegate call before their accounts take real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xebe3ca21e37723e0be0f519724798fe8eeff83d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001cf0494e03516ce466780d34c1f96269eb47edbc'
  says: the proxy's EIP-1967 slot names the implementation it runs
  for:
  - what
- id: sig-delegate
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: ERC20VotesUpgradeable.sol
  lines:
  - 152
  - 169
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: direct-delegate
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: ERC20VotesUpgradeable.sol
  lines:
  - 145
  - 147
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the caller delegate its votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: contracts/TimeLockPoolUnlocked.sol
  line: 189
  has: Deposit memory userDeposit = depositsOf[_msgSender()][_depositId];
  says: withdraw reads the caller's own deposit, with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw-pay
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: contracts/TimeLockPoolUnlocked.sol
  line: 203
  has: depositToken.safeTransfer(_receiver, userDeposit.amount);
  says: withdraw pays the deposit out to the receiver the depositor names
  for:
  - evidence-2
  - what
  - whose
- id: closed
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: contracts/TimeLockPoolUnlocked.sol
  lines:
  - 167
  - 170
  has: revert ConcludeDepositError();
  says: 'deposit always reverts: new deposits are closed'
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no current ERC-1271 isValidSignature
  for:
  - what
  - justification
- id: no-1271-old
  selector: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 isValidSignature
  for:
  - what
- id: no-paused
  selector: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  fn: paused()
  absent: true
  says: the implementation has no pause flag
  for:
  - notes
- id: no-owner
  selector: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - notes
- id: lp-held
  call: '0xccb63225a7b19dcf66717e4d40c9a72b39331d61'
  fn: balanceOf(address)(uint256)
  args:
  - '0xebe3ca21e37723e0be0f519724798fe8eeff83d1'
  is: '267760366496588323847'
  says: the pool holds 267.760366496588323847 of its deposit token at the block
  for:
  - what
  - whose
- id: lp-decimals
  call: '0xccb63225a7b19dcf66717e4d40c9a72b39331d61'
  fn: decimals()(uint8)
  is: 18
  says: the deposit token has 18 decimals
  for:
  - what
- id: lp-symbol
  call: '0xccb63225a7b19dcf66717e4d40c9a72b39331d61'
  fn: symbol()(string)
  is: UNI-V2
  says: the deposit token is a Uniswap V2 LP token
  for:
  - what
- id: deposit-token
  call: '0xebe3ca21e37723e0be0f519724798fe8eeff83d1'
  fn: depositToken()(address)
  is: '0xccb63225a7b19dcf66717e4d40c9a72b39331d61'
  says: the pool's deposit token is that Uniswap V2 LP token
  for:
  - what
- id: pair-token0
  call: '0xccb63225a7b19dcf66717e4d40c9a72b39331d61'
  fn: token0()(address)
  is: '0x949d48eca67b17269629c7194f4b727d4ef9e5d6'
  says: the LP pair's first token is MC
  for:
  - notes
- id: pair-token1
  call: '0xccb63225a7b19dcf66717e4d40c9a72b39331d61'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the LP pair's second token is WETH
  for:
  - notes
- id: name
  call: '0xebe3ca21e37723e0be0f519724798fe8eeff83d1'
  fn: name()(string)
  is: Staked Merit Circle Uniswap LP
  says: the token names itself Staked Merit Circle Uniswap LP
  for:
  - project
- id: supply
  call: '0xebe3ca21e37723e0be0f519724798fe8eeff83d1'
  fn: totalSupply()(uint256)
  is: '755580939816192804546'
  says: holders hold 755.58 shares at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a265ec-def8-7538-8429-73d9581909d5"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a265ec-def8-7538-8429-73d9581909d5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: node checks at the block: delegateBySig recovers by ECDSA only; delegate and withdraw need no signature; deposit reverts; holdings 267.76 LP and 755.58 shares re-read"
  claims: "3ae29f32a495383845ee4fa37785b07020305d8a5013f8ae772155233baa164f"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers by ECDSA only (ERC20VotesUpgradeable 152-169); delegate and withdraw (TimeLockPoolUnlocked 189-203) need no signature; live state read: 755.58 shares, no ERC-1271."
  claims: "3417d9ed88191f744d07cae176a90aa322c44eeab7ba5c2d2fe4b8194cffedb9"
related:
- timelocknontransferablepoolunlocked-74adae86-signed-shortcut-lost
---

## What happens

This staking pool holds 267.76 UNI-V2 LP tokens that depositors withdraw by a direct call; new deposits are closed. Holders delegate votes by signature or by calling delegate. One whose account takes real code keeps only the direct call; an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1cf0494e03516ce466780d34c1f96269eb47edbc#code) recovers the signer with ECDSA and moves its votes; delegate does the same for the caller.
- [withdraw](https://etherscan.io/address/0x1cf0494e03516ce466780d34c1f96269eb47edbc#code) pays a depositor's deposit out on the caller's own call, with no signature; deposit reverts.

## Reviewer notes

### Mechanism

The proxy runs TimeLockNonTransferablePoolUnlocked, the implementation its EIP-1967 slot names. delegateBySig (ERC20VotesUpgradeable lines 152-169) recovers the signer of a delegation with ECDSA; delegate (lines 145-147) does the same for msg.sender. The implementation has no ERC-1271 selector (isValidSignature 0x1626ba7e or 0x0b135d3f), so a holder with real code has no signed path left. permit recovers the owner and sets an allowance, but every share transfer reverts NON_TRANSFERABLE, so the allowance moves nothing. withdraw (TimeLockPoolUnlocked lines 179-207) burns the caller's shares and sends its deposit to a receiver it names, with no time check and no signature; deposit, extendLock and increaseLock revert ConcludeDepositError. State: live. The pool's depositToken is the Uniswap V2 LP token of the MC-WETH pair; it held 267.760366496588323847 of them against 755.58 shares outstanding at the block. The implementation has no paused() or owner() function, so no pause flag or owner gate stops withdraw or delegate.

### Checks

- Header facts: this address alone, at block 26,438,999 (tools/new_finding.py read the EIP-1967 implementation and admin slots, both source pages verified, 0.00 ETH and no priced token).
- The source checks cite the implementation 0x1cf0494e; the storage check ties this proxy to it at the block.
- ERC-1271: selector checks show the implementation has neither the current nor the legacy isValidSignature selector. No paused() selector, no owner() selector either.
- Holdings: the explorer lists one token for this address, the deposit token; its balance, decimals and symbol are read at the block. It holds no ETH.
- Ruled out: a dormant address: 755.58 shares outstanding at the block, and withdraw pays out on a direct call with no signature.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judged from the reviewed card of the same implementation, task #1894.
- 2026-12-12: #1971: re-read at the block; dropped the parent-comparison and runner-table sentences, added ERC-1271/paused/owner selector checks, and stated the live state and the depositToken's own identity directly.
- 2026-12-12: #1971: second reader confirmed after an independent reviewer pass.
