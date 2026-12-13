---
id: flexstrategy-90a8ff27-signed-shortcut-lost
format: 2
title: YieldNest Flex Strategy share permits stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, for holders whose accounts take real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90a8ff2709dbd9cb02e8b6fa28386fb57bd7b67b'
  name: FlexStrategy
  project: yieldnest
  code: verified
  code_url: https://etherscan.io/address/0x1b1eddf9d1cd632fa411fbce3d7e36aa4bb7d766#code
  proxy_of: '0x1b1eddf9d1cd632fa411fbce3d7e36aa4bb7d766'
  copies: 1
  upgradeable: 'yes'
  admin: '0x37e21185136b27c5e633d2b4967c783ce7138eef'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts move to real code to use approve instead of permit.
evidence_level: source
checks:
- id: permit
  source: '0x1b1eddf9d1cd632fa411fbce3d7e36aa4bb7d766'
  file: lib/yieldnest-flex-strategy/lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to be the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1b1eddf9d1cd632fa411fbce3d7e36aa4bb7d766'
  file: lib/yieldnest-flex-strategy/lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x1b1eddf9d1cd632fa411fbce3d7e36aa4bb7d766'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: name
  call: '0x90a8ff2709dbd9cb02e8b6fa28386fb57bd7b67b'
  fn: name()(string)
  is: YieldNest WETH Flex Strategy - ynETHx - ARB1
  says: the share token names YieldNest
  for:
  - project
  - what
- id: paused
  call: '0x90a8ff2709dbd9cb02e8b6fa28386fb57bd7b67b'
  fn: paused()(bool)
  is: false
  says: the strategy is not paused
  for:
  - evidence-2
- id: supply
  call: '0x90a8ff2709dbd9cb02e8b6fa28386fb57bd7b67b'
  fn: totalSupply()(uint256)
  is: '382720461867601948642'
  says: 382.7 shares are outstanding
  for:
  - evidence-2
  - whose
- id: alloc-on
  call: '0x90a8ff2709dbd9cb02e8b6fa28386fb57bd7b67b'
  fn: getHasAllocator()(bool)
  is: true
  says: the allocator restriction is on
  for:
  - evidence-2
  - whose
- id: alloc-src
  source: '0x1b1eddf9d1cd632fa411fbce3d7e36aa4bb7d766'
  file: lib/yieldnest-flex-strategy/lib/yieldnest-vault/src/strategy/BaseStrategy.sol
  line: 75
  has: if (_getBaseStrategyStorage().hasAllocators && !hasRole(ALLOCATOR_ROLE, msg.sender)) {
  says: with the flag on, only allocators may deposit or withdraw
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-90a8ff27, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YieldNest WETH Flex Strategy proxy running 0x1b1eddf9: permit (lines 66-71) is the only signature
    check, ECDSA only, no ERC-1271; approve sets the same allowance; not paused. Shares 382.72e18, 381.72e18 held
    by the ynETH MAX vault (whose: users). Re-rated LOW to INFORMATIONAL, PQ-19; project yieldnest from name().
    Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (lines 66-71) only signature check, ECDSA; approve direct; not paused; shares held by ynETH MAX vault"
  claims: "6ea0cdd1bc4ada921029ff28d0923399701197427d0d338f5fde840ec7193f5d"
related: []
---

## What happens

This YieldNest strategy issues shares whose permit sets an allowance on the holder's ECDSA signature; approve sets the same allowance by a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x1b1eddf9d1cd632fa411fbce3d7e36aa4bb7d766#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- The [strategy](https://etherscan.io/address/0x90a8ff2709dbd9cb02e8b6fa28386fb57bd7b67b#readProxyContract) is not paused, has 382.7 shares out, and lets only allocators deposit or withdraw.

## Reviewer notes

### Mechanism

The proxy delegates to FlexStrategy, a BaseVault built on OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol lines 66-71) recovers the signer of the EIP-712 permit with ECDSA.recover and reverts unless it equals owner, then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it. approve (ERC20Upgradeable.sol lines 155-158) sets the same allowance for msg.sender without a signature, and the allowance is what withdraw and redeem by a spender use. Deposits and withdrawals (_deposit, _withdrawAsset) carry onlyAllocator, which with hasAllocators true admits only ALLOCATOR_ROLE (BaseStrategy.sol line 75), so a permit allowance lets a spender redeem only if it is an allocator; shares can still be transferred with transferFrom.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 66-71) and the implementation code has no 0x1626ba7e selector.
- Ruled out: an unused implementation: this is the proxy in use, with 382.7e18 shares outstanding and not paused at the block.
- Ruled out: a rated issue: the recovery forwards all gas through OpenZeppelin ECDSA, and no other party holds a permit that the contract re-checks later; an unused permit can be replaced by approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
