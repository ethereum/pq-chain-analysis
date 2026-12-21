---
id: simplewrappergatedupgradeable-4b92d19c-signed-shortcut-lost
format: 2
title: Badger WBTC yVault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b92d19c11435614cd49af1b589001b7c08cd4d5'
  name: SimpleWrapperGatedUpgradeable
  project: badger
  code: verified
  code_url: https://etherscan.io/address/0x021ea7548ee9b40d57f47706a605043b05c6c92c#code
  proxy_of: '0x021ea7548ee9b40d57f47706a605043b05c6c92c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x933fdbac3773514384c6db30eb196a0be543d617'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x021ea7548ee9b40d57f47706a605043b05c6c92c'
  file: SimpleWrapperGatedUpgradeable.sol
  lines:
  - 1919
  - 1922
  has: 'require(signatory == owner, "permit: unauthorized");'
  says: permit recovers the signer with ecrecover, requires it to be the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x021ea7548ee9b40d57f47706a605043b05c6c92c'
  file: SimpleWrapperGatedUpgradeable.sol
  lines:
  - 1171
  - 1179
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x4b92d19c11435614cd49af1b589001b7c08cd4d5'
  fn: name()(string)
  is: Badger WBTC yVault
  says: the proxy's token name on chain names Badger
  for:
  - project
  - what
- id: supply
  call: '0x4b92d19c11435614cd49af1b589001b7c08cd4d5'
  fn: totalSupply()(uint256)
  is: '1686633176'
  says: byvWBTC shares are outstanding to holders
  for:
  - whose
- id: vault-shares
  call: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b92d19c11435614cd49af1b589001b7c08cd4d5'
  is: '1686633176'
  says: the wrapper holds WBTC yVault shares equal to its own outstanding supply
  for:
  - what
  - whose
- id: prefix
  bytecode: '0x021ea7548ee9b40d57f47706a605043b05c6c92c'
  has: 5c7831395c783031
  says: the runtime code holds the literal text \x19\x01 used as the permit digest prefix
  for:
  - notes
- id: not-paused
  call: '0x4b92d19c11435614cd49af1b589001b7c08cd4d5'
  fn: paused()(bool)
  is: 'false'
  says: the wrapper is not paused at the block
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
- who: r-4b92d19c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Badger WBTC yVault wrapper proxy: permit checks the holder only with ECDSA, with no ERC-1271
    branch; approve sets the same allowance directly. LOW to INFORMATIONAL: a migration notice for holders. The
    permit digest hashes the literal text \x19\x01, so typed-data wallets fail even today, but raw-hash signatures
    work and the path is open. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit approves only when ecrecover returns the owner and approve sets the same allowance directly, both cited from the verified source; the project rests on name() read on chain. INFORMATIONAL fits a holder-side notice with a direct path open."
  claims: "01c5a15c98ca2d459594b5767c4f8217862655f6eaf02d96f82cae2b77e3d00a"
related: []
---

## What happens

This Badger wrapper issues byvWBTC shares for WBTC held in a Yearn vault; its permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x021ea7548ee9b40d57f47706a605043b05c6c92c#code) approves only if ecrecover returns the owner; approve sets the same allowance for the caller.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running SimpleWrapperGatedUpgradeable. permit (lines 1891-1923) hashes Permit(owner,spender,value,nonce,deadline) with the stored DOMAIN_SEPARATOR, recovers the signer with ecrecover and requires it to equal owner, then calls _approve(owner, spender, amount). There is no ERC-1271 branch. ERC20 approve (lines 1171-1179) calls _approve(_msgSender(), spender, amount), the same effect by a direct call. Withdraw and transfer take no signature. The permit digest prefix is written as the escaped string "\\x19\\x01" (literal backslashes, present in the runtime code as 5c7831395c783031), so the digest is not the standard EIP-712 one and standard typed-data signatures would not match; a signature over the contract's own digest still passes. At the block the wrapper is not paused, the global access control is not paused, totalSupply is 1,686,633,176 (8 decimals) and the wrapper holds the same number of WBTC yVault shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 1919-1920).
- Ruled out: a lost act: approve (lines 1171-1179) gives the same allowance without a signature, so nothing is locked.
- Ruled out: breaking with nobody migrating: permit calls ecrecover through Solidity with all gas forwarded, no fixed gas amount.
- Ruled out: the old row's removed implementation: this proxy has its own state (name, supply, vault shares read at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
