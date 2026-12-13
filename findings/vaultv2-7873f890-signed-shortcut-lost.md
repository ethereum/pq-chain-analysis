---
id: vaultv2-7873f890-signed-shortcut-lost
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
  address: '0x7873f890a3eec30909bdb2cf65c4fa70db905aac'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x7873f890a3eec30909bdb2cf65c4fa70db905aac#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7873f890a3eec30909bdb2cf65c4fa70db905aac'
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
  source: '0x7873f890a3eec30909bdb2cf65c4fa70db905aac'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x7873f890a3eec30909bdb2cf65c4fa70db905aac'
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
  call: '0x7873f890a3eec30909bdb2cf65c4fa70db905aac'
  fn: totalSupply()(uint256)
  is: '2751547541925096446861369'
  says: the vault has shares outstanding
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner equality (VaultV2.sol:898-899); approve (line 884) sets allowance directly; no ERC-1271 path in source."
  claims: "cb7d0e9bc39cb472b28f6a52ea6fa9134836778ebf6cdcbb33e954b6a03af863"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault has shares outstanding.

## Evidence

- [permit](https://etherscan.io/address/0x7873f890a3eec30909bdb2cf65c4fa70db905aac#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x7873f890a3eec30909bdb2cf65c4fa70db905aac#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 permit (lines 890-904) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts for that holder. approve (line 883-884) sets allowance[msg.sender][spender] directly, so the holder keeps the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (line 898).
- Ruled out: a break with nobody migrating: ecrecover is called from Solidity with all gas forwarded, no fixed gas amount.
- Ruled out: unused address: totalSupply is nonzero at the block; who holds the shares was not read, so whose money it is is left empty.
- Ruled out: this deployment's code hash differs from the parent card's, so this card rests on this address's own verified source, not on the parent's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
