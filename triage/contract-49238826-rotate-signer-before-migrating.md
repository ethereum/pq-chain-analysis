---
id: contract-49238826-rotate-signer-before-migrating
format: 2
title: Signature-checking library's linking contract is not established
status: candidate
severity: INFORMATIONAL
justification: A linked library that checks signer bindings in its caller's storage, so the exposure sits in the contract linking it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x49238826361cc369e23619c513cfc240a5d8cbd2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x49238826361cc369e23619c513cfc240a5d8cbd2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x49238826361cc369e23619c513cfc240a5d8cbd2"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: code
  code: "0x49238826361cc369e23619c513cfc240a5d8cbd2"
  is: contract
  says: the address runs deployed code, not a delegation
  for: [what, evidence-1]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L490
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: library-guard
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: '7349238826361cc369e23619c513cfc240a5d8cbd23014'
  says: the code opens with a linked library's guard, comparing its own address with ADDRESS, so state-changing calls run only by delegatecall
  for: [what, evidence-1, notes]
- id: signer-binding
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: '5369676e65722061646472657373206d69736d617463682e'
  says: its error text includes Signer address mismatch. and Missing signer binding.
  for: [what, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified linked library recovers signatures with ecrecover and checks the signer against a binding held in the storage of the contract that calls it ("Signer address mismatch."). Which deployed contract links it is not established, so neither are the signer or the path's state.

## Evidence

- The [code](https://etherscan.io/address/0x49238826361cc369e23619c513cfc240a5d8cbd2#code) is 9,913 bytes of deployed bytecode with one ecrecover callsite and no EIP-7702 designator.
- The sweep's eq_storage flag fired on this address at block 26,590,000 ([the account](https://etherscan.io/address/0x49238826361cc369e23619c513cfc240a5d8cbd2)).

## Reviewer notes

### Mechanism

The runtime opens with PUSH20 of its own address, ADDRESS, EQ: the guard Solidity puts in a linked library, so its state-changing functions run only by delegatecall from the contract that links it. Its six functions take storage references: they read and write fields of a struct in the caller's storage (epochs, a config hash, a used-hash map, a signer list), recover a signature with ecrecover and require the result to match a stored signer binding. The domain string is lyquor_validate_preimage_v1. At this address alone nothing is stored or compared, so the address the card describes holds no signer; the signer, the path and its state belong to the linking contract.

### Checks

- eth_getCode at block 26,590,000: 9,913 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- The library guard and the error strings are bytecode checks; value $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 421 to 500).

### Questions

- Which deployed contract links this library (a runtime that embeds 0x49238826 and delegatecalls it): that contract holds the signer binding, and the card moves there. No search of embedding runtimes or of delegatecall traces has been run.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): identified as a linked library (address guard, storage-reference functions); the question narrowed to the linking contract; it stays a candidate.
