---
id: vaultv2-beef0d24-signed-shortcut-lost
format: 2
title: EURCV vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeef0d24920098c404c7fc7942ee6d0f66d65d57'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xbeef0d24920098c404c7fc7942ee6d0f66d65d57#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x74823046bb96a9897a1bdf1c53ddc107401f868c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbeef0d24920098c404c7fc7942ee6d0f66d65d57'
  file: lib/vault-v2/src/VaultV2.sol
  line: 887
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbeef0d24920098c404c7fc7942ee6d0f66d65d57'
  file: lib/vault-v2/src/VaultV2.sol
  line: 872
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xbeef0d24920098c404c7fc7942ee6d0f66d65d57'
  fn: name()(string)
  is: Safe x Steakhouse Prime Instant
  says: the vault is named Safe x Steakhouse Prime Instant
  for:
  - what
- id: asset
  call: '0xbeef0d24920098c404c7fc7942ee6d0f66d65d57'
  fn: asset()(address)
  is: '0x5F7827FDeb7c20b443265Fc2F40845B715385Ff2'
  says: the vault's asset is the EURCV token
  for:
  - what
- id: supply
  call: '0xbeef0d24920098c404c7fc7942ee6d0f66d65d57'
  fn: totalSupply()(uint256)
  is: '360852915784454789655188'
  says: the vault has about 360,852 shares in all
  for:
  - evidence-3
- id: dead-balance
  call: '0xbeef0d24920098c404c7fc7942ee6d0f66d65d57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000'
  says: the burn address holds only 1e9 of the shares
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:886-887) is ecrecover-only, equal to _owner, no ERC-1271; approve (872) sets allowance directly, so PQ-19 fits."
  claims: "32eca580c82e9c4539a019525c7bd41f8697eb7025c1f253823c3e70086482c8"
related: []
---

## What happens

Holders of this EURCV vault's shares can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbeef0d24920098c404c7fc7942ee6d0f66d65d57#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xbeef0d24920098c404c7fc7942ee6d0f66d65d57#code) sets the caller's own allowance without a signature.
- The [vault](https://etherscan.io/address/0xbeef0d24920098c404c7fc7942ee6d0f66d65d57#readContract) has 360,852 shares in all, of which the burn address holds a tiny part.

## Reviewer notes

### Mechanism

permit (lib/vault-v2/src/VaultV2.sol, line 887) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts. approve (line 872) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (line 887).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: state differs from the parent card's vault (name, asset, supply, owner): this vault is a live EURCV vault with real supply, not a seed-only vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
