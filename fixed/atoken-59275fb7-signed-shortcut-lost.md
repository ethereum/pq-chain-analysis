---
id: atoken-59275fb7-signed-shortcut-lost
format: 2
title: Spark RLUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59275fb72c8004f44ba44432e25082932fd677f1'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 13179643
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
  says: after the check permit sets the owner's own allowance
  for:
  - evidence-1
- id: approve
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  line: 146
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x59275fb72c8004f44ba44432e25082932fd677f1'
  fn: totalSupply()(uint256)
  is: '30000474324297100108478340'
  says: the token has about 30 million units outstanding at the block
  for:
  - what
- id: name
  call: '0x59275fb72c8004f44ba44432e25082932fd677f1'
  fn: name()(string)
  is: Spark RLUSD
  says: the token's on-chain name
  for:
  - what
- id: supply-earlier
  call: '0x59275fb72c8004f44ba44432e25082932fd677f1'
  fn: totalSupply()(uint256)
  at: 26348999
  is: '30001984222795692201015685'
  says: the supply was different 90,000 blocks earlier, so the token is in use
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch; approve (IncentivizedERC20.sol:146) is the direct twin, so PQ-19 fits."
  claims: "ff9695635b8ddcbe58c53ff5e311336d834fa835c51fc3b7c5ca7a1e9e27ca25"
related: []
---

## What happens

Spark RLUSD, a lending deposit token with about 30 million units, counts a permit signature only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175...cc6 (Aave v3 code). AToken.permit builds an EIP-712 digest, requires owner == ecrecover(digest, v, r, s) at line 195 and calls _approve(owner, spender, value). No ERC-1271 or code branch exists, so a holder with real code cannot satisfy it; a 7702 delegation still recovers. IncentivizedERC20.approve calls _approve(_msgSender(), ...) with no signature. Solidity ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is line 195.
- Ruled out: unused copy: this address is the proxy, name() answers and totalSupply() moved between blocks 26,348,999 and 26,438,999.
- Ruled out: fixed gas: ecrecover is Solidity's, all gas forwarded.
- Ruled out: the parent card's facts (Edel wCOINx, supply 32.7 units) belong to another deployment; this one is Spark RLUSD.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
