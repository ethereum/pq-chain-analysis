---
id: vaultv2-355a1c6a-signed-shortcut-lost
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
  address: '0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537'
value:
  usd: 23187
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7'
  file: lib/vault-v2/src/VaultV2.sol
  line: 899
  has: recoveredAddress == _owner
  says: permit requires the recovered signer to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7'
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
  call: '0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7'
  fn: totalSupply()(uint256)
  is: '1745591252942913356637696'
  says: the vault has about 1.7456 million shares in all (18 decimals)
  for:
  - what
  - whose
- id: dead-balance
  call: '0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000000000000'
  says: the burn address holds only 1e18 of the shares
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:898-899) uses only ecrecover == _owner, no ERC-1271 branch; approve (884) sets allowance[msg.sender] directly, matching PQ-19."
  claims: "91cbf14be46e48b5f6d3602d0e0c0aea87b6fe12c34af2782146432a22a1f053"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Most of the shares belong to holders other than the burn address.

## Evidence

- [permit](https://etherscan.io/address/0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 (named 'YO Ecosystem Vault', asset USDC) has one signature check: permit (lines 890-904) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 883-887) sets allowance[msg.sender][spender] directly, so the same act stays open to the holder by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all available gas, there is no fixed gas amount.
- Ruled out: other copies of this code (808 in the family) are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
