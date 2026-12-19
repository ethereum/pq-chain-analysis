---
id: sodldistributorv2-a8f4a553-rotate-signer-before-migrating
format: 2
title: 'SodlDistributorV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  name: SodlDistributorV2
  code: verified
  code_url: https://etherscan.io/address/0xa8f4a55375b5eef719b14ec1b76ec61e0214647e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc71bce6bff95d1fba730ad5e7d047d0e70a0e06a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  file: cache/solpp-generated-contracts/SodlDistributorV2.sol
  line: 110
  has: address signer = message.toEthSignedMessageHash().recover(signature);
  says: claimMulti recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  file: cache/solpp-generated-contracts/SodlDistributorV2.sol
  line: 111
  has: require(signer == owner(), "Invalid signature");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  fn: owner()(address)
  is: '0xc71bce6bff95d1fba730ad5e7d047d0e70a0e06a'
  says: Its owner is 0xc71bce6bff95d1fba730ad5e7d047d0e70a0e06a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc71bce6bff95d1fba730ad5e7d047d0e70a0e06a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  fn: claimMulti(bytes32[],uint256[],uint256,bytes)
  says: the code has claimMulti, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0xa8f4a55375b5eef719b14ec1b76ec61e0214647e'
  file: cache/solpp-generated-contracts/SodlDistributorV2.sol
  lines:
  - 97
  - 121
  has: function claimMulti
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-130"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimMulti recovers an ECDSA signature and compares it with owner() at the block; transferOwnership is onlyOwner and can rotate it; no ERC-1271 selector; owner is a code-less account"
  claims: "e8062587faa93de22a6181788484bece8ed148a085e583970e5af3b64b4239b4"
related: []
---

## What happens

SodlDistributorV2 accepts a call to claimMulti only with an ECDSA signature of its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [claimMulti](https://etherscan.io/address/0xa8f4a55375b5eef719b14ec1b76ec61e0214647e#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0xa8f4a55375b5eef719b14ec1b76ec61e0214647e#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc71b…e06a](https://etherscan.io/address/0xc71bce6bff95d1fba730ad5e7d047d0e70a0e06a), an account without code.

## Reviewer notes

### Mechanism

claimMulti (cache/solpp-generated-contracts/SodlDistributorV2.sol, line 97) recovers a signer on line 110 and tests it on line 111 against its owner (owner() returns 0xc71bce6bff95d1fba730ad5e7d047d0e70a0e06a). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through claimMulti is open at the block: no guard on stored state stands between it and the recovery. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
