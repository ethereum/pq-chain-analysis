---
id: erc721pool-d4205d38-signed-shortcut-lost
format: 2
title: Pawn Bots Pool token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  name: ERC721Pool
  project: hifi
  code: verified
  code_url: https://etherscan.io/address/0xd4205d38f3ac469b4ff4e7b94407f3488a312691#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit
  source: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  file: contracts/ERC-721/ERC20Wnft.sol
  lines:
  - 131
  - 135
  has: recoveredAddress != owner
  says: permit recovers the signer with ecrecover and sets the allowance only when it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  file: contracts/ERC-721/ERC20Wnft.sol
  lines:
  - 87
  - 90
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: name
  call: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  fn: name()(string)
  is: Pawn Bots Pool
  says: the pool is initialized with the name Pawn Bots Pool
  for:
  - what
- id: symbol
  call: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  fn: symbol()(string)
  is: BOTSp
  says: the pool token's symbol is BOTSp
  for:
  - what
- id: asset
  call: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  fn: asset()(address)
  is: '0x28f0521c77923f107e29a5502a5a1152517f9000'
  says: the pool wraps the NFT collection at 0x28f0521c
  for:
  - what
- id: asset-name
  call: '0x28f0521c77923f107e29a5502a5a1152517f9000'
  fn: name()(string)
  is: Pawn Bots
  says: the wrapped collection is Pawn Bots
  for:
  - what
- id: registered
  call: '0x0947568b27e7662aa3516e571cd3ba033729533b'
  fn: getPool(address)(address)
  args:
  - '0x28f0521c77923f107e29a5502a5a1152517f9000'
  is: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  says: the pool's factory registers this address as the pool for the collection, so it is in use on its own
  for:
  - notes
- id: supply
  call: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens exist at the block
  for:
  - what
- id: holdings
  call: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  fn: holdingsLength()(uint256)
  is: 0
  says: the pool holds no NFT at the block
  for:
  - what
- id: nft-bal
  call: '0x28f0521c77923f107e29a5502a5a1152517f9000'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  is: 0
  says: the collection records no NFT held by the pool
  for:
  - what
- id: no-freeze
  selector: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  fn: poolFrozen()(bool)
  absent: true
  says: the pool's code holds no freeze selector, so no guard pauses deposits
  for:
  - notes
- id: wws
  source: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  file: contracts/ERC-721/ERC721Pool.sol
  lines:
  - 80
  - 88
  has: permitInternal(ids.length * 10**18, deadline, signature);
  says: 'a second signed way: withdrawWithSignature runs the same permit for its caller before withdrawing'
  for:
  - evidence-3
- id: withdraw
  source: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  file: contracts/ERC-721/ERC721Pool.sol
  lines:
  - 60
  - 68
  has: _burn(msg.sender, ids.length * 10**18);
  says: withdraw burns the caller's pool tokens with no signature
  for:
  - evidence-3
- id: wws-signer
  source: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  file: contracts/ERC-721/ERC20Wnft.sol
  line: 169
  has: permit(msg.sender, address(this), amount, deadline, v, r, s);
  says: the signed withdraw's permit must recover the caller itself
  for:
  - notes
- id: team
  source: '0xd4205d38f3ac469b4ff4e7b94407f3488a312691'
  file: contracts/ERC-721/ERC721Pool.sol
  line: 11
  has: '@author Hifi'
  says: the verified source names Hifi as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d4205d38, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pawn Bots Pool (ERC721Pool, Hifi): an initialized, empty pool token wrapping Pawn Bots NFTs, factory-registered
    via getPool for the collection. Kept as PQ-19 INFORMATIONAL migration notice: permit recovers the signer with
    ecrecover (ERC20Wnft.sol 131-135) and reverts unless it equals the owner, with no ERC-1271 fallback in code,
    so a holder whose account takes real code loses permit, while direct approve and withdraw stay open, so nothing
    locks — impact liveness, value.usd 0. Fix: tell holders permit stops once their account takes real code; a direct
    approve call keeps working. No corrections: the author and the refuter agreed on every field, and verify_card
    (another model, from --prepare) accepted; the study''s LOW rating is re-rated to INFORMATIONAL by the migration-notice
    rubric.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit recovers with ecrecover and no 1271 fallback, approve and withdraw stay open, the pool is empty and factory-registered, project rests on the @author Hifi source line."
  claims: "886614a2974edc439d6eeb0176c5280a6f68a9b5c72c87181b6c3d40eb8a9ad1"
related: []
---

## What happens

Pawn Bots Pool wraps Pawn Bots NFTs into BOTSp tokens; a holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool is empty at this date.

## Evidence

- [permit](https://etherscan.io/address/0xd4205d38f3ac469b4ff4e7b94407f3488a312691#code) recovers the signer with ecrecover and reverts unless it equals the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xd4205d38f3ac469b4ff4e7b94407f3488a312691#code) sets the caller's allowance directly, with no signature.
- [withdrawWithSignature](https://etherscan.io/address/0xd4205d38f3ac469b4ff4e7b94407f3488a312691#code) runs permit for its caller, then withdraw; withdraw alone needs no signature.

## Reviewer notes

### Mechanism

ERC721Pool (Hifi) inherits ERC20Wnft. permit (ERC20Wnft.sol lines 112-136) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (line 131) and reverts unless it equals the owner argument (line 132), then sets the allowance. Under EIP-8151 an owner whose account takes real code recovers nothing, so permit reverts for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 87-90) sets the caller's own allowance without a signature, so the same act stays open. withdrawWithSignature (ERC721Pool.sol lines 80-88) calls permitInternal (ERC20Wnft.sol lines 153-171): with a non-empty signature it runs permit for the caller, with the pool itself as spender, then withdraw; withdraw (lines 60-77) burns the caller's tokens with no signature, and an empty signature skips the permit, so each signed way sits beside a direct one and nothing locks. The address is not a clone implementation: each pool is a full deployment whose constructor fixes the factory, and this one is initialized (name, symbol and asset set) and is its factory's registered pool for the Pawn Bots collection. At the block it holds no NFT and its pool token supply is 0, and this version has no pause or freeze, so deposit is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: permit uses Solidity's ecrecover, which forwards all gas.
- Ruled out: an unused implementation behind clones: the pool is initialized, and its factory's getPool for the collection returns this address.
- Ruled out: a closed path: the runtime code holds no poolFrozen selector, no other guard stands before approve or deposit, and initialize has already run (name and asset set).
- Ruled out: a real transaction already failing under the change: no replays or recoveries are recorded for this address, and its pool token supply is 0 at the block.
- Ruled out: a second card for this code version: none exists; the registry's ERC721Pool card for the same pattern runs a larger, later version, and the header facts count this address as its version's only copy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
