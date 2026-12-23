---
id: liquidfitoken-c70cd1ac-signed-shortcut-lost
format: 2
title: BUZZCAT holders whose accounts take real code lose permit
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
  address: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  name: LiquidFiToken
  project: liquidfi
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
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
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
  source: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  file: src/liquidfi/LiquidFiToken.sol
  line: 95
  has: if (signer == address(0) || signer != owner) revert InvalidSignature();
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  file: src/liquidfi/LiquidFiToken.sol
  lines:
  - 80
  - 83
  has: if (block.timestamp > deadline) revert PermitExpired();
  says: permit's first guard is the signer's own deadline
  for:
  - what
- id: nonce
  source: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  file: src/liquidfi/LiquidFiToken.sol
  line: 91
  has: nonces[owner]++
  says: the digest uses and advances the holder's nonce
  for:
  - what
- id: approve-body
  source: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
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
  source: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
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
  call: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the clone is initialized with its own supply of 1,000,000,000 BUZZCAT
  for:
  - evidence-3
  - whose
- id: symbol
  call: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  fn: symbol()(string)
  is: BUZZCAT
  says: the token's symbol is BUZZCAT
  for:
  - what
- id: pm-bal
  call: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '999999999999999999999986942'
  says: the Uniswap v4 PoolManager holds all of the supply but a dust amount
  for:
  - evidence-3
  - whose
- id: lk-bal
  call: '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78508ffc10c9d776aa9816be9974275513e2da5e'
  is: '13058'
  says: LiquidFi's locker holds the rest of the supply, a dust amount
  for:
  - evidence-3
  - whose
- id: lp-owner
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: ownerOf(uint256)(address)
  args:
  - '496082'
  is: '0x78508ffc10c9d776aa9816be9974275513e2da5e'
  says: the locker holds the launch's first Uniswap v4 position NFT
  for:
  - whose
- id: locked
  call: '0x78508ffc10c9d776aa9816be9974275513e2da5e'
  fn: isLocked(address)(bool)
  args:
  - '0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7'
  is: 'true'
  says: the locker has recorded this token's pool positions
  for:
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
- id: lk-owner
  call: '0x78508ffc10c9d776aa9816be9974275513e2da5e'
  fn: owner()(address)
  is: '0x5dddea56774f01fc9d207bbd7b7633596a2f4a0b'
  says: the locker's owner at the block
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
- who: r-c70cd1ac, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BUZZCAT, an initialized LiquidFiToken clone: permit uses only ecrecover, with no ERC-1271 path and
    no pause; approve still works directly. Confirmed INFORMATIONAL PQ-19, live. whose operator: the whole 1e27
    supply sits with the Uniswap v4 PoolManager and LiquidFi''s locker, whose owner alone can take the liquidity
    out with collect. Project liquidfi from source line 6. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidFiToken.sol:80-99) checks only deadline, s and ecrecover==owner, no pause or 1271; approve (57-61) stays; live path, balances and locker reads match the node"
  claims: "6e060bb65d05f5cd905fea4ebfdf5de1c4638650137b51948030a3256fe0e603"
related: []
---

## What happens

BUZZCAT, a LiquidFi launch token, lets a holder approve a spender by a direct call or by an ECDSA-signed permit. Permit is live: no pause or switch guards it, only the signer's deadline and nonce. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7#code) recovers the signer with ecrecover and requires it to be the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7#code) sets the caller's own allowance without a signature.
- The Uniswap v4 PoolManager and LiquidFi's locker hold the whole supply of 1,000,000,000 [BUZZCAT](https://etherscan.io/token/0xc70cd1ac000ad3ea23aecf6ae118ec20240ce4c7#balances).

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the LiquidFiToken implementation 0x032dafed, initialized with name Buzz Cat, symbol BUZZCAT and a supply of 1e27 base units. permit (lines 80-99) checks the deadline (line 83) and the upper half of s (line 85), builds the EIP-712 digest with the holder's nonce (line 91), recovers the signer with ecrecover (line 94) and requires it to be non-zero and equal to the holder (line 95) before it sets the allowance. No flag, pause or owner guards it. approve (lines 57-61) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's permit reverts; a delegated account still recovers. At the block the PoolManager and the LiquidFi locker together hold the whole supply: the locker holds the launch's three Uniswap v4 position NFTs (isLocked is true), and its owner, an account without code, can take liquidity out with collect (onlyOwner). Both holders are contracts, so neither can sign a permit today; the notice concerns any later buyer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and permit's lines 80-99 have no such branch.
- Ruled out: an owner or mint path that moves holders' tokens: the implementation has no owner() or mint selector; initialize can run only once (line 48) and the supply is set.
- Ruled out: an unused implementation: this clone is initialized and has its own supply; the implementation 0x032dafed is a separate row.
- Ruled out: a rated issue: permit forwards all gas to ecrecover and checks no signature another party already acted on, so nothing breaks unless a holder migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
