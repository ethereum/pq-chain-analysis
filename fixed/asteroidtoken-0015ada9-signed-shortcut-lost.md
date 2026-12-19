---
id: asteroidtoken-0015ada9-signed-shortcut-lost
format: 2
title: Asteroid JPEG holders lose permit approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost if a holder moves to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  name: AsteroidToken
  code: verified
  code_url: https://etherscan.io/address/0x0015ada9b55baca5eb3245657e348b054d5fa14b#code
  copies: 3
  family: 0a0eff87502dd6a7b8d9dc3485b694b3
  upgradeable: 'no'
  admin: '0x627d8c61789bc0cbb7bd076fa493020a3bac4539'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to approve spenders with a direct approve call instead of a signed
  permit.
evidence_level: source
checks:
- id: name
  source: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  file: src/asteroid_token/AsteroidToken.sol
  line: 54
  has: return "Asteroid JPEG";
  says: the token's name is Asteroid JPEG
  for:
  - what
- id: permit-recover
  source: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets an allowance for the caller by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pool
  call: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  fn: pool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pool is set at the block, so trading has not started
  for:
  - what
- id: hook
  call: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  fn: hook()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no hook is set at the block, so nobody can call start yet
  for:
  - what
- id: supply
  call: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the total supply is 10,000 tokens (10^22 smallest units)
  for:
  - what
- id: owner
  call: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  fn: owner()(address)
  is: '0x627d8c61789bc0cbb7bd076fa493020a3bac4539'
  says: the owner at the block
  for:
  - what
- id: owner-bal
  call: '0x0015ada9b55baca5eb3245657e348b054d5fa14b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x627d8c61789bc0cbb7bd076fa493020a3bac4539'
  is: '10000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
- id: owner-code
  code: '0x627d8c61789bc0cbb7bd076fa493020a3bac4539'
  is: delegation
  says: the owner account holds an EIP-7702 delegation, not real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0015ada9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AsteroidToken (Asteroid JPEG): permit reverts unless ECDSA recovers the owner named in the call,
    beside a direct approve, with no ERC-1271 path: PQ-19, INFORMATIONAL. Not launched at the block (pool and hook
    zero); the owner, an EIP-7702-delegated account, holds the whole supply. The token''s infinite allowance to
    Permit2 is Permit2''s own signing path, not judged here. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and compares to owner (ERC20.sol:448,454, no ERC-1271), approve (:186) stays; pool/hook zero, owner holds supply, delegation read at block"
  claims: "21b4f878ea94dbdf69dd86a0f7c744dc8cef89b11d8473c71442f38898ec073a"
related: []
---

## What happens

Asteroid JPEG sets an allowance from a holder's ECDSA-signed permit or a direct approve call. Trading has not started: no pool or hook is set, and the owner holds all 10,000 tokens. A holder whose account takes real code loses the permit; an EIP-7702 delegation, which the owner has, keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0015ada9b55baca5eb3245657e348b054d5fa14b#code) recovers the signer with ECDSA and requires it to be the owner named in the call.
- [approve](https://etherscan.io/address/0x0015ada9b55baca5eb3245657e348b054d5fa14b#code) sets the same allowance for the caller by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (Solady ERC20, lines 389-469) builds the EIP-712 digest of the holder, spender, value, the holder's nonce and the deadline, calls the ecrecover precompile with all remaining gas (line 448) and reverts unless the returned address equals the owner argument (line 454); it then bumps the nonce and stores the allowance. approve (line 186) stores the same allowance for msg.sender with no signature. AsteroidToken (lines 37-41) mints the whole supply of 10,000 tokens to its owner at deployment; transfers mint or move Asteroid NFTs only once a pool is set, which happens through start (lines 60-63), callable only by the hook that the owner sets with setHook (lines 80-82). At the block, pool and hook are zero, the owner holds the whole supply, its permit nonce is 0, and its account holds an EIP-7702 delegation, which EIP-8151 still recovers. A holder whose account takes real code can no longer use permit but keeps approve, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 389-469); it compares the recovered address with the owner argument only.
- Ruled out: a fault with nobody migrating: the recovery forwards all remaining gas (line 448); no fixed gas amount appears on the path.
- Ruled out: a path closed for good: permit has no launch guard, and the owner can set a hook that starts trading (lines 60-63, 80-82).
- Ruled out: Permit2: the token reports an infinite allowance for the Permit2 contract (lines 171-172); Permit2's own signature check is another contract and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
