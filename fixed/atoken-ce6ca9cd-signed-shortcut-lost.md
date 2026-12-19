---
id: atoken-ce6ca9cd-signed-shortcut-lost
format: 2
title: Spark tBTC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce6ca9cdce00a2b0c0d1dac93894f4bd2c960567'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 1319109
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
- id: supply
  call: '0xce6ca9cdce00a2b0c0d1dac93894f4bd2c960567'
  fn: totalSupply()(uint256)
  is: '20591732053705782159'
  says: the token has 20.59 units outstanding at the block
  for:
  - what
  - whose
- id: name
  call: '0xce6ca9cdce00a2b0c0d1dac93894f4bd2c960567'
  fn: name()(string)
  is: Spark tBTC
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (AToken.sol:195) with no ERC-1271 branch; approve (IncentivizedERC20.sol:145) does the same act directly, matching PQ-19."
  claims: "8d80a60bd762383f104be0bae17000249eeefd444e980c534f23589b03e62efc"
related: []
---

## What happens

Spark tBTC, a lending deposit token with 20.59 units, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the Aave v3 AToken implementation 0x6175...9cc6. AToken.permit builds an EIP-712 digest, requires owner == ecrecover(digest, v, r, s) at line 195, then calls _approve(owner, spender, value) at line 197. There is no ERC-1271 or code-size branch, so a holder whose account has real code can never satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve calls _approve(_msgSender(), ...) with no signature. ecrecover forwards all gas, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, line 195 is the only check.
- Ruled out: unused copy: name() answers and totalSupply() is 20.59e18 at the block, so this address is in use.
- Ruled out: differs from the parent card: this proxy runs implementation 0x6175...9cc6, not 0xb0c6...242f, and is Spark tBTC, not Edel wCOINx.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
