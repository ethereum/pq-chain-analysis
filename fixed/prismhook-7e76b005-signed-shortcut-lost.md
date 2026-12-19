---
id: prismhook-7e76b005-signed-shortcut-lost
format: 2
title: 'Unseeded Prism token: holders whose accounts take real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve sets the
  same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  name: PrismHook
  code: verified
  code_url: https://etherscan.io/address/0x7e76b0050cae04464102d9b4b86ff6f51b97c040#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ecbb7e2aac813d8b061b0022cbc2b8f5378359c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any future holder that permit stops once its account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: name()(string)
  is: Prism
  says: the token is named Prism
  for:
  - what
- id: recover
  source: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit asks the ecrecover precompile for the signer of the EIP-712 digest, passing all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit() unless the recovered address is the named owner; an empty or zero answer
    never matches
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 459
  - 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: after a match permit bumps the owner's nonce and sets the allowance
  for:
  - what
- id: guards
  source: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 398
  - 418
  has: if gt(timestamp(), deadline) {
  says: before the signature permit checks only the deadline and that a Permit2 spender gets the maximum value
  for:
  - notes
- id: zero-revert
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  data: '0xd505accf0000000000000000000000007ecbb7e2aac813d8b061b0022cbc2b8f5378359c000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit whose signature recovers nothing (r = 0) reverts with InvalidPermit() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-live
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  data: '0xd505accf0000000000000000000000006ed3cd6af40852c1cc5b3fb07baba95cb07a2300000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bccdff903626951e5a142a6ca86c14e0fe2f1a7af0608d7448b9acc8c03de8b7844f1c049e620e558d4b296afb1eaa50ab8a0c490f2d468a970112acdf8c39244'
  is: 0x
  says: 'a permit correctly signed by a fresh key succeeds at the block: the signed path is open'
  for:
  - evidence-1
- id: approve-src
  source: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 208
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - action
  - what
- id: supply
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: totalSupply()(uint256)
  is: 5000000000000000000000
  says: the supply is 5,000 PRISM (18 decimals)
  for:
  - what
  - whose
- id: self-bal
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  is: 5000000000000000000000
  says: the contract itself holds all 5,000 PRISM, so no other account holds any
  for:
  - what
  - whose
- id: seeded-now
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: seeded()(bool)
  is: false
  says: the pool has not been seeded at the block
  for:
  - what
- id: seed-src
  source: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  file: src/PrismHook.sol
  lines:
  - 355
  - 368
  has: seeded          = true;
  says: seed, which only the owner can call, sets seeded to true and puts the contract's PRISM into its pool
  for:
  - what
  - whose
- id: allocate-src
  source: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  file: src/PrismHook.sol
  lines:
  - 341
  - 346
  has: function allocate(address to, uint256 amount) external onlyOwner {
  says: before seeding, the owner can hand PRISM from the contract to any address
  for:
  - what
  - whose
- id: no-shares
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: totalShares()(uint256)
  is: 0
  says: no fee share exists at the block
  for:
  - notes
- id: owner
  call: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  fn: owner()(address)
  is: '0x7ecbb7e2aac813d8b061b0022cbc2b8f5378359c'
  says: the owner is 0x7ecbb7e2
  for:
  - what
  - whose
- id: owner-code
  code: '0x7ecbb7e2aac813d8b061b0022cbc2b8f5378359c'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: owner-nonce-before
  nonce: '0x7ecbb7e2aac813d8b061b0022cbc2b8f5378359c'
  is: 8
  at: 25647346
  says: the owner had sent 8 transactions by block 25,647,346
  for:
  - evidence-3
- id: owner-nonce-last
  nonce: '0x7ecbb7e2aac813d8b061b0022cbc2b8f5378359c'
  is: 9
  at: 25647347
  says: its 9th transaction is in block 25,647,347
  for:
  - evidence-3
- id: owner-nonce-now
  nonce: '0x7ecbb7e2aac813d8b061b0022cbc2b8f5378359c'
  is: 9
  says: 'its count is still 9 at the block: no transaction since block 25,647,347'
  for:
  - evidence-3
- id: deploy-before
  code: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  is: empty
  at: 25646917
  says: no code at this address at block 25,646,917
  for:
  - what
- id: deploy-after
  code: '0x7e76b0050cae04464102d9b4b86ff6f51b97c040'
  is: contract
  at: 25646918
  says: the token's code is in place at block 25,646,918
  for:
  - what
- id: later-before
  code: '0x793ba759528c992752b85269023663dbd0890040'
  is: empty
  at: 25646987
  says: no code at 0x793ba759 at block 25,646,987
  for:
  - evidence-3
- id: later-after
  code: '0x793ba759528c992752b85269023663dbd0890040'
  is: contract
  at: 25646988
  says: 0x793ba759 has code from block 25,646,988
  for:
  - evidence-3
- id: later-code
  code: '0x793ba759528c992752b85269023663dbd0890040'
  is: contract
  bytes: 21920
  says: 0x793ba759 runs 21,920 bytes of code, not this address's 21,298
  for:
  - evidence-3
- id: later-name
  call: '0x793ba759528c992752b85269023663dbd0890040'
  fn: name()(string)
  is: Prism
  says: 0x793ba759 is also named Prism
  for:
  - evidence-3
- id: later-owner
  call: '0x793ba759528c992752b85269023663dbd0890040'
  fn: owner()(address)
  is: '0x7ecbb7e2aac813d8b061b0022cbc2b8f5378359c'
  says: 0x793ba759 has the same owner, 0x7ecbb7e2
  for:
  - evidence-3
- id: later-seeded
  call: '0x793ba759528c992752b85269023663dbd0890040'
  fn: seeded()(bool)
  is: true
  says: 0x793ba759 has been seeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7e76b005, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PrismHook (Prism, first token): permit is ECDSA only, and a zero recovery reverts InvalidPermit();
    approve stays open; no ERC-1271. Dormant: never seeded; the contract holds all 5,000 PRISM itself (whose = operator);
    the owner (EOA) can still allocate or seed, and moved on to the later Prism token 0x793ba759 (has its own card).
    LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit/approve code and pinned checks establish PQ-19; supply, seeded and owner checks support the dormant state, and no duplicate is filed."
  claims: "31d9950dc0932fabfd6415cc6cae7c312a0e11c5ea0e06f2dafe027ecd1a7558"
related: []
---

## What happens

Prism lets a holder approve a spender by signed permit or by a direct approve call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. It was never seeded and holds all 5,000 PRISM; its owner, an account without code, can still hand them out.

## Evidence

- [permit](https://etherscan.io/address/0x7e76b0050cae04464102d9b4b86ff6f51b97c040#code) recovers the signer with ecrecover and reverts with InvalidPermit() unless it is the owner named in the call, so a zero recovery always reverts.
- [approve](https://etherscan.io/address/0x7e76b0050cae04464102d9b4b86ff6f51b97c040#code) sets the caller's own allowance with no signature.
- [A later Prism token](https://etherscan.io/address/0x793ba759528c992752b85269023663dbd0890040) with the same owner has code from block 25,646,988 and is seeded; that owner has sent no transaction since block 25,647,347.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 389-469) checks that a Permit2 spender gets only the maximum value and that the deadline has not passed (lines 398-418), builds the EIP-712 digest with the owner's nonce and calls the ecrecover precompile with all remaining gas (line 448). It reverts with InvalidPermit() unless the returned address equals the owner named in the call (lines 454-456); an empty or zero answer never equals a non-zero owner. It then bumps the nonce and sets the allowance (lines 459-463). Under EIP-8151 ecrecover returns zero for a signer whose account has real code, so that holder's permit reverts with InvalidPermit(); an EIP-7702 delegation still recovers. approve (lines 186-208) sets the caller's own allowance without a signature. At the block the token is unseeded (seeded() is false; seed, owner-only, sets it, PrismHook.sol lines 355-368), holds its whole 5,000 PRISM supply itself, and has no fee shares, so no other account holds PRISM. The owner, an account without code, can still allocate PRISM to any address before seeding (lines 341-346) or seed the pool, so the path is dormant, not closed. The token's code appeared at block 25,646,918; a later Prism token, 0x793ba759, with other code, the same owner and a seeded pool, appeared at block 25,646,988. The owner's transaction count is 9 from block 25,647,347 to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 389-469).
- Ruled out: a gas amount fixed in the code: permit passes all remaining gas to the precompile (line 448).
- Ruled out: a closed path: a permit correctly signed by a fresh key succeeds in a call at the block, and the owner, an account without code, can still allocate or seed.
- Ruled out: an unused implementation: the address is no proxy and runs its own code; the later Prism token 0x793ba759 runs other code (21,920 bytes) and is its own card if filed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
