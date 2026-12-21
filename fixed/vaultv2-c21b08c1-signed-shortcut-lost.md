---
id: vaultv2-c21b08c1-signed-shortcut-lost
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
  address: '0xc21b08c16458202593d4d9b26b9984ee67b38bbd'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xc21b08c16458202593d4d9b26b9984ee67b38bbd#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0xe8c9c99ecad0686a14a00d8521c572281e938008'
value:
  usd: 3683671
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc21b08c16458202593d4d9b26b9984ee67b38bbd'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 898
  - 899
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc21b08c16458202593d4d9b26b9984ee67b38bbd'
  file: lib/vault-v2/src/VaultV2.sol
  line: 884
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xc21b08c16458202593d4d9b26b9984ee67b38bbd'
  fn: totalSupply()(uint256)
  is: '90527985147970579436013181'
  says: the vault has about 90.5 million shares at the block
  for:
  - evidence-3
  - what
- id: supply-earlier
  call: '0xc21b08c16458202593d4d9b26b9984ee67b38bbd'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '92118499856544321317742730'
  says: the supply differed at block 26,000,000, so the vault is in use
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
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:898-899) uses ecrecover only and requires signer == _owner; approve (884) is the direct twin; no ERC-1271 path; supply moved, so in use."
  claims: "2a6fca82ab3a283d6d05a55c88dd7e7386a421f009af993dd5119524d4d6ad8a"
related: []
---

## What happens

Share holders approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault holds 90.5 million shares.

## Evidence

- [permit](https://etherscan.io/address/0xc21b08c16458202593d4d9b26b9984ee67b38bbd#code) requires the ecrecover result to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xc21b08c16458202593d4d9b26b9984ee67b38bbd#code) sets the caller's own allowance without a signature.
- The vault's [shares](https://etherscan.io/address/0xc21b08c16458202593d4d9b26b9984ee67b38bbd#readContract) total about 90.5 million.

## Reviewer notes

### Mechanism

VaultV2 permit (lines 890-902) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 883-886) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call. This address is in use: name Sentora PRIME Main, asset PYUSD, supply moved between blocks 26,000,000 and 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 890-902) only uses ecrecover.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all available gas; no fixed gas amount.
- Ruled out: an unused address: the share supply changed between blocks 26,000,000 and 26,438,999.
- Ruled out: other copies of this code (808 in the family) are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
