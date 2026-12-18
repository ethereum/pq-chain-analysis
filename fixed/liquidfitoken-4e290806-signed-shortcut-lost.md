---
id: liquidfitoken-4e290806-signed-shortcut-lost
format: 2
title: Private Bee holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks by itself; a holder whose account takes real code loses permit but keeps approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e290806d8e085c29490e5bd168c3330ff5c438b'
  name: LiquidFiToken
  code: verified
  code_url: https://etherscan.io/address/0x032dafedf86afc3699b3b305f484a3f9752b8012#code
  proxy_of: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use approve from the holder's own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  file: src/liquidfi/LiquidFiToken.sol
  line: 94
  has: address signer = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  file: src/liquidfi/LiquidFiToken.sol
  lines:
  - 95
  - 97
  has: if (signer == address(0) || signer != owner) revert InvalidSignature(); } allowance[owner][spender] = value;
  says: the recovered address must be the owner, and then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  file: src/liquidfi/LiquidFiToken.sol
  lines:
  - 80
  - 85
  has: if (block.timestamp > deadline) revert PermitExpired();
  says: permit's only guards before the signature are the deadline and the high-s check
  for:
  - what
- id: approve
  source: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  file: src/liquidfi/LiquidFiToken.sol
  lines:
  - 57
  - 61
  has: function approve(address spender, uint256 value) external returns (bool) { allowance[msg.sender][spender]
    = value;
  says: approve sets the same allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-owner
  selector: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  fn: owner()
  absent: true
  says: the token code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  fn: pause()
  absent: true
  says: the token code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  fn: paused()
  absent: true
  says: the token code has no paused flag
  for:
  - what
- id: name
  call: '0x4e290806d8e085c29490e5bd168c3330ff5c438b'
  fn: name()(string)
  is: Private Bee
  says: the clone's token is named Private Bee
  for:
  - what
- id: supply
  call: '0x4e290806d8e085c29490e5bd168c3330ff5c438b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 raw units
  for:
  - what
  - whose
- id: bal-pm
  call: '0x4e290806d8e085c29490e5bd168c3330ff5c438b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '999999999999999999999990960'
  says: the Uniswap v4 PoolManager holds all but 9,040 raw units of the supply
  for:
  - evidence-2
  - what
  - whose
- id: bal-lock
  call: '0x4e290806d8e085c29490e5bd168c3330ff5c438b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  is: '9040'
  says: the LiquidFi locker holds the remaining 9,040 raw units
  for:
  - evidence-2
  - what
  - whose
- id: pm-name
  source: '0x000000000004444c5dc75cb358380d2e3de08a90'
  file: lib/v4-core/src/PoolManager.sol
  lines:
  - 77
  - 79
  has: contract PoolManager is IPoolManager
  says: the address holding the supply is Uniswap v4's PoolManager
  for:
  - what
- id: locker-doc
  source: '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  file: src/liquidfi/LiquidFiLocker.sol
  lines:
  - 16
  - 20
  has: Holds the three Uniswap V4 position NFTs of every LiquidFi launch.
  says: the locker is LiquidFi's custody of each launch's three liquidity positions
  for:
  - evidence-3
  - what
  - whose
- id: collect
  source: '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  file: src/liquidfi/LiquidFiLocker.sol
  lines:
  - 113
  - 115
  has: function collect(address token, uint16 bps, address recipient) external onlyOwner
  says: only the locker's owner can withdraw a launch's liquidity
  for:
  - evidence-3
  - whose
- id: locker-owner
  call: '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  fn: owner()(address)
  is: '0x5dddea56774f01fc9d207bbd7b7633596a2f4a0b'
  says: the locker's owner at the block
  for:
  - evidence-3
  - whose
- id: positions
  call: '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  fn: positionsOf(address)(uint256[3])
  args:
  - '0x4e290806d8e085c29490e5bd168c3330ff5c438b'
  is:
  - 496381
  - 496382
  - 496383
  says: the locker records positions 496381 to 496383 for this token
  for:
  - evidence-3
- id: nft-1
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: ownerOf(uint256)(address)
  args:
  - '496381'
  is: '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  says: the locker owns position 496381
  for:
  - evidence-2
  - whose
- id: nft-2
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: ownerOf(uint256)(address)
  args:
  - '496382'
  is: '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  says: the locker owns position 496382
  for:
  - evidence-2
  - whose
- id: nft-3
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: ownerOf(uint256)(address)
  args:
  - '496383'
  is: '0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045'
  says: the locker owns position 496383
  for:
  - evidence-2
  - whose
- id: create-tx
  tx: '0x9e82ce8a3ff546db83a6c1d6f379b67fdd0ad5fc829f648eca0508fe5f83e434'
  to: '0xe1fad7b84de65b5a0cfaae1b9eec2569c97e88b0'
  ok: true
  says: the factory transaction that created and seeded the token succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4e290806, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Private Bee (PBEE), an initialized LiquidFiToken clone: permit checks only ecrecover, with no ERC-1271
    path, owner or pause; approve still works directly. Confirmed INFORMATIONAL PQ-19, live. whose operator: the
    PoolManager and LiquidFi''s locker hold the whole 1e27 supply, the pool price has not moved since creation,
    and only the locker''s owner can collect. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidFiToken.sol:80-97) recovers and must equal owner, approve (57-61) sets the same allowance directly; no pause or owner, so the path is live as stated"
  claims: "6eeda876abb87dda3a6ba31914071cadd11925cd5511c5cdb4c15a704f1a2525"
related: []
---

## What happens

Private Bee's permit approves a spender on the holder's ECDSA signature; approve does the same by a direct call. Permit has no owner or pause and stays open, but not to holders whose accounts take real code (EIP-7702 still works). Uniswap v4's PoolManager and LiquidFi's locker hold every token.

## Evidence

- [permit](https://etherscan.io/address/0x032dafedf86afc3699b3b305f484a3f9752b8012#code) recovers the signer with ecrecover and requires it to be the owner; approve sets the same allowance directly.
- In the [creation transaction](https://etherscan.io/tx/0x9e82ce8a3ff546db83a6c1d6f379b67fdd0ad5fc829f648eca0508fe5f83e434) the factory placed the supply in the PoolManager and sent dust and three position NFTs to the locker.
- [LiquidFi's locker](https://etherscan.io/address/0xfb02f7e461cfb04e1614a0a1d86df26e39cfe045#code) holds the three positions; only its owner can collect their liquidity.

## Reviewer notes

### Mechanism

The address is an initialized EIP-1167 clone of LiquidFiToken (name Private Bee, symbol PBEE, supply 1e27 raw units). permit (lines 80-99) checks the deadline, rejects high s, builds the EIP-712 digest with the owner's nonce, recovers with ecrecover and reverts unless the result is non-zero and equals owner; it then sets allowance[owner][spender]. approve (lines 57-61) sets the same allowance for msg.sender with no signature. No ERC-1271 branch, no pause, no owner. ecrecover is called through Solidity, which forwards all gas. At the block the PoolManager holds 1e27 - 9,040 raw units and the LiquidFiLocker 9,040, which is the whole supply; the locker also owns the three Uniswap v4 position NFTs 496381-496383 recorded for this token, and only its owner (an account with no code) can collect their liquidity.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for owners with code: permit has none (lines 80-99).
- Ruled out: a closed path: permit has no pause flag, owner or phase; only the deadline and the per-owner nonce guard it, and the implementation has no owner(), pause() or paused() selector.
- Ruled out: an unused implementation: this address is the initialized clone (totalSupply 1e27), not the implementation 0x032dafed.
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas, so no fixed gas amount fails under EIP-8151.
- Ruled out: user holdings at the block: the PoolManager and locker balances add up to totalSupply, so no other account holds any.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
