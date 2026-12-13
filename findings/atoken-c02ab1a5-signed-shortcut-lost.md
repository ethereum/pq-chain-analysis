---
id: atoken-c02ab1a5-signed-shortcut-lost
format: 2
title: Spark USDS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc02ab1a5eaa8d1b114ef786d9bde108cd4364359'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 216699200
  whose: users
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
  lines:
  - 196
  - 197
  has: _approve(owner, spender, value);
  says: after the signature check permit sets the owner's own allowance
  for:
  - evidence-1
  - what
  - whose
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
  - whose
- id: name
  call: '0xc02ab1a5eaa8d1b114ef786d9bde108cd4364359'
  fn: name()(string)
  is: Spark USDS
  says: the token's on-chain name
  for:
  - what
- id: supply
  call: '0xc02ab1a5eaa8d1b114ef786d9bde108cd4364359'
  fn: totalSupply()(uint256)
  is: '1002533269086241420890475663'
  says: the token has about 1.0 billion units outstanding at the block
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch; approve (IncentivizedERC20.sol:145) stays direct, which fits PQ-19."
  claims: "3237acb1d050e104a19b6a1006e68c64545a26cfff616682f639fb9093e9babf"
related: []
---

## What happens

Spark USDS, a lending deposit token, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175...c6 (Aave v3 code). AToken.permit (lines 175-198) builds an EIP-712 digest over owner, spender, value, the owner's nonce and deadline, requires owner == ecrecover(digest, v, r, s) at line 195, bumps the nonce and calls _approve(owner, spender, value). There is no ERC-1271 or code-size branch, so under EIP-8151 a holder whose account holds real code can never satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve (lines 145-148) calls _approve(_msgSender(), ...) with no signature, so the same allowance stays reachable by a direct call from the holder's account. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: an ERC-1271 or second signature path in permit: none, the only check is line 195 of AToken.sol.
- Ruled out: an unused address: this is the proxy itself; its totalSupply() differs between blocks 26,000,000 and 26,438,999, so it is in use.
- Ruled out: a fixed gas amount: permit uses Solidity's ecrecover with all remaining gas.
- Ruled out: the 207 copies of this code belong to the family; each copy in use is its own row. The parent card's Edel wCOINx token has a different name and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
