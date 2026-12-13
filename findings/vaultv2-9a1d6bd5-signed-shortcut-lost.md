---
id: vaultv2-9a1d6bd5-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0xc684c6587712e5e7bdf9fd64415f23bd2b05faec'
value:
  usd: 2575
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e'
  file: lib/vault-v2/src/VaultV2.sol
  line: 887
  has: recoveredAddress == _owner
  says: permit requires the ecrecover result to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e'
  file: lib/vault-v2/src/VaultV2.sol
  line: 889
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve
  source: '0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e'
  file: lib/vault-v2/src/VaultV2.sol
  line: 872
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e'
  fn: totalSupply()(uint256)
  is: '21510243208461044395256640'
  says: the vault has 2.15e25 shares in all
  for:
  - evidence-3
  - what
  - whose
- id: dead-balance
  call: '0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000000000000'
  says: the burn address holds only 1e18 of them
  for:
  - evidence-3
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:887) requires ecrecover result == _owner with no ERC-1271 path; approve (line 872) is the direct twin; PQ-19 fits."
  claims: "5192acdc41ad481cd2a4863cc75eef34d3258e800d50b5ce2cf6d7a3beaa5106"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is live: it has 2.15e25 shares.

## Evidence

- [permit](https://etherscan.io/address/0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e#code) sets the caller's own allowance without a signature.
- [Shares](https://etherscan.io/address/0x9a1d6bd5b8642c41f25e0958129b85f8e1176f3e#readContract) total 2.15e25, far more than the 1e18 at the burn address.

## Reviewer notes

### Mechanism

VaultV2 (named 'Gauntlet USDC Frontier', asset USDC) has one signature check: permit (lines 878-889) calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts for that holder. approve (line 872) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 878-889).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: other copies of this code are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
