---
id: atoken-12b54025-signed-shortcut-lost
format: 2
title: Spark wstETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12b54025c112aa61face2cdb7118740875a566e9'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 2752134014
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
- id: supply
  call: '0x12b54025c112aa61face2cdb7118740875a566e9'
  fn: totalSupply()(uint256)
  is: '1226513094310990901551553'
  says: the token has about 1.2 million units outstanding at the block
  for:
  - what
- id: supply-before
  call: '0x12b54025c112aa61face2cdb7118740875a566e9'
  at: 26000000
  fn: totalSupply()(uint256)
  is: '1064190228404288470597735'
  says: the supply was different at block 26,000,000, so the token is in use
  for:
  - notes
- id: held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x12b54025c112aa61face2cdb7118740875a566e9'
  is: '1226510198226440295534004'
  says: the token holds about 1.2 million wstETH, the deposits it is backed by
  for:
  - what
  - whose
- id: name
  call: '0x12b54025c112aa61face2cdb7118740875a566e9'
  fn: name()(string)
  is: Spark wstETH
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (AToken.sol:195) with no ERC-1271 path, and approve (IncentivizedERC20.sol:145) stays open by direct call, matching PQ-19."
  claims: "45c55785b6b256815470e4161b54912817e7d95bc65b2198f8f271faab5623ff"
related: []
---

## What happens

Spark wstETH, a lending deposit token with about 1.2 million wstETH held, accepts a signed permit only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6 (Aave v3 code, verified). AToken.permit builds an EIP-712 digest over owner, spender, value, the owner's nonce and deadline and requires owner == ecrecover(digest, v, r, s) at line 195, then bumps the nonce and calls _approve(owner, spender, value). There is no ERC-1271 or code-size branch, so a holder whose account holds real code can never satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve calls _approve(_msgSender(), ...) with no signature. ecrecover is the Solidity builtin, forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is line 195.
- Ruled out: unused copy: totalSupply moved from 1,064,190e18 at block 26,000,000 to 1,226,513e18 at the pinned block, so this address is in use.
- Ruled out: fixed-gas recovery: the builtin ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: the parent card's token (Edel wCOINx) is a different deployment with another implementation; none of its state is used here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
