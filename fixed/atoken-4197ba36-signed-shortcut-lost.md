---
id: atoken-4197ba36-signed-shortcut-lost
format: 2
title: Spark WBTC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4197ba364ae6698015ae5c1468f54087602715b2'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 130173558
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
- id: impl
  storage: '0x4197ba364ae6698015ae5c1468f54087602715b2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  says: the proxy runs the verified AToken implementation
  for:
  - evidence-1
- id: supply
  call: '0x4197ba364ae6698015ae5c1468f54087602715b2'
  fn: totalSupply()(uint256)
  is: '202889776504'
  says: the token's supply at the block, 8 decimals
  for:
  - what
  - whose
- id: supply-earlier
  call: '0x4197ba364ae6698015ae5c1468f54087602715b2'
  fn: totalSupply()(uint256)
  is: '223299922202'
  at: 26300000
  says: the supply was different earlier, so the market is in use
  for:
  - notes
- id: name
  call: '0x4197ba364ae6698015ae5c1468f54087602715b2'
  fn: name()(string)
  is: Spark WBTC
  says: the token's on-chain name
  for:
  - what
- id: underlying
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4197ba364ae6698015ae5c1468f54087602715b2'
  is: '202472295099'
  says: the token contract holds WBTC at the block
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (AToken.sol:195) and approve for the caller (IncentivizedERC20.sol:145-148) stays open; no ERC-1271 path, so PQ-19 fits."
  claims: "3e00102b5b534f17c48b29fdba1e60b0ca9d36c1a1374b42689b517710e38e49"
related: []
---

## What happens

Spark WBTC, a lending deposit token with 2,028.9 WBTC of supply, takes a signed permit only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works. An EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6. AToken.permit (lines 175-198) builds an EIP-712 digest and requires owner == ecrecover(digest, v, r, s) at line 195, then calls _approve(owner, spender, value). No ERC-1271 or code-size branch. IncentivizedERC20.approve (lines 145-148) approves for the caller with no signature. Solidity ecrecover forwards all gas, so nothing breaks with nobody migrating. The supply moved between blocks 26,300,000 and 26,438,999, so the market is in use.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 path in permit: none, the only check is line 195.
- Ruled out: fixed gas: ecrecover is called by Solidity with all gas.
- Ruled out: not in use: supply differs at block 26,300,000 and at the pinned block.
- Ruled out: parent card's name and supply (Edel wCOINx) differ: this is Spark WBTC with its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
