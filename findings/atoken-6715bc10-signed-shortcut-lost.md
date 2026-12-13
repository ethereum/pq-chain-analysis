---
id: atoken-6715bc10-signed-shortcut-lost
format: 2
title: Spark sUSDS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6715bc100a183cc65502f05845b589c1919ca3d3'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 3325920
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
- id: approve
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 145
  - 147
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x6715bc100a183cc65502f05845b589c1919ca3d3'
  fn: name()(string)
  is: Spark sUSDS
  says: the token's on-chain name
  for:
  - what
- id: supply
  call: '0x6715bc100a183cc65502f05845b589c1919ca3d3'
  fn: totalSupply()(uint256)
  is: '2978342366278326108562774'
  says: the token has about 2.98 million units outstanding at the block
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch, and IncentivizedERC20.approve (line 146) keeps the direct path, matching PQ-19."
  claims: "2810241e7054dff6ace79a8ba90717e9aadcbad91fde4afa3394c88ded0aafc0"
related: []
---

## What happens

Spark sUSDS, a lending deposit token, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175…9cc6 (Aave v3 code, a different implementation address from the parent card's). AToken.permit (lines 186-198) builds an EIP-712 digest, requires owner == ecrecover(digest, v, r, s) at line 195, bumps the nonce and calls _approve(owner, spender, value). There is no ERC-1271 or code-size branch, so under EIP-8151 a holder whose account has real code cannot satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve (line 146) calls _approve(_msgSender(), ...) without a signature. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is line 195.
- Ruled out: fixed gas: ecrecover is Solidity's, with all remaining gas.
- Ruled out: who can upgrade the proxy was not read (its admin is immutable in the proxy); the card does not state upgradeability.
- Ruled out: this address's own use in the last 90 days was not read; it shows supply unchanged between block 26,300,000 and the pinned block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
