---
id: vaultv2-beeffabc-signed-shortcut-lost
format: 2
title: Steakhouse tGBP vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeeffabcd0db09589dd21854aa760c52ab4bf04f'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xbeeffabcd0db09589dd21854aa760c52ab4bf04f#code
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
  source: '0xbeeffabcd0db09589dd21854aa760c52ab4bf04f'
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
- id: allowance-set
  source: '0xbeeffabcd0db09589dd21854aa760c52ab4bf04f'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xbeeffabcd0db09589dd21854aa760c52ab4bf04f'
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
  call: '0xbeeffabcd0db09589dd21854aa760c52ab4bf04f'
  fn: totalSupply()(uint256)
  is: '3888397534159575179399874'
  says: the vault has about 3.89e24 shares in all
  for:
  - evidence-3
  - what
- id: dead-balance
  call: '0xbeeffabcd0db09589dd21854aa760c52ab4bf04f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000'
  says: the burn address holds only 1e9 shares
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:898-899) is ECDSA-only and must equal _owner; approve (884) is the direct twin; no ERC-1271 path; vault holds 3.89e24 shares."
  claims: "24f4d4fc642aed1cf1184c0a12165c3a7bc4a9893189f17466895112ea7cfa88"
related: []
---

## What happens

Share holders approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is in use: it has 3.9 million shares.

## Evidence

- [permit](https://etherscan.io/address/0xbeeffabcd0db09589dd21854aa760c52ab4bf04f#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xbeeffabcd0db09589dd21854aa760c52ab4bf04f#code) sets the caller's own allowance without a signature.
- The vault's [share supply](https://etherscan.io/address/0xbeeffabcd0db09589dd21854aa760c52ab4bf04f#readContract) is far above the 1e9 shares of the burn address.

## Reviewer notes

### Mechanism

VaultV2 (Morpho Association code) has one signature check: permit (lines 890-902) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 883-887) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call. This address has its own state: name Steakhouse tGBP, asset tGBP, totalSupply about 3.89e24.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 890-902) only uses ecrecover.
- Ruled out: a break with nobody migrating: ecrecover is a plain Solidity call, no fixed gas amount.
- Ruled out: idle copy: totalSupply is far above the 1e9 shares the burn address holds, so the vault has depositors.
- Ruled out: other copies of this code are not described here; each in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
