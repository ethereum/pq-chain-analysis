---
id: curvetwocryptooptimized-de73e407-signed-shortcut-lost
format: 2
title: Curve rev USD3 pool permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves the approving account to real code loses only the gasless permit; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use a direct approve call instead of permit once the approving account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  file: CurveTwocryptoOptimized.vy
  line: 1478
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  file: CurveTwocryptoOptimized.vy
  line: 1463
  has: assert _owner != empty(address)
  says: the owner cannot be the zero address, so a recovery that comes back empty fails the assert
  for:
  - what
- id: approve
  source: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  file: CurveTwocryptoOptimized.vy
  line: 1433
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  has: '0x602061024060806101c060015afa'
  says: 'the deployed code''s signature-precompile call ends PUSH1 0x01, GAS, STATICCALL: the remaining gas, not
    a fixed amount'
  for:
  - evidence-2
  - justification
  - what
- id: author
  source: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: tokenname
  call: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  fn: name()(string)
  is: rev USD3
  says: the pool's LP token is named rev USD3 at the block
  for:
  - what
- id: coin0
  call: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  fn: coins(uint256)(address)
  args:
  - '0'
  is: '0x0d86883faf4ffd7aeb116390af37746f45b6f378'
  says: the pool's first coin at the block
  for:
  - notes
- id: coin1
  call: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  fn: coins(uint256)(address)
  args:
  - '1'
  is: '0x78da5799cf427fee11e9996982f4150ece7a99a7'
  says: the pool's second coin at the block
  for:
  - notes
- id: bal0
  call: '0x0d86883faf4ffd7aeb116390af37746f45b6f378'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  is: 0
  says: the pool holds none of its first coin
  for:
  - what
- id: bal1
  call: '0x78da5799cf427fee11e9996982f4150ece7a99a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  is: 0
  says: the pool holds none of its second coin
  for:
  - what
- id: supply
  call: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens exist at the block
  for:
  - what
- id: noproxy
  storage: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot is set at the block
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de73e407, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve rev USD3 pool (Vyper 0.3.10, standalone, no copies): EIP-2612
    permit recovers with ecrecover and requires equality with the named owner (source line 1478), so a holder whose
    account takes real code loses permit while direct approve (lines 1433 and 1362) keeps working; the single precompile
    call passes the remaining GAS (no fixed constant), so nothing fails by itself; the pool is initialized but empty
    at block 26438999 (totalSupply 0, both coin balances 0); migration notice, INFORMATIONAL PQ-19. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit (source lines 1438-1482) asserts ecrecover(digest, _v, _r, _s) == _owner (line 1478) with the owner guarded non-zero (line 1463), approve (line 1433) sets the caller's allowance through _approve with no signature, and the deployed code's single precompile call ends PUSH1 0x01, GAS, STATICCALL (0x602061024060806101c060015afa present in the 20,218 runtime bytes), so nothing fails on a fixed gas amount; the pool is initialized (name rev USD3, both coins set) but empty at block 26,438,999 (totalSupply 0, both coin balances 0) and is not a proxy (EIP-1967 slot empty); Curve.Fi is named in the verified source. PQ-19 fits (a signed permit lost for an account whose code arrives, beside a direct approve that keeps working), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "28206a747ccdbbe31ba0277416490fdf3ffba4d1897941d19733328f2ef72b1c"
related: []
---

## What happens

The rev USD3 pool's LP token lets a holder grant an allowance by an ECDSA permit signature or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps it working. At this block the pool holds no coins and no LP tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd#code) requires the ECDSA signer to equal the owner; approve sets the caller's allowance with no signature.
- [The deployed code](https://etherscan.io/address/0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd#code) hands the signature check the remaining gas, so nothing fails before an owner's account takes real code.

## Reviewer notes

### Mechanism

permit (lines 1438-1482) builds the EIP-2612 digest from the pool's domain separator and the holder's nonce, asserts ecrecover(digest, _v, _r, _s) == _owner (line 1478), bumps the nonce (line 1480) and sets allowance[_owner][_spender] through _approve (line 1481). approve (lines 1424-1434) sets the same allowance for msg.sender with no signature (line 1433). The deployed code holds one call to the signature precompile: at byte offset 6230 of the 20,218-byte runtime code it ends PUSH1 0x01, GAS, STATICCALL (Vyper pushes the operands in reverse, so 0x01 is the precompile address and GAS is the gas operand), passes the digest, v, r and s from memory 0x01c0, and takes 32 bytes back at 0x0240; the next instructions compare that word with the owner named in the call and jump to the revert on a mismatch. Under EIP-8151 a recovery returns nothing when the recovered account holds real code, so permit reverts for such an owner (the owner cannot be the zero address: line 1463); an account holding an EIP-7702 delegation still recovers, and approve never recovers. At block 26,438,999 the pool is initialized (name rev USD3, both coins set) and empty: totalSupply 0 and both coin balances 0; the study's 90-day read holds one call to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the deployed code's only call to the signature precompile ends PUSH1 0x01, GAS, STATICCALL at byte offset 6230, and that byte sequence occurs once in the 20,218-byte runtime code, so the recovery is handed the remaining gas, not a constant; the dossier lists no replay of a transaction of this pool.
- Ruled out: An ERC-1271 path for owners with code: the verified source has no isValidSignature anywhere; permit compares only ecrecover with _owner (line 1478).
- Ruled out: A signature rechecked after another party relied on it: permit checks the signature in the same call that sets the allowance (lines 1478-1481); nobody holds it first.
- Ruled out: An unused implementation or another address's code: the pool is initialized (name rev USD3 and both coins are set at the block), the study's family for this code holds this address alone, and the study's 90-day read holds one call to it.
- Ruled out: A second signed path: the source's only ecrecover is permit's; the pool's other external calls forward gas to its math helper and its coins (immutables), not to the precompile.
- Ruled out: A closed path: the pool holds nothing today, but its code is live and anyone can add liquidity, so the signed path stays open and the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
