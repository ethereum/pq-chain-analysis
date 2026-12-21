---
id: vaultv2-67ab2ce7-signed-shortcut-lost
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
  address: '0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x2789f4db2e4d3f0a080b0aa182f1ba23853f0ac0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e'
  file: src/VaultV2.sol
  lines:
  - 888
  - 889
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e'
  file: src/VaultV2.sol
  line: 891
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e'
  file: src/VaultV2.sol
  line: 874
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e'
  fn: totalSupply()(uint256)
  is: '932185957795984813166573'
  says: the vault has 9.32e23 share units in all
  for:
  - what
- id: dead-balance
  call: '0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '0'
  says: the burn address holds no shares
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (src/VaultV2.sol:888-889) requires ecrecover == _owner with no ERC-1271 branch; approve (874) sets the caller allowance directly, matching PQ-19."
  claims: "98547f6aa1e66c969c4bcf4fa7124bb56aed26368eb1407253d811015cfa3bc6"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. Its supply is 9.3e23 share units, none at the burn address.

## Evidence

- [permit](https://etherscan.io/address/0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x67ab2ce741ef205f7a2b573df4f53f4f0e402b4e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 (named 'Brookwell Mainnet stcUSD') has one signature check: permit (src/VaultV2.sol lines 880-891) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 873-874) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call; transfer and transferFrom need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 880-891) only uses ecrecover.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all available gas, no fixed gas amount.
- Ruled out: unused address: supply is nonzero with none at the burn address, so it is a deployed vault; ETH balance is 0 and the asset holdings were not read.
- Ruled out: other copies of this code (808 in the family) are not described here; each in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
