---
id: vaultv2-beef0c07-signed-shortcut-lost
format: 2
title: Steakhouse Prime EURCV share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x4d7bd498bb24098ca281c05519629c605407f71d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 886
  - 887
  has: recoveredAddress != address(0) && recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f'
  file: lib/vault-v2/src/VaultV2.sol
  line: 889
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 871
  - 872
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f'
  fn: totalSupply()(uint256)
  is: '137831462754126595021088106'
  says: the vault has about 137.8 million shares outstanding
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:886-887) is ecrecover-only with no ERC-1271 path, and approve (871-872) keeps the same act open by a direct call; vault has live supply."
  claims: "22ad8186c087b6c5f0a7f7e35a73765fc04991b1f051371aa454ff51ebc06975"
related: []
---

## What happens

Share holders approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f#code) sets the caller's own allowance without a signature.
- The vault is in use: its [share supply](https://etherscan.io/address/0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f#readContract) is about 137.8 million shares.

## Reviewer notes

### Mechanism

VaultV2 (Morpho Association code, named 'Steakhouse Prime EURCV', same code hash as the parent card's vault) has one signature check: permit builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner (lines 886-887), then sets allowance[_owner][spender] (line 889). Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 871-872) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call. Unlike the parent card, this vault has a live supply (137,831,462.75 shares at the block).

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit uses ecrecover only (lines 886-887).
- Ruled out: a break with nobody migrating: Solidity ecrecover forwards all gas, no fixed gas amount.
- Ruled out: other copies of this code (808 in the family) are not described here.
- Ruled out: whose money it is: share holders are not readable without logs, so whose is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
