---
id: atoken-779224df-signed-shortcut-lost
format: 2
title: Spark PYUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x779224df1c756b4edd899854f32a53e8c2b2ce5d'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 60344055
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/AToken.sol
  line: 195
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit accepts a signature only when ecrecover returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/AToken.sol
  line: 197
  has: _approve(owner, spender, value);
  says: after the signature check permit sets the owner's own allowance
  for:
  - evidence-1
- id: approve
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 145
  - 146
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x779224df1c756b4edd899854f32a53e8c2b2ce5d'
  fn: name()(string)
  is: Spark PYUSD
  says: the token's on-chain name
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover(...) and :197 sets the allowance; IncentivizedERC20.approve (145-146) is the direct path; no ERC-1271 branch in source."
  claims: "25555aaa3bd62c08c8e392200dc48b30256e867c3d86218d202d940248783f3f"
related: []
---

## What happens

Spark PYUSD, a lending deposit token, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175...a6cc6 (Aave v3 code). AToken.permit builds an EIP-712 digest, requires owner == ecrecover(digest, v, r, s) at line 195, then calls _approve(owner, spender, value) at line 197. There is no ERC-1271 or code-size branch, so under EIP-8151 a holder with real code cannot satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve (line 145-146) calls _approve(_msgSender(), ...) without a signature. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: an ERC-1271 or second signature path in permit: the only check is line 195 of AToken.sol.
- Ruled out: a fixed gas amount for the recovery: it is Solidity's ecrecover with all gas, so no PQ-14 issue.
- Ruled out: the parent card's Edel wCOINx token: this address is a different deployment (name Spark PYUSD), with its own implementation; its state is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
