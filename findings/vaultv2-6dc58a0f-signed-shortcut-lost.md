---
id: vaultv2-6dc58a0f-signed-shortcut-lost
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
  address: '0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0xe8c9c99ecad0686a14a00d8521c572281e938008'
value:
  usd: 46508068
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 886
  - 887
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf'
  file: lib/vault-v2/src/VaultV2.sol
  line: 889
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf'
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
  call: '0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf'
  fn: totalSupply()(uint256)
  is: '332620968182468680199769179'
  says: the vault has about 3.3e26 shares in all
  for:
  - what
- id: dead-balance
  call: '0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000'
  says: the burn address holds only 1e9 of them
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:886-887) requires ecrecover == _owner with no ERC-1271 path; approve (871-872) sets allowance directly, matching PQ-19."
  claims: "83e862b9d3553df46fd9663b74124f9e9c66379d28cf0a3f04efb7e7cbbc0db8"
related: []
---

## What happens

Share holders approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is live: its shares are held beyond the burn address.

## Evidence

- [permit](https://etherscan.io/address/0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 (named 'Sentora RLUSD Main', asset RLUSD) has one signature check: permit (lines 878-892 of lib/vault-v2/src/VaultV2.sol) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts for that holder. approve (lines 871-875) sets allowance[msg.sender][spender] directly, so the same act stays open to the holder; transfer and transferFrom need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 886-887).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: unused address: total supply is far above the burn address's balance, so there are live holders.
- Ruled out: other copies of this code (808 in the family) are not described here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
