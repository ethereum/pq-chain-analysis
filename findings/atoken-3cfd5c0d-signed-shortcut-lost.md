---
id: atoken-3cfd5c0d-signed-shortcut-lost
format: 2
title: Spark weETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cfd5c0d4acaa8faee335842e4f31159fc76b008'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 56837340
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
  says: after the check permit sets the owner's allowance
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
  call: '0x3cfd5c0d4acaa8faee335842e4f31159fc76b008'
  fn: name()(string)
  is: Spark weETH
  says: the token's on-chain name
  for:
  - what
- id: supply-then
  call: '0x3cfd5c0d4acaa8faee335842e4f31159fc76b008'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '63032625972868712210840'
  says: supply at block 25,000,000
  for:
  - what
- id: supply-now
  call: '0x3cfd5c0d4acaa8faee335842e4f31159fc76b008'
  fn: totalSupply()(uint256)
  is: '28435508049632969942048'
  says: supply at the pinned block differs, so the token moved and is in use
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner==ecrecover with no ERC-1271 branch (grep found none); approve at IncentivizedERC20.sol:145 stays open, which fits PQ-19."
  claims: "d285d053ec0500950a0003375371de51e7eb451e17d051aece687a188fbbbfa1"
related: []
---

## What happens

Spark weETH, a lending deposit token, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175...9cc6 (Aave v3 code). AToken.permit (lines 175-198) builds an EIP-712 digest, requires owner == ecrecover(digest, v, r, s) at line 195, then calls _approve(owner, spender, value). No ERC-1271 or code-size branch exists, so a holder whose account holds real code cannot satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve (lines 145-146) calls _approve(_msgSender(), ...) with no signature. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating. The token is in use: totalSupply differs between blocks 25,000,000 and 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is line 195.
- Ruled out: fixed gas: ecrecover is Solidity's, with all remaining gas.
- Ruled out: unused address: this is the proxy itself, totalSupply is nonzero and changed between the two blocks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
