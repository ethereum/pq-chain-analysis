---
id: atoken-4dedf261-signed-shortcut-lost
format: 2
title: Spark DAI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4dedf26112b3ec8ec46e7e31ea5e123490b05b8b'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 51889361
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
  - 147
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x4dedf26112b3ec8ec46e7e31ea5e123490b05b8b'
  fn: totalSupply()(uint256)
  is: '258459209897692446499327893'
  says: the token has 258 million units outstanding at the block
  for:
  - what
- id: name
  call: '0x4dedf26112b3ec8ec46e7e31ea5e123490b05b8b'
  fn: name()(string)
  is: Spark DAI
  says: the token's on-chain name
  for:
  - what
- id: supply-before
  call: '0x4dedf26112b3ec8ec46e7e31ea5e123490b05b8b'
  fn: totalSupply()(uint256)
  at: 26338999
  is: '288951506140662203665285668'
  says: the supply was different 100,000 blocks earlier, so the token is in use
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch; IncentivizedERC20.approve (145-147) sets the caller's allowance unsigned, matching PQ-19."
  claims: "986b70ce772e03d819d8f662e71a396310981ba61a36bb43d3f4c3735d218519"
related: []
---

## What happens

Spark DAI, a lending deposit token with 258 million units out, lets a holder approve by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175...c6 (Aave v3 code, Spark market). AToken.permit builds an EIP-712 digest over owner, spender, value, nonce and deadline, requires owner == ecrecover(digest, v, r, s) at line 195, bumps the nonce and calls _approve(owner, spender, value). There is no ERC-1271 or code branch, so under EIP-8151 a holder whose account has real code cannot satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve (145-148) calls _approve(_msgSender(), ...) with no signature, so the same allowance stays reachable by a direct call. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is line 195 of AToken.sol.
- Ruled out: unused copy: this address is the proxy itself, initialized and in use: name() answers, supply is 2.58e26 and moved between blocks 26,338,999 and 26,438,999.
- Ruled out: fixed gas: ecrecover is called with all remaining gas.
- Ruled out: the parent card's facts (Edel wCOINx, supply 32.7 units, implementation 0xb0c6...) are not this address's: different name, supply and implementation address, same code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
