---
id: sovabtc-070ec152-signed-shortcut-lost
format: 2
title: SovaBTC has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds it at the block; if minting starts, holders moving to real code lose only permit, not
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  name: SovaBTC
  code: verified
  code_url: https://etherscan.io/address/0x070ec152b3ab4c192b9957fd3bcf630128a253fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76f2dad4741cb0f4c8c56361d8cf5e05bc01bf28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If minting starts, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 457
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 206
  has: mstore(0x00, caller())
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-fn
  source: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  file: src/token/SovaBtc.sol
  lines:
  - 97
  - 102
  has: function mint(address to, uint256 amount) external onlyRoles(MINT_ROLE) {
  says: mint is open to accounts holding MINT_ROLE
  for:
  - evidence-2
  - what
- id: token-name
  call: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  fn: name()(string)
  is: Sova Bitcoin V1
  says: the token's name is Sova Bitcoin V1
  for:
  - what
- id: supply
  call: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  fn: owner()(address)
  is: '0x76F2DAD4741CB0f4C8C56361d8cF5E05Bc01Bf28'
  says: the owner is 0x76f2...bf28
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x76f2dad4741cb0f4c8c56361d8cf5e05bc01bf28'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-roles
  call: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  fn: rolesOf(address)(uint256)
  args:
  - '0x76f2dad4741cb0f4c8c56361d8cf5e05bc01bf28'
  is: '3'
  says: the owner holds role bits 1 and 2, the mint and burn roles
  for:
  - evidence-2
  - what
- id: mint-sim
  call: '0x070ec152b3ab4c192b9957fd3bcf630128a253fe'
  from: '0x76f2dad4741cb0f4c8c56361d8cf5e05bc01bf28'
  data: '0x40c10f1900000000000000000000000076f2dad4741cb0f4c8c56361d8cf5e05bc01bf280000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a mint of 1 unit from the owner succeeds at the block
  for:
  - evidence-2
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
- who: r-070ec152, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SovaBTC (0x070ec152): Solady ERC20 with OwnableRoles, not a proxy. permit calls ecrecover with
    all remaining gas and reverts with InvalidPermit unless the recovered address equals the owner named in the
    call. It has no ERC-1271 branch. approve sets the caller''s allowance with no signature, so holders keep the
    same act by a direct call. State at block 26438999: totalSupply is 0, so the token is dormant. owner() is 0x76f2...bf28,
    an account with no code; rolesOf(owner) is 3, so it holds the mint and burn roles, and a call minting 1 unit
    from the owner succeeds at the block. Rated INFORMATIONAL PQ-19 signed-shortcut-lost, a dormant migration notice;
    whose is null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20 permit and approve confirm PQ-19; pinned checks establish zero supply, a codeless owner with mint authority, and successful mint simulation; no duplicate is listed."
  claims: "44c4095bddf20ba1873cdaef477fab4ad9f36b8fe69eb78bb4205c20cfcac81e"
related: []
---

## What happens

This SovaBTC token has no supply at the block; its owner, an account with no code, holds the mint role and can start minting. Holders whose accounts then take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x070ec152b3ab4c192b9957fd3bcf630128a253fe#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [mint](https://etherscan.io/address/0x070ec152b3ab4c192b9957fd3bcf630128a253fe#code) needs the mint role, which the owner holds; totalSupply is 0.

## Reviewer notes

### Mechanism

SovaBTC (src/token/SovaBtc.sol) is Solady's ERC20 with OwnableRoles. permit (Solady ERC20 lines 389-469) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ecrecover with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (lines 454-457). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the comparison reads the digest instead of an address and permit reverts. There is no ERC-1271 branch. approve (lines 186-206) stores the allowance of caller() with no signature, so a holder with real code keeps the same act by a direct call. State at the block: totalSupply is 0. mint (SovaBtc lines 97-102) is open to accounts with MINT_ROLE (role bit 1); rolesOf(owner) is 3, so the owner holds the mint and burn roles, and a mint of 1 unit from the owner succeeds in a call at the block. The owner 0x76f2...bf28 has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (Solady ERC20 lines 389-469).
- Ruled out: a rated issue: ecrecover is called with all remaining gas, and a permit is spent when submitted, so no other party holds a signature the token checks later.
- Ruled out: a closed path: the owner holds the mint role and a mint from it succeeds at the block.
- Ruled out: a proxy or implementation: the address is not a proxy and runs its own code with its owner set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
