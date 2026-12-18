---
id: vaultv2-18e862e3-signed-shortcut-lost
format: 2
title: Gauntlet USDC RWA vault shareholders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18e862e34938db06c9244966a93939e7892f5119'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x18e862e34938db06c9244966a93939e7892f5119#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0xc684c6587712e5e7bdf9fd64415f23bd2b05faec'
value:
  usd: 4138
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x18e862e34938db06c9244966a93939e7892f5119'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 898
  - 899
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0x18e862e34938db06c9244966a93939e7892f5119'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x18e862e34938db06c9244966a93939e7892f5119'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 883
  - 884
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-selector
  selector: '0x18e862e34938db06c9244966a93939e7892f5119'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
- id: name
  call: '0x18e862e34938db06c9244966a93939e7892f5119'
  fn: name()(string)
  is: Gauntlet USDC RWA
  says: the vault is named Gauntlet USDC RWA
  for:
  - what
- id: assets
  call: '0x18e862e34938db06c9244966a93939e7892f5119'
  fn: totalAssets()(uint256)
  is: '4600553313054'
  says: the vault reports 4,600,553 USDC (6 decimals) in assets
  for:
  - evidence-3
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (VaultV2.sol:898-899), no ERC-1271 path in source, and approve (883-884) sets the caller's allowance directly: PQ-19 fits."
  claims: "fd8cd568ae914ffa4316970ccc230c3289441863cd92b1f8de43f60025d94213"
related: []
---

## What happens

Gauntlet USDC RWA vault shares can be approved with a signed permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault reports about 4.6 million USDC in assets.

## Evidence

- [permit](https://etherscan.io/address/0x18e862e34938db06c9244966a93939e7892f5119#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x18e862e34938db06c9244966a93939e7892f5119#code) sets the caller's own allowance without a signature.
- The vault's [total assets](https://etherscan.io/address/0x18e862e34938db06c9244966a93939e7892f5119#readContract) are 4,600,553 USDC.

## Reviewer notes

### Mechanism

VaultV2 permit (lines 890-902) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (line 883-884) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call; transfer and transferFrom need no signature. State at block 26,438,999: totalSupply 4.55e24 shares, of which the burn address holds 1e18; totalAssets 4,600,553 USDC. The vault was deployed after block 20,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 898-899).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, so no fixed gas amount is involved.
- Ruled out: an unused address: the vault is configured and reports assets, so it is in use; it is a different deployment from the parent card's vault (different name, supply and owner).
- Ruled out: other copies of this code are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
