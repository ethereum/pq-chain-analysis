---
id: vaultv2-8381a156-signed-shortcut-lost
format: 2
title: Sentora Huma vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8381a156958711e230f325428b5eb4b6555c75d9'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x8381a156958711e230f325428b5eb4b6555c75d9#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0xe8c9c99ecad0686a14a00d8521c572281e938008'
value:
  usd: 1645599
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x8381a156958711e230f325428b5eb4b6555c75d9'
  file: ../lib/vault-v2/src/VaultV2.sol
  lines:
  - 899
  - 899
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8381a156958711e230f325428b5eb4b6555c75d9'
  file: ../lib/vault-v2/src/VaultV2.sol
  lines:
  - 884
  - 884
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x8381a156958711e230f325428b5eb4b6555c75d9'
  fn: name()(string)
  is: Sentora Huma PST Main
  says: this deployment is its own vault, named Sentora Huma PST Main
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:898-899) uses ecrecover == _owner with no ERC-1271 path; approve (884) is the direct twin, matching PQ-19; no other card for this address."
  claims: "b9e572d163efbc0157c986e32a1d9b90be8d1bc4abe03956c39587a16dc1a2aa"
related: []
---

## What happens

Share holders of this vault approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8381a156958711e230f325428b5eb4b6555c75d9#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x8381a156958711e230f325428b5eb4b6555c75d9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Same VaultV2 code as vaultv2-b5aee319 (permit this deployment: ecrecover must equal _owner, then allowance is set; approve sets allowance[msg.sender] directly). Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that holder; approve and transferFrom need no signature. This vault is named 'Sentora Huma PST Main', has live shares (totalSupply read at the block), unlike the parent whose shares sit at the burn address.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (this deployment).
- Ruled out: a break with nobody migrating: ecrecover is a Solidity call forwarding all gas, no fixed amount.
- Ruled out: other copies of this code are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
