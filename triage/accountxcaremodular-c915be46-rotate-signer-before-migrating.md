---
id: accountxcaremodular-c915be46-rotate-signer-before-migrating
format: 2
title: AccountXCareModular accepts only its own key and its guardians
status: candidate
severity: INFORMATIONAL
justification: Its stored signer is the account itself; after it takes real code neither that key nor its guardians recover.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc915be4674907da70301b93544edfc8b581f32c2"
  name: "AccountXCareModular"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Point activeSigner at a fresh external key before the account takes real code, or keep the EIP-7702 delegation.
evidence_level: source
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An ERC-4337 account whose _checkSignature accepts a signature only when it recovers to the account itself, to the signer it stores, or to one of its guardians. The stored signer is the account's own address. If the account takes real code, its own key stops recovering and the account locks.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2#code) recovers the signature and accepts the account's own address or the signer it stores.
- [setActiveSigner](https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2#code) writes the stored signer; recover() writes it with a guardian signature.
- At the block activeSigner() returns the account's own address, [0xc915…32c2](https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2).

## Reviewer notes

### Mechanism

_checkSignature (src_contracts_accounts_AccountXCareModular.sol, line 86) recovers the signature on line 88, answers with the account's own address on line 91 while activeSigner is unset, accepts the stored signer on line 94, and accepts a guardian on line 98. Initialization sets activeSigner to address(this) (lines 46 and 54), and at the block activeSigner() returns 0xc915be4674907da70301b93544edfc8b581f32c2, the account itself. setActiveSigner (line 61) writes it only while it is unset or from the signer itself, and recover() (line 112) writes it with a guardian signature, so both rotation paths run through the account's own key while it still works. The same file holds the Simple7702Account base the account inherits (src_contracts_accounts_Simple7702Account.sol, line 56), whose own check also recovers to address(this). Under EIP-8151 the recovery returns no address once the account takes real code, so its own key and its guardians stop recovering.

### Checks

- Header facts: this address alone, at block 26,660,000; value 0.
- The validateUserOp selector of the v0.7 PackedUserOperation shape is in the deployed code.
- activeSigner() was read on chain at the block.

### Questions

- Whether any guardian is set at the block: the guardians mapping was not read, and a guardian key would be a second stored trusted key.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
