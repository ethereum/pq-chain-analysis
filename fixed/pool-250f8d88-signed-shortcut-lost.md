---
id: pool-250f8d88-signed-shortcut-lost
format: 2
title: Yield Dai pool's signed approvals stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses them; approve and addDelegate still do the
  same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x250f8d88173e0d9b692a9742f54e87e01a9fa54e#code
  copies: 6
  family: bba59d773e89f450537e8aafb3a49e37
  upgradeable: 'no'
value:
  usd: 25891
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve and addDelegate directly; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit-ec
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  line: 2125
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-named
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  lines:
  - 2126
  - 2131
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the owner named in the call, which then approves the spender
  for:
  - evidence-1
  - justification
  - what
- id: deleg-ec
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  line: 1986
  has: address signer = ecrecover(digest, v, r, s);
  says: addDelegateBySignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: deleg-named
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  lines:
  - 1987
  - 1992
  has: signer != address(0) && signer == user,
  says: the recovered address must be the user named in the call, which then gets the delegate
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  lines:
  - 545
  - 548
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adddelegate
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  lines:
  - 1956
  - 1958
  has: _addDelegate(msg.sender, delegate);
  says: addDelegate adds a delegate for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adddelegate-call
  call: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  data: '0xe71bdf410000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can call addDelegate at the block
  for:
  - action
  - evidence-2
  - justification
- id: burn-gate
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  lines:
  - 2339
  - 2341
  has: 'onlyHolderOrDelegate(from, "Pool: Only Holder Or Delegate")'
  says: burn may be called by the holder or its delegate
  for:
  - what
- id: burn-pay
  source: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  file: Pool.sol
  lines:
  - 2355
  - 2357
  has: dai.transfer(to, daiReturned);
  says: burn pays out the holder's share of the reserves
  for:
  - evidence-3
  - whose
- id: name
  call: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  fn: name()(string)
  is: Yield Dai - 2021-06-30-Pool
  says: the pool's name on chain
  for:
  - what
- id: maturity
  call: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  fn: maturity()(uint128)
  is: '1625097599'
  says: the pool matured at 2021-06-30 23:59:59 UTC
  for:
  - evidence-3
  - what
- id: late
  call: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  fn: sellDaiPreview(uint128)(uint128)
  args:
  - '1'
  reverts_with: 'Pool: Too late'
  says: the maturity gate is past at the block, so trades are closed
  for:
  - evidence-3
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  is: '25903759031227281457704'
  says: the pool holds about 25,904 DAI
  for:
  - evidence-3
  - whose
- id: fydai
  call: '0xe523442a6c083016e2f430ab0780250ef4438536'
  fn: balanceOf(address)(uint256)
  args:
  - '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  is: '65790778280929403069'
  says: the pool holds about 65.79 fyDai21Jun
  for:
  - evidence-3
- id: supply
  call: '0x250f8d88173e0d9b692a9742f54e87e01a9fa54e'
  fn: totalSupply()(uint256)
  is: '25922297739274882409297'
  says: about 25,922 liquidity tokens are outstanding
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-250f8d88, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yield Dai - 2021-06-30-Pool (fyDaiLP21Jun; matured; no owner, not upgradeable). permit and addDelegateBySignature
    use plain ecrecover against the holder named in the call, no ERC-1271; approve and addDelegate do the same acts
    for the caller (simulated). Holds 25,903.76 DAI and 65.79 fyDai21Jun for 25,922.30 LP tokens (users''); burn
    still works. Re-rated LOW -> INFORMATIONAL PQ-19, liveness. The richest Yield pool 0x8ecc...b0b3 (different
    code hash) added as its own row. Refuter agreed with no objection.'
related: []
---

## What happens

This matured Yield pool lets a liquidity token holder approve a spender by permit, or add a delegate that may burn its tokens, by an ECDSA signature. A holder whose account takes real code loses both signed paths and keeps approve and addDelegate; an EIP-7702 delegation keeps working.

## Evidence

- [permit and addDelegateBySignature](https://etherscan.io/address/0x250f8d88173e0d9b692a9742f54e87e01a9fa54e#code) recover the signer with ecrecover and require the named holder; there is no ERC-1271 branch.
- [approve and addDelegate](https://etherscan.io/address/0x250f8d88173e0d9b692a9742f54e87e01a9fa54e#code) do the same for the caller with no signature; a plain address calling addDelegate succeeds at the block.
- The [pool](https://etherscan.io/address/0x250f8d88173e0d9b692a9742f54e87e01a9fa54e#code) matured on 2021-06-30 and holds about 25,904 DAI and 65.79 fyDai21Jun for holders of its 25,922 liquidity tokens.

## Reviewer notes

### Mechanism

Pool inherits Delegable and ERC20Permit. permit (lines 2103-2132) builds an EIP-712 digest over owner, spender, amount, the owner's nonce and a deadline, calls ecrecover and requires the result to equal owner, then sets the allowance. addDelegateBySignature (lines 1966-1993) does the same over user, delegate, the user's signature count and a deadline, and sets delegated[user][delegate]. A delegate passes onlyHolderOrDelegate (lines 1947-1953), which gates mint, burn and the trades for the holder named as from. approve (line 545) and addDelegate (lines 1956-1958) do the same for msg.sender with no signature. The pool matured on 2021-06-30 (maturity() is 1625097599); the trade previews revert with Pool: Too late, so trades are closed, while burn, which pays a holder's share of the DAI and fyDai21Jun reserves, has no maturity gate. Under EIP-8151 a holder whose account has real code gets nothing back from ecrecover, so both signed paths fail for it alone; the direct calls are unchanged. The pool has no owner or upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: erc1271: permit and addDelegateBySignature call only ecrecover (lines 2125, 1986); no code-size branch.
- Ruled out: a gas break with nobody migrating: ecrecover gets all remaining gas; the dossier lists no replay.
- Ruled out: path-closed: maturity closes only the trades; permit, addDelegateBySignature and burn stay open, and the dossier records 1 call in the 90 days before the block (block 25,797,318) and 118 recoveries up to block 18,364,836.
- Ruled out: the old filed card for this address (LOW, Pool family of 6 addresses) is this row; the rating becomes INFORMATIONAL under the migration-notice rule, its mechanism is unchanged.
- Ruled out: other addresses of this family: the richest, 0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3, is another pool (name() Yield Dai - 2021-09-30-Pool) with other immutables; the study's row counts the family's value, this card states this address's own holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
