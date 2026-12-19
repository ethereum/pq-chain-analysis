---
id: pool-8ecc94a9-signed-shortcut-lost
format: 2
title: Yield Dai Sep 2021 pool's signed approvals stop for holders with real code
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
  address: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 89513
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve and addDelegate directly; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit-ec
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  line: 2125
  for:
  - evidence-1
  - justification
  - what
- id: permit-named
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the owner named in the call, which then approves the spender
  lines:
  - 2126
  - 2131
  for:
  - evidence-1
  - justification
  - what
- id: deleg-ec
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: address signer = ecrecover(digest, v, r, s);
  says: addDelegateBySignature recovers the signer with ecrecover
  line: 1986
  for:
  - evidence-1
  - justification
  - what
- id: deleg-named
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: signer != address(0) && signer == user,
  says: the recovered address must be the user named in the call, which then gets the delegate
  lines:
  - 1987
  - 1992
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  lines:
  - 545
  - 548
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adddelegate
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: _addDelegate(msg.sender, delegate);
  says: addDelegate adds a delegate for the caller with no signature
  lines:
  - 1956
  - 1958
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adddelegate-call
  call: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  data: '0xe71bdf410000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can call addDelegate at the block
  for:
  - action
  - evidence-2
  - justification
- id: burn-gate
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: 'onlyHolderOrDelegate(from, "Pool: Only Holder Or Delegate")'
  says: burn may be called by the holder or its delegate
  lines:
  - 2339
  - 2341
  for:
  - what
- id: burn-pay
  source: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  file: Pool.sol
  has: dai.transfer(to, daiReturned);
  says: burn pays out the holder's share of the reserves
  lines:
  - 2355
  - 2357
  for:
  - evidence-3
  - whose
- id: name
  call: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  fn: name()(string)
  is: Yield Dai - 2021-09-30-Pool
  says: the pool's name on chain
  for:
  - what
- id: maturity
  call: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  fn: maturity()(uint128)
  is: '1633046399'
  says: the pool matured at 2021-09-30 23:59:59 UTC
  for:
  - evidence-3
  - what
- id: late
  call: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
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
  - '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  is: '89556917331088813122200'
  says: the pool holds about 89,557 DAI
  for:
  - evidence-3
  - whose
- id: fydai
  call: '0x269a30e0fd5231438017dc0438f818a80dc4464b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  is: '6288449436292940386844'
  says: the pool holds about 6,288 fyDai21Sep
  for:
  - evidence-3
- id: fydai-sym
  call: '0x269a30e0fd5231438017dc0438f818a80dc4464b'
  fn: symbol()(string)
  is: fyDai21Sep
  says: the pool's fyDai token is fyDai21Sep
  for:
  - evidence-3
- id: supply
  call: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  fn: totalSupply()(uint256)
  is: '95512479936109865722016'
  says: about 95,512 liquidity tokens are outstanding
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: fydai-addr
  call: '0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3'
  fn: fyDai()(address)
  is: '0x269a30e0fd5231438017dc0438f818a80dc4464b'
  says: the pool's fyDai token is at 0x269a30e0fd5231438017dc0438f818a80dc4464b
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ecc94a9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Yield Dai - 2021-09-30-Pool (fyDaiLP21Sep; matured; no owner). permit and
    addDelegateBySignature use plain ecrecover against the holder named in the call, no ERC-1271; approve and addDelegate
    do the same acts. INFORMATIONAL PQ-19, liveness. ~89,557 DAI and 6,288 fyDai21Sep for 95,512 LP tokens (users'').
    Consistent with pool-250f8d88. Refuter agreed with no objection.'
related: []
---

## What happens

This matured Yield pool lets a liquidity token holder approve a spender by permit, or add a delegate that may burn its tokens, by an ECDSA signature. A holder whose account takes real code loses both signed paths and keeps approve and addDelegate; an EIP-7702 delegation keeps working.

## Evidence

- [permit and addDelegateBySignature](https://etherscan.io/address/0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3#code) recover the signer with ecrecover and require the named holder; there is no ERC-1271 branch.
- [approve and addDelegate](https://etherscan.io/address/0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3#code) do the same for the caller with no signature; a plain address calling addDelegate succeeds at the block.
- The [pool](https://etherscan.io/address/0x8ecc94a91b5cf03927f5eb8c60abbdf48f82b0b3#code) matured on 2021-09-30 and holds about 89,557 DAI and 6,288 fyDai21Sep for holders of its 95,512 liquidity tokens.

## Reviewer notes

### Mechanism

Pool inherits Delegable and ERC20Permit. permit (lines 2103-2132) builds an EIP-712 digest over owner, spender, amount, the owner's nonce and a deadline, calls ecrecover and requires the result to equal owner, then sets the allowance. addDelegateBySignature (lines 1966-1993) does the same over user, delegate, the user's signature count and a deadline, and sets delegated[user][delegate]. A delegate passes onlyHolderOrDelegate, which gates mint, burn and the trades for the holder named as from. approve (lines 545-548) and addDelegate (lines 1956-1958) do the same for msg.sender with no signature. The pool matured on 2021-09-30 (maturity() is 1633046399); the trade previews revert with Pool: Too late, so trades are closed, while burn, which pays the holder's share of DAI (line 2356), stays open to the holder or its delegate. The pool has no owner and is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: permit and addDelegateBySignature call only ecrecover (lines 2125, 1986); no code-size branch.
- Ruled out: a gas break with nobody migrating: ecrecover gets all remaining gas; no replay exists for this address.
- Ruled out: path-closed: maturity closes only the trades; permit, addDelegateBySignature and burn have no maturity gate.
- Ruled out: consistency: the filed card pool-250f8d88-signed-shortcut-lost (Yield Dai - 2021-06-30-Pool, same permit and delegate code at the same lines, other immutables) is the same notice; this card states this pool's own holdings.
- Ruled out: unused copy: this pool holds 89,557 DAI for its liquidity token holders, so it is kept whatever its recent calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
