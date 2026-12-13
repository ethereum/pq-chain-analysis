---
id: lptoken-02b7f636-signed-shortcut-lost
format: 2
title: USDT-LP holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  name: LPToken
  code: verified
  code_url: https://etherscan.io/address/0x02b7f636b78b0cd4818590e988b39a10f9a7fc22#code
  copies: 20
  family: 78a0b0a095c377c6aed56e405a794106
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for any holder account that moves to real code; an EIP-7702 delegation keeps
  permit.
evidence_level: source
checks:
- id: symbol
  call: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  fn: name()(string)
  is: USDT-LP
  says: the token's name is USDT-LP
  for:
  - what
- id: permit-eq
  source: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  file: LPToken.sol
  lines:
  - 1858
  - 1859
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  file: LPToken.sol
  line: 1272
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  file: LPToken.sol
  lines:
  - 284
  - 287
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: minter
  call: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  fn: stargate()(address)
  is: '0xaa5b75d4fcdc9942a468b15142920b8b4f6d1815'
  says: the only address that can mint and burn this token is the pool 0xaa5b…
  for:
  - what
- id: pool-lp
  call: '0xaa5b75d4fcdc9942a468b15142920b8b4f6d1815'
  fn: lpToken()(address)
  is: '0x02b7f636b78b0cd4818590e988b39a10f9a7fc22'
  says: the pool that mints this token names it its LP token
  for:
  - what
- id: pool-tvl
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa5b75d4fcdc9942a468b15142920b8b4f6d1815'
  is: '0'
  says: the pool holds no USDT at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02b7f636, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDT-LP (Stargate-style LPToken): permit accepts only the holder''s ECDSA signature, approve stays
    open; INFORMATIONAL PQ-19, candidate with an open question on whether its pool 0xaa5b still takes deposits (no
    supply, pool holds no USDT). Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA (ecrecover, LPToken.sol 1272) and requires the owner (1858-1859); approve needs no signature (284-287)"
  claims: "6a5a87a55a155985f78ae14dd89d8f52f07eb7328ab37cd3768e0a4e679960ca"
related: []
---

## What happens

This pool share token (USDT-LP) lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. At the block no tokens exist and its pool holds no USDT.

## Evidence

- [permit](https://etherscan.io/address/0x02b7f636b78b0cd4818590e988b39a10f9a7fc22#code) recovers the ECDSA signer and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 1843-1863 of the verified file) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (which calls ecrecover, line 1272) and requires signer == owner before _approve. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permits revert; a delegated EIP-7702 account still recovers. approve (lines 284-287) sets the caller's allowance with no signature, so the same act stays open. Tokens are minted and burned only by the immutable stargate address, the pool 0xaa5b75d4fcdc9942a468b15142920b8b4f6d1815, whose lpToken() is this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none, only ECDSA.recover and an equality check (lines 1858-1859).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the ecrecover builtin, which forwards the gas it needs.
- Ruled out: use at the block: totalSupply is 0 and the pool's tvl() and USDT balance are 0, so no holder can lose anything today; the dossier shows no calls in the 90 days before the block. The card states this dormancy.
- Ruled out: the main Stargate USDT pool 0x933597a323eb81cae705c5bc29985172fd5a3973 uses another LP token (0x17bbc9bd51a52aaf4d2cc6652630daf4fdb358f7); other copies of this code are not this card.

### Questions

- Does the pool 0xaa5b75d4fcdc9942a468b15142920b8b4f6d1815 (status() returns 1, tvl 0) still accept deposits that would mint this token, or is it retired? Its source was not in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
