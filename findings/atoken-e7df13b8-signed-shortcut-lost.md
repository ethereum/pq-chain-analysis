---
id: atoken-e7df13b8-signed-shortcut-lost
format: 2
title: Spark USDT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7df13b8e3d6740fe17cbe928c7334243d86c92f'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 17436148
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
  call: '0xe7df13b8e3d6740fe17cbe928c7334243d86c92f'
  fn: totalSupply()(uint256)
  is: '363436039774682'
  says: the token's supply at the block
  for:
  - what
  - whose
- id: supply-before
  call: '0xe7df13b8e3d6740fe17cbe928c7334243d86c92f'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '317516442153793'
  says: the supply was different at an earlier block, so the token is in use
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch, while IncentivizedERC20.approve (line 146) stays open by direct call, matching PQ-19."
  claims: "08aaf42971eb950fa444a97ca0064092cf7deb67849a94ad8756804dd21dec4f"
related: []
---

## What happens

Spark USDT, a lending deposit token with a live supply, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the Aave v3 AToken implementation 0x6175...9cc6. AToken.permit builds an EIP-712 digest and requires owner == ecrecover(digest, v, r, s) at line 195, then calls _approve(owner, spender, value). There is no ERC-1271 or code-size branch, so a holder whose account holds real code can never satisfy it; a 7702 delegation still recovers. IncentivizedERC20.approve calls _approve(_msgSender(), ...) with no signature, so the same allowance stays reachable by a direct call. Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: breaks by itself: ecrecover is Solidity's, with all remaining gas, no fixed gas.
- Ruled out: an ERC-1271 or second signature path in permit: none, line 195 is the only check.
- Ruled out: the 207 copies of this code and the family's value belong to other addresses; this one is the proxy itself, initialized, with its own name and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
