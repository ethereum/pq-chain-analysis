---
id: liquidfitoken-fab958b2-signed-shortcut-lost
format: 2
title: BUZZPAD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  name: LiquidFiToken
  project: liquidfi
  code: verified
  code_url: https://etherscan.io/address/0x032dafedf86afc3699b3b305f484a3f9752b8012#code
  proxy_of: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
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
  source: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  file: src/liquidfi/LiquidFiToken.sol
  line: 95
  has: if (signer == address(0) || signer != owner) revert InvalidSignature();
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  file: src/liquidfi/LiquidFiToken.sol
  lines:
  - 80
  - 83
  has: if (block.timestamp > deadline) revert PermitExpired();
  says: permit's first guard is the signer's own deadline
  for:
  - what
- id: nonce
  source: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  file: src/liquidfi/LiquidFiToken.sol
  line: 91
  has: nonces[owner]++
  says: the digest uses and advances the holder's nonce
  for:
  - what
- id: approve-body
  source: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  file: src/liquidfi/LiquidFiToken.sol
  lines:
  - 57
  - 61
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  file: src/liquidfi/LiquidFiToken.sol
  line: 6
  has: The token every LiquidFi launch uses
  says: the verified source names LiquidFi as the launchpad whose token this is
  for:
  - project
  - what
- id: permit-fn
  selector: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the clone runs has permit
  for:
  - what
- id: approve-fn
  selector: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  fn: approve(address,uint256)
  says: the code the clone runs has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-owner
  selector: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  fn: owner()
  absent: true
  says: the code the clone runs has no owner function
  for:
  - what
- id: no-1271
  bytecode: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  has: 1626ba7e
  absent: true
  says: the code the clone runs holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x032dafedf86afc3699b3b305f484a3f9752b8012'
  has: 20c13b0b
  absent: true
  says: the code the clone runs holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the clone is initialized with its own supply of 1,000,000,000 BUZZPAD
  for:
  - evidence-3
  - whose
- id: symbol
  call: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  fn: symbol()(string)
  is: BUZZPAD
  says: the token's symbol is BUZZPAD
  for:
  - what
- id: owner-bal
  call: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5dddea56774f01fc9d207bbd7b7633596a2f4a0b'
  is: '725532049152623011506829206'
  says: the locker's owner holds 725,532,049.15 BUZZPAD, most of the supply
  for:
  - evidence-3
  - whose
- id: lk-owner
  call: '0x78508ffc10c9d776aa9816be9974275513e2da5e'
  fn: owner()(address)
  is: '0x5dddea56774f01fc9d207bbd7b7633596a2f4a0b'
  says: the LiquidFi locker's owner at the block
  for:
  - evidence-3
  - whose
- id: collect
  source: '0x78508ffc10c9d776aa9816be9974275513e2da5e'
  file: src/liquidfi/LiquidFiLocker.sol
  lines:
  - 113
  - 115
  has: onlyOwner
  says: the locker's owner alone can take liquidity out of a launch's positions with collect
  for:
  - whose
- id: collect-tx
  tx: '0xd3735c264f76c8c896c4f865398a2596aab6316653a6b7b9fffb79f2966c0242'
  to: '0x78508ffc10c9d776aa9816be9974275513e2da5e'
  ok: true
  says: the locker's owner called collect for this token, 10,000 bps, to itself
  for:
  - evidence-3
  - whose
- id: buyer1-bal
  call: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5b498a00596ab2fa0e8a86cdde15502b2552208'
  is: '53434247541770223385202126'
  says: a buyer's account holds 53,434,247.54 BUZZPAD
  for:
  - evidence-3
  - whose
- id: buyer1-tx
  tx: '0x1d0ad2d9d34506cd17a19678823378ffc5dda51e4ef72ba87c2c3c9a933ae42c'
  to: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  ok: true
  says: that account bought BUZZPAD from the pool through a router
  for:
  - evidence-3
  - whose
- id: buyer2-bal
  call: '0xfab958b20153139e62dae50dbfa4e03fc6f5f144'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad5f333dfbd6c5561c9d41e624a12069b337b46'
  is: '40211055798382682847159305'
  says: another buyer's account holds 40,211,055.80 BUZZPAD
  for:
  - evidence-3
  - whose
- id: buyer2-tx
  tx: '0x20cb7b562eb90f240b70c72a40053047624bc68672251e2f7d88c4326f6a0b2d'
  to: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  ok: true
  says: that account bought BUZZPAD from the pool through a router
  for:
  - evidence-3
  - whose
- id: owner-code
  code: '0x5dddea56774f01fc9d207bbd7b7633596a2f4a0b'
  is: empty
  says: this holder's account has no code at the block
  for:
  - evidence-3
  - whose
- id: buyer1-code
  code: '0xe5b498a00596ab2fa0e8a86cdde15502b2552208'
  is: empty
  says: this holder's account has no code at the block
  for:
  - whose
- id: buyer2-code
  code: '0xaad5f333dfbd6c5561c9d41e624a12069b337b46'
  is: empty
  says: this holder's account has no code at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fab958b2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BUZZPAD, an initialized LiquidFiToken clone: permit accepts only ECDSA, with no ERC-1271 path, owner
    or pause; approve still works directly. Confirmed INFORMATIONAL PQ-19, live. whose mixed: the locker owner 0x5ddd
    collected the liquidity and holds 725,532,049 BUZZPAD, the PoolManager about 58,108, and pool buyers the rest
    (two backed by checks). The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidFiToken.sol:80-99) has only deadline/nonce guards and requires ecrecover == holder, no 1271; approve (57-61) stays; holder balances and collect tx input match on node"
  claims: "01e57fe74deba440542b7bfbae897bd3fe369dfbaf2336e9707962bcc82e3a7d"
related: []
---

## What happens

BUZZPAD, a LiquidFi launch token, lets a holder approve a spender by a direct call or by an ECDSA-signed permit. Permit is live: no pause or switch guards it, only the signer's deadline and nonce. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfab958b20153139e62dae50dbfa4e03fc6f5f144#code) recovers the signer with ecrecover and requires it to be the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xfab958b20153139e62dae50dbfa4e03fc6f5f144#code) sets the caller's own allowance without a signature.
- LiquidFi's locker owner holds most of the 1,000,000,000 [BUZZPAD](https://etherscan.io/token/0xfab958b20153139e62dae50dbfa4e03fc6f5f144#balances) supply after taking the launch's liquidity out; buyers from the pool hold some too.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the LiquidFiToken implementation 0x032dafed, initialized with name buzzpad.fun, symbol BUZZPAD and a supply of 1e27 base units. permit (lines 80-99) checks the deadline (line 83) and the upper half of s (line 85), builds the EIP-712 digest with the holder's nonce (line 91), recovers the signer with ecrecover (line 94) and requires it to be non-zero and equal to the holder (line 95) before it sets the allowance. No flag, pause or owner guards it. approve (lines 57-61) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's permit reverts; a delegated account still recovers. At the block the locker's owner 0x5ddd (no code) holds 725,532,049.15 BUZZPAD: it called the locker's collect with 10,000 bps for this token to itself in transaction 0xd3735c26 (block 26,347,713). Accounts without code that bought from the Uniswap v4 pool through a router hold BUZZPAD too (for example 0xe5b4 and 0xaad5); the PoolManager holds about 58,108 and the locker 13,058 base units.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and permit's lines 80-99 have no such branch.
- Ruled out: an owner or mint path that moves holders' tokens: the implementation has no owner() selector; initialize runs only once (line 48) and the supply is set.
- Ruled out: an unused implementation: this clone is initialized with its own supply; the implementation 0x032dafed is a separate row, and the sibling clone BUZZCAT 0xc70cd1ac has its own card.
- Ruled out: a rated issue: permit forwards all gas to ecrecover and checks no signature another party already acted on, so nothing breaks unless a holder migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
