---
id: vaultv2-069662d2-signed-shortcut-lost
format: 2
title: Apyx USDC vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x069662d2588fcac24b5c209456db965d151556f0'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x069662d2588fcac24b5c209456db965d151556f0#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0xee7e9bb21d5589bf657b94083db2fa349a3918c8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x069662d2588fcac24b5c209456db965d151556f0'
  file: lib/vault-v2/src/VaultV2.sol
  line: 899
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x069662d2588fcac24b5c209456db965d151556f0'
  file: lib/vault-v2/src/VaultV2.sol
  line: 884
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x069662d2588fcac24b5c209456db965d151556f0'
  fn: name()(string)
  is: Apyx USDC
  says: the vault is named Apyx USDC
  for:
  - what
- id: asset
  call: '0x069662d2588fcac24b5c209456db965d151556f0'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - evidence-3
  - what
- id: assets
  call: '0x069662d2588fcac24b5c209456db965d151556f0'
  fn: totalAssets()(uint256)
  is: '6115401402849'
  says: the vault reports 6,115,401.402849 USDC of assets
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:899) requires ecrecover == _owner with no ERC-1271 path; approve (line 884) sets the caller's allowance directly; checks passed, no duplicate."
  claims: "805b2aba6195636116ca6f3aa8d5dab71e40082cc8f8234770a97f80a49ed035"
related: []
---

## What happens

Holders of this USDC vault's shares can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault holds about 6.1 million USDC.

## Evidence

- [permit](https://etherscan.io/address/0x069662d2588fcac24b5c209456db965d151556f0#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x069662d2588fcac24b5c209456db965d151556f0#code) sets the caller's own allowance without a signature.
- The vault's [asset](https://etherscan.io/address/0x069662d2588fcac24b5c209456db965d151556f0#readContract) is USDC and it reports about 6.1 million USDC of assets.

## Reviewer notes

### Mechanism

VaultV2 has one signature check: permit builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve sets allowance[msg.sender][spender] directly, so the same act stays open to the holder; transfer and transferFrom need no signature. Solidity's ecrecover forwards all gas, so nothing breaks while nobody migrates.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover.
- Ruled out: a break with nobody migrating: no fixed gas amount for the recovery.
- Ruled out: the parent card's state does not apply: that copy is named differently and holds only a burn address's seed deposit; this vault is named Apyx USDC and holds about 6.1 million USDC.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
