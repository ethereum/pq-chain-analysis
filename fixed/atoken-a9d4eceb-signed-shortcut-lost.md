---
id: atoken-a9d4eceb-signed-shortcut-lost
format: 2
title: Spark LBTC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9d4ecebd48c282a70cfd3c469d6c8f178a5738e'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 72796206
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
- id: name
  call: '0xa9d4ecebd48c282a70cfd3c469d6c8f178a5738e'
  fn: name()(string)
  is: Spark LBTC
  says: the token's on-chain name
  for:
  - what
- id: impl
  storage: '0xa9d4ecebd48c282a70cfd3c469d6c8f178a5738e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  says: the proxy runs the AToken implementation whose source is cited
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch; IncentivizedERC20.approve (145-148) approves from msg.sender, which is PQ-19."
  claims: "5716b3a1e6fbc2f3523a574ed2768bdc88fc5c3054a579a411af27cb74efb03e"
related: []
---

## What happens

Spark LBTC, a lending deposit token, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the AToken implementation 0x6175...9cc6 (Aave v3). AToken.permit (lines 175-198) builds an EIP-712 digest, requires owner == ecrecover(digest, v, r, s) at line 195, bumps the nonce and calls _approve(owner, spender, value). No ERC-1271 or code-size branch, so a holder with real code cannot satisfy line 195; a 7702 delegation still recovers. IncentivizedERC20.approve (lines 145-148) approves from _msgSender() with no signature. ecrecover is Solidity's, with all gas, so nothing breaks unless a holder migrates.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: fixed gas: permit uses Solidity ecrecover, no constant gas.
- Ruled out: ERC-1271: permit has no such path (AToken.sol 175-198).
- Ruled out: unused implementation: this is the proxy; name() and totalSupply() answer.
- Ruled out: the parent card's token (Edel wCOINx) and its supply differ; this is a separate deployment with a different implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
