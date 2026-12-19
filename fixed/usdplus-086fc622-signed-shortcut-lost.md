---
id: usdplus-086fc622-signed-shortcut-lost
format: 2
title: Dinari stablecoin has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds this token today; if minting starts, holders who move to real code lose only permit
  and keep approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x086fc6228d558a4edb48d733631e440eb16c2e40'
  name: UsdPlus
  project: dinari
  code: verified
  code_url: https://etherscan.io/address/0x1cee112f82f6b67a8ae429a826a5077063b40ae8#code
  proxy_of: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  copies: 2
  family: 76f08e4e25b98c0785585ac72eff441f
  upgradeable: 'yes'
  admin: '0x4181803232280371e02a875f51515be57b215231'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If minting starts, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  file: lib/sbt-contracts/lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  file: lib/sbt-contracts/lib/solady/src/tokens/ERC20.sol
  lines:
  - 357
  - 360
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  file: lib/sbt-contracts/lib/solady/src/tokens/ERC20.sol
  lines:
  - 172
  - 179
  has: mstore(0x00, caller())
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  file: src/UsdPlus.sol
  line: 11
  has: /// @author Dinari (https://github.com/dinaricrypto/usdplus-contracts/blob/main/src/UsdPlus.sol)
  says: the verified source names Dinari as its author
  for:
  - project
- id: set-limits
  source: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  file: src/UsdPlus.sol
  lines:
  - 143
  - 148
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setIssuerLimits sets an issuer's mint and burn limits and is open to the default admin only
  for:
  - evidence-2
  - what
- id: mint-fn
  source: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  file: src/UsdPlus.sol
  lines:
  - 153
  - 156
  has: _useMintingLimits(_msgSender(), value);
  says: mint spends the caller's issuer limit and mints to any address
  for:
  - what
- id: mint-limit
  source: '0x1cee112f82f6b67a8ae429a826a5077063b40ae8'
  file: src/ERC7281/ERC7281Min.sol
  line: 94
  has: if (currentLimit < value) revert ERC7281_LimitExceeded();
  says: a mint above the issuer's current limit reverts
  for:
  - what
- id: token-name
  call: '0x086fc6228d558a4edb48d733631e440eb16c2e40'
  fn: name()(string)
  is: USD+
  says: the token's name is USD+
  for:
  - what
- id: supply
  call: '0x086fc6228d558a4edb48d733631e440eb16c2e40'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x086fc6228d558a4edb48d733631e440eb16c2e40'
  fn: defaultAdmin()(address)
  is: '0x4181803232280371E02a875F51515BE57B215231'
  says: the default admin is 0x4181...5231
  for:
  - evidence-2
  - what
- id: admin-role
  call: '0x086fc6228d558a4edb48d733631e440eb16c2e40'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4181803232280371e02a875f51515be57b215231'
  is: 'true'
  says: 0x4181...5231 holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x4181803232280371e02a875f51515be57b215231'
  is: empty
  says: the default admin is an account with no code
  for:
  - evidence-2
  - what
- id: set-limits-sim
  call: '0x086fc6228d558a4edb48d733631e440eb16c2e40'
  data: '0x6113f83a0000000000000000000000004181803232280371e02a875f51515be57b21523100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x4181803232280371e02a875f51515be57b215231'
  is: 0x
  says: a setIssuerLimits call from the default admin succeeds at the block
  for:
  - evidence-2
  - what
- id: mint-sim
  call: '0x086fc6228d558a4edb48d733631e440eb16c2e40'
  from: '0x4181803232280371e02a875f51515be57b215231'
  reverts_with: '0x9a047dc9'
  says: 'a mint from the admin reverts with ERC7281_LimitExceeded: no limit is set for it yet'
  data: '0x40c10f190000000000000000000000004181803232280371e02a875f51515be57b2152310000000000000000000000000000000000000000000000000000000000000001'
  for:
  - what
- id: restrictor-mint
  call: '0x44fe4c3a9c0c271a85bd3b48a6788e0df9bfdfd8'
  is: 0x
  says: the transfer restrictor lets a mint to the admin through
  data: '0x53c033c200000000000000000000000000000000000000000000000000000000000000000000000000000000000000004181803232280371e02a875f51515be57b215231'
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
- who: r-086fc622, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dinari USD+ (UsdPlus) behind ERC1967 proxy 0x086fc622, implementation 0x1cee112f. permit (Solady
    ERC20) calls ecrecover with all gas and reverts with InvalidPermit unless the result is the owner; no ERC-1271
    branch. approve sets the caller''s allowance with no signature. Dormant at block 26,438,999: totalSupply is
    0. DEFAULT_ADMIN_ROLE holder 0x4181...5231, an account with no code, can call setIssuerLimits (a simulated call
    from it succeeds), and an issuer with a limit can then mint. INFORMATIONAL migration notice, PQ-19 signed-shortcut-lost:
    holders whose accounts take real code would lose permit and keep approve. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20 permit/approve source confirms PQ-19; pinned checks establish zero supply and a live admin able to enable minting; no duplicate is listed."
  claims: "c74094c3608b715889b0106ce74a712ca8a178083f7727393f7da57e0774333a"
related: []
---

## What happens

This USD+ token has no supply at the block, so nobody holds it; its admin can start minting by giving an issuer a limit. Holders whose accounts then take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x1cee112f82f6b67a8ae429a826a5077063b40ae8#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [setIssuerLimits](https://etherscan.io/address/0x1cee112f82f6b67a8ae429a826a5077063b40ae8#code) is open to the default admin, an account with no code; totalSupply is 0.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy running UsdPlus (Dinari). permit comes from Solady's ERC20 (lines 303-371): it checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ecrecover with all remaining gas (line 351) and reverts with InvalidPermit unless the returned address equals owner (line 357). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the comparison reads the digest instead and permit reverts. There is no ERC-1271 branch. approve (lines 172-185) stores the allowance of caller() with no signature. State at the block: totalSupply is 0. mint (UsdPlus lines 153-156) spends the caller's issuer limit; the owner's limit is 0 and a mint from it reverts with ERC7281_LimitExceeded. setIssuerLimits (lines 143-148) is restricted to DEFAULT_ADMIN_ROLE, held by 0x4181803232280371e02a875f51515be57b215231 (owner() returns defaultAdmin()), an account with no code; a simulated call from it succeeds, and the transfer restrictor lets a mint to it through.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (Solady ERC20 lines 303-371).
- Ruled out: a rated issue: ecrecover is called with all remaining gas, and a permit is spent when submitted, so no other party holds a signature the token checks later.
- Ruled out: a closed path: the default admin can set an issuer limit, and that issuer can mint.
- Ruled out: an unused implementation: this address is the proxy, it is initialized (owner() is set), and its state is read through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
