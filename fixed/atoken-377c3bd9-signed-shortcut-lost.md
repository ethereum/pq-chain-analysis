---
id: atoken-377c3bd9-signed-shortcut-lost
format: 2
title: Spark USDC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x377c3bd93f2a2984e1e7be6a5c22c525ed4a4815'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 1015592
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
  says: after the check permit sets the owner's allowance
  for:
  - evidence-1
- id: approve
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 145
  - 148
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x377c3bd93f2a2984e1e7be6a5c22c525ed4a4815'
  fn: name()(string)
  is: Spark USDC
  says: the token's on-chain name
  for:
  - what
- id: supply
  call: '0x377c3bd93f2a2984e1e7be6a5c22c525ed4a4815'
  fn: totalSupply()(uint256)
  is: '51467896168870'
  says: the token has supply outstanding at the block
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 path; IncentivizedERC20.approve (145-148) is the direct twin, matching PQ-19; no other card."
  claims: "9cc2491482a2a22e78620e9cdd1399a4d0179b6336751ac16817f9c83ee4c4a1"
related: []
---

## What happens

Spark USDC, a lending deposit token, accepts a signed permit only if ecrecover returns the owner named in the call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the Aave v3 AToken implementation 0x6175…. AToken.permit (lines 175-198) builds an EIP-712 digest, requires owner == ecrecover(digest, v, r, s) at line 195, bumps the nonce and calls _approve(owner, spender, value). No ERC-1271 or code-size branch exists, so under EIP-8151 a holder with real code cannot pass line 195; a 7702 delegation still recovers. IncentivizedERC20.approve (lines 145-148) approves from the caller without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is line 195.
- Ruled out: breaks by itself: Solidity ecrecover forwards all gas, no fixed gas.
- Ruled out: unused implementation: this address is the proxy, name() answers and totalSupply() is non-zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
