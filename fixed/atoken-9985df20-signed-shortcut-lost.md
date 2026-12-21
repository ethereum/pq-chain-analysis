---
id: atoken-9985df20-signed-shortcut-lost
format: 2
title: Spark rETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9985df20d7e9103ecbceb16a84956434b6f06ae8'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 7236258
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
  - whose
- id: approve
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  line: 146
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9985df20d7e9103ecbceb16a84956434b6f06ae8'
  fn: totalSupply()(uint256)
  is: '3411053059372546588136'
  says: the token has 3,411 units outstanding at the block
  for:
  - what
  - whose
- id: name
  call: '0x9985df20d7e9103ecbceb16a84956434b6f06ae8'
  fn: name()(string)
  is: Spark rETH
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (AToken.sol:195) with no ERC-1271 path, while approve (IncentivizedERC20.sol:146) sets the caller's allowance directly: PQ-19 fits."
  claims: "65ffe3d343c36d4f847055c700328b69773fc21c3434891d129e54f91bc2d7c8"
related: []
---

## What happens

Spark rETH, a lending deposit token with 3,411 units, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the Aave v3 AToken implementation. AToken.permit (AToken.sol line 175 on) requires owner == ecrecover(digest, v, r, s) at line 195, then calls _approve(owner, spender, value). There is no ERC-1271 or code-size branch, so a holder whose account holds real code can never satisfy it; a 7702 delegation still recovers. IncentivizedERC20.approve (line 146) approves for the caller without a signature. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: an ERC-1271 or second signature path in permit: none, the only check is line 195.
- Ruled out: breaks by itself: ecrecover is Solidity's, with all remaining gas, no fixed gas.
- Ruled out: not in use: this address is the proxy itself, name() and totalSupply() answer, and it holds rETH.
- Ruled out: the parent card's token (Edel wCOINx) is another deployment; only the code is shared.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
