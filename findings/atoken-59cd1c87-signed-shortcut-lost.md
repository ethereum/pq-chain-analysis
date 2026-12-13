---
id: atoken-59cd1c87-signed-shortcut-lost
format: 2
title: Spark WETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 109359123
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
  - whose
- id: supply
  call: '0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db'
  fn: totalSupply()(uint256)
  is: '521128657619064583491990'
  says: the token has over 521,000 units outstanding at the block
  for:
  - what
- id: name
  call: '0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db'
  fn: name()(string)
  is: Spark WETH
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch; approve (IncentivizedERC20.sol:146) is the direct path, matching PQ-19."
  claims: "e4d2e20ebd67e693019d0a8cea27f70c81fd74e938771b29b75b3a985a393810"
related: []
---

## What happens

Spark WETH, a lending deposit token with over 521,000 units out, accepts a signed permit only if the recovered address is the holder. A holder whose account takes real code loses permit; direct approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the Aave v3 AToken implementation. permit (AToken.sol 175-198) builds an EIP-712 digest and requires owner == ecrecover(digest, v, r, s) at line 195, then bumps the nonce and calls _approve(owner, spender, value). There is no ERC-1271 or code-size branch, so under EIP-8151 a holder with real code cannot satisfy line 195; a 7702 delegation still recovers. approve (IncentivizedERC20.sol 146) calls _approve(_msgSender(), ...) with no signature. ecrecover is Solidity's, forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is line 195.
- Ruled out: fixed gas to ecrecover: Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: unused implementation: this is the proxy itself and name() and totalSupply() answer at the block.
- Ruled out: the other copies of this code: each copy in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
