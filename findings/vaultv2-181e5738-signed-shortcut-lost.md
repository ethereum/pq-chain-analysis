---
id: vaultv2-181e5738-signed-shortcut-lost
format: 2
title: Re7 Ondo USDC vault holders with real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x181e5738d593ce29ccdc91bc562d45da3c480796'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x181e5738d593ce29ccdc91bc562d45da3c480796#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x289450b989788b4cfdec68e8716f3f9fc236990b'
value:
  usd: 1
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x181e5738d593ce29ccdc91bc562d45da3c480796'
  file: src/VaultV2.sol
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
- id: allowance-set
  source: '0x181e5738d593ce29ccdc91bc562d45da3c480796'
  file: src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x181e5738d593ce29ccdc91bc562d45da3c480796'
  file: src/VaultV2.sol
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires it equal _owner (VaultV2.sol:898-899); approve (883-884) sets the allowance directly; no ERC-1271 path in source."
  claims: "afa4c2b911e96fd5dc94772cca9c9af673b9dc0029713a8139cf191002ecd052"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x181e5738d593ce29ccdc91bc562d45da3c480796#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x181e5738d593ce29ccdc91bc562d45da3c480796#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 (Morpho code; name() reads 'Re7 Confidential Ondo USDC', asset USDC) has one signature check: permit (VaultV2.sol lines 889-902) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts for that holder. approve (lines 883-886) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call. The vault is in use at the block: supply and assets are non-zero, held by holders other than the burn address.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 898-899).
- Ruled out: a break with nobody migrating: Solidity ecrecover forwards all gas, no fixed gas amount.
- Ruled out: same product as the parent card: this vault has its own name, owner and supply, so only the code is shared.
- Ruled out: other copies of the code (808 in the family) are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
