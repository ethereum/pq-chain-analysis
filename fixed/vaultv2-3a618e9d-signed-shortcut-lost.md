---
id: vaultv2-3a618e9d-signed-shortcut-lost
format: 2
title: Apyx apxUSD vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a618e9d4159dff94e90bd6239161de4dd7c0082'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x3a618e9d4159dff94e90bd6239161de4dd7c0082#code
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
  source: '0x3a618e9d4159dff94e90bd6239161de4dd7c0082'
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
- id: approve
  source: '0x3a618e9d4159dff94e90bd6239161de4dd7c0082'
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
- id: name
  call: '0x3a618e9d4159dff94e90bd6239161de4dd7c0082'
  fn: name()(string)
  is: Apyx apxUSD
  says: the vault's name
  for:
  - what
- id: supply
  call: '0x3a618e9d4159dff94e90bd6239161de4dd7c0082'
  fn: totalSupply()(uint256)
  is: '3372587382461057814053115'
  says: the vault has about 3.37 million shares in all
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover == _owner (VaultV2.sol:886-887, no ERC-1271) while approve (line 871) sets the caller allowance directly; vault live with 3.37e24 shares."
  claims: "5f7a0238d0c3fea20107135d72f5a303bbdc3d3195a438719c3d24c6f0c1dbaa"
related: []
---

## What happens

This vault (named Apyx apxUSD) lets a share holder approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The vault is live: it has 3.37 million shares.

## Evidence

- [permit](https://etherscan.io/address/0x3a618e9d4159dff94e90bd6239161de4dd7c0082#code) recovers the signature with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x3a618e9d4159dff94e90bd6239161de4dd7c0082#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 877-891) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to _owner, then sets allowance[_owner][spender]. Under EIP-8151 ecrecover returns nothing for an _owner with real code, so permit reverts InvalidSigner for that holder. approve (line 871) sets allowance[msg.sender][spender] directly, so the holder keeps the act by a direct call. This address runs its own verified VaultV2 source and is live (totalSupply 3.37e24 shares), unlike the parent card's vault where only a burn address holds shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 808 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only uses ecrecover (lines 886-887).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no fixed gas amount.
- Ruled out: who holds the shares and whose money it is: not read, so whose is left empty.
- Ruled out: other copies of this code are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
