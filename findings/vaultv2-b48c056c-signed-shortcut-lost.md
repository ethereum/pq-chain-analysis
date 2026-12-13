---
id: vaultv2-b48c056c-signed-shortcut-lost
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
  address: '0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e#code
  copies: 808
  family: eb32adf7302b5b0629491e61cdda18ce
  admin: '0x96a943e7faf7c5ac1ab2bc61cf5ebc7be9dba660'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops for accounts with real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e'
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
  source: '0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e'
  file: lib/vault-v2/src/VaultV2.sol
  line: 901
  has: allowance[_owner][spender] = shares;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e'
  file: lib/vault-v2/src/VaultV2.sol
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
- id: supply-now
  call: '0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e'
  fn: totalSupply()(uint256)
  is: '20704756779393465194824692'
  says: the vault's share supply at the pinned block
  for:
  - what
- id: supply-before
  call: '0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e'
  fn: totalSupply()(uint256)
  at: 26400000
  is: '27970526308735132562766918'
  says: the share supply at block 26,400,000 differs, so the vault moved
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
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultV2.sol:898-899) needs ecrecover == _owner, no ERC-1271 branch; approve (883-884) sets the caller allowance directly; supply moved"
  claims: "cb8ba0437a99c47d8f9351c6c8808b993b0a07288448b74fd33753e880698263"
related: []
---

## What happens

Share holders can approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is in use: its share supply changed since block 26,400,000.

## Evidence

- [permit](https://etherscan.io/address/0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xb48c056c5608ba2ee4cd94af2bf4b1f25295bd7e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

VaultV2 (Morpho Association code) has one signature check: permit (lines 890-902) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (lines 883-887) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call; transfers need no signature. Same code as the parent card's vault, but this address is a different deployment (named 'Flowdesk Confidential High Yield USDT') with live shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has only ecrecover (lines 890-902).
- Ruled out: a break with nobody migrating: ecrecover is a Solidity call that forwards all gas, no fixed gas amount.
- Ruled out: unused address: the supply differs between blocks 26,400,000 and 26,438,999.
- Ruled out: other copies of this code are not described here; each in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
