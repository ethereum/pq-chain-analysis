---
id: reyield-7a1b6b40-rotate-signer-before-migrating
format: 2
title: 'REYIELD: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  name: REYIELD
  code: verified
  code_url: https://etherscan.io/address/0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce#code
  copies: 1
  admin: '0xa06519b8305bbe9a792c1a3db5887298af7138a4'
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
  source: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  file: contracts/Base/RERC20.sol
  line: 155
  has: address signer = ecrecover(getSigningHash(keccak256(abi.encode(permitTypeHash, _owner, _spender, _amount,
    nonc
  says: permit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  file: contracts/Base/RERC20.sol
  line: 156
  has: if (signer != _owner || signer == address(0)) { revert InvalidPermitSignature(); }
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  fn: owner()(address)
  is: '0xa06519b8305bbe9a792c1a3db5887298af7138a4'
  says: Its owner is 0xa06519b8305bbe9a792c1a3db5887298af7138a4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa06519b8305bbe9a792c1a3db5887298af7138a4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce'
  file: contracts/Base/RERC20.sol
  lines:
  - 150
  - 158
  has: function permit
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
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "e49ec512caab3f25ca93f9e0b4d964f57e2c4e1ef2f885a9bd2976bed727a640"
related: []
---

## What happens

REYIELD accepts a call to permit only with an ECDSA signature of its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [permit](https://etherscan.io/address/0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x7a1b6b404007eb9dd9bbd5d88f32cc2313c857ce#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa065…38a4](https://etherscan.io/address/0xa06519b8305bbe9a792c1a3db5887298af7138a4), an account without code.

## Reviewer notes

### Mechanism

permit (contracts/Base/RERC20.sol, line 150) recovers a signer on line 155 and tests it on line 156 against its owner (owner() returns 0xa06519b8305bbe9a792c1a3db5887298af7138a4). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
