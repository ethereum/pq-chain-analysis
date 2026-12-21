---
id: oceandaotreasury-cfdda22c-rotate-signer-before-migrating
format: 2
title: 'OceanDaoTreasury: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfdda22c9837ae76e0faa845354f33c62e03653a'
  name: OceanDaoTreasury
  code: verified
  code_url: https://etherscan.io/address/0xcfdda22c9837ae76e0faa845354f33c62e03653a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc7ec1970b09224b317c52d92f37f5e1e4ff6b687'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifierWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcfdda22c9837ae76e0faa845354f33c62e03653a'
  file: contracts/OceanDaoTreasury.sol
  line: 151
  has: address signer = tryRecover(message, v, r, s);
  says: claimGrant recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcfdda22c9837ae76e0faa845354f33c62e03653a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcfdda22c9837ae76e0faa845354f33c62e03653a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcfdda22c9837ae76e0faa845354f33c62e03653a'
  file: contracts/OceanDaoTreasury.sol
  line: 152
  has: require(signer == verifierWallet, "Not authorized");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcfdda22c9837ae76e0faa845354f33c62e03653a'
  file: contracts/OceanDaoTreasury.sol
  line: 43
  has: function setVerifierWallet
  says: setVerifierWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcfdda22c9837ae76e0faa845354f33c62e03653a'
  fn: verifierWallet()(address)
  is: '0xe2eb090e070aea1f4bb693e38c7db9bd96fb2b83'
  says: The signer it keeps in storage is 0xe2eb090e070aea1f4bb693e38c7db9bd96fb2b83 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe2eb090e070aea1f4bb693e38c7db9bd96fb2b83'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimGrant line 151-152 checks ECDSA against stored verifierWallet (codeless 0xe2eb\u2026), no 1271 selector, owner-only setVerifierWallet with a live EOA owner"
  claims: "6911c1c6278c32a692a0e578476984d0f871393612d5da267e26848b73b5c6f7"
related: []
---

## What happens

OceanDaoTreasury accepts a call to claimGrant only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifierWallet changes the signer.

## Evidence

- [claimGrant](https://etherscan.io/address/0xcfdda22c9837ae76e0faa845354f33c62e03653a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifierWallet](https://etherscan.io/address/0xcfdda22c9837ae76e0faa845354f33c62e03653a#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe2eb…2b83](https://etherscan.io/address/0xe2eb090e070aea1f4bb693e38c7db9bd96fb2b83), an account without code.

## Reviewer notes

### Mechanism

claimGrant (contracts/OceanDaoTreasury.sol, line 124) recovers a signer on line 151 and tests it on line 152 against the signer it keeps in storage (verifierWallet() returns 0xe2eb090e070aea1f4bb693e38c7db9bd96fb2b83). Neither isValidSignature selector is in the code, so that account is never asked. setVerifierWallet (contracts/OceanDaoTreasury.sol, line 43) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
