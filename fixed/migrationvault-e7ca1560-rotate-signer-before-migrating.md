---
id: migrationvault-e7ca1560-rotate-signer-before-migrating
format: 2
title: 'MigrationVault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7ca156057908cc28cf76020cc2c643eb53b16fd'
  name: MigrationVault
  code: verified
  code_url: https://etherscan.io/address/0xe7ca156057908cc28cf76020cc2c643eb53b16fd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e8ae9431e901c716a431e4d7d32968a6e209335'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthority before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe7ca156057908cc28cf76020cc2c643eb53b16fd'
  file: MigrationVault.sol
  line: 134
  has: require(authority == recoverSigner(messageHash, signature), "wrong signature");
  says: vaultTransfer recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe7ca156057908cc28cf76020cc2c643eb53b16fd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe7ca156057908cc28cf76020cc2c643eb53b16fd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe7ca156057908cc28cf76020cc2c643eb53b16fd'
  file: MigrationVault.sol
  line: 142
  has: function setAuthority
  says: setAuthority changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe7ca156057908cc28cf76020cc2c643eb53b16fd'
  fn: authority()(address)
  is: '0x59fb92df7f027f0c26602827d768fbee7796a6ac'
  says: The signer it keeps in storage is 0x59fb92df7f027f0c26602827d768fbee7796a6ac at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x59fb92df7f027f0c26602827d768fbee7796a6ac'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 134 checks the ecrecover result against the stored authority and there is no 1271 path; owner-only setAuthority (line 142) replaces it; authority 0x59fb\u2026 has no code; owner is a live account; not paused."
  claims: "7d3e084da0cfbe6bd387c5e89258c1f1e50a8d436c77f9dcd9871ad820baee82"
related: []
---

## What happens

MigrationVault accepts a call to vaultTransfer only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthority changes the signer.

## Evidence

- [vaultTransfer](https://etherscan.io/address/0xe7ca156057908cc28cf76020cc2c643eb53b16fd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthority](https://etherscan.io/address/0xe7ca156057908cc28cf76020cc2c643eb53b16fd#code) changes the signer; only the owner can call it.
- The signer at the block is [0x59fb…a6ac](https://etherscan.io/address/0x59fb92df7f027f0c26602827d768fbee7796a6ac), an account without code.

## Reviewer notes

### Mechanism

vaultTransfer (MigrationVault.sol, line 114) recovers a signer on line 134 and tests it on line 134 against the signer it keeps in storage (authority() returns 0x59fb92df7f027f0c26602827d768fbee7796a6ac). Neither isValidSignature selector is in the code, so that account is never asked. setAuthority (MigrationVault.sol, line 142) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
