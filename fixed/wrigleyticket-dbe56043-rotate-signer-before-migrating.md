---
id: wrigleyticket-dbe56043-rotate-signer-before-migrating
format: 2
title: 'WrigleyTicket: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbe560439af93eb9ef8d754868225ae6c9be7f9e'
  name: WrigleyTicket
  code: verified
  code_url: https://etherscan.io/address/0xdbe560439af93eb9ef8d754868225ae6c9be7f9e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7c4ebac9ff42302413552f6eca34b3582de94ced'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeAdministrator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdbe560439af93eb9ef8d754868225ae6c9be7f9e'
  file: contracts/WrigleyTicket.sol
  line: 111
  has: address signer = ecrecover(digest, v, r, s);
  says: _validClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdbe560439af93eb9ef8d754868225ae6c9be7f9e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdbe560439af93eb9ef8d754868225ae6c9be7f9e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdbe560439af93eb9ef8d754868225ae6c9be7f9e'
  file: contracts/WrigleyTicket.sol
  line: 112
  has: return signer == administrator;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdbe560439af93eb9ef8d754868225ae6c9be7f9e'
  file: contracts/WrigleyTicket.sol
  line: 34
  has: function changeAdministrator
  says: changeAdministrator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdbe560439af93eb9ef8d754868225ae6c9be7f9e'
  fn: administrator()(address)
  is: '0x7c4ebac9ff42302413552f6eca34b3582de94ced'
  says: The signer it keeps in storage is 0x7c4ebac9ff42302413552f6eca34b3582de94ced at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7c4ebac9ff42302413552f6eca34b3582de94ced'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validClaim (WrigleyTicket.sol:111-112) only accepts ecrecover == administrator, with no 1271 selector; changeAdministrator (line 34) is onlyOwner and the owner is a live code-less EOA."
  claims: "ab6cfd42df3703831c9a5d332a3ba00790fb2860824c2726c420587218f143be"
related: []
---

## What happens

WrigleyTicket checks an ECDSA signature in _validClaim and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeAdministrator changes the signer.

## Evidence

- [_validClaim](https://etherscan.io/address/0xdbe560439af93eb9ef8d754868225ae6c9be7f9e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeAdministrator](https://etherscan.io/address/0xdbe560439af93eb9ef8d754868225ae6c9be7f9e#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7c4e…4ced](https://etherscan.io/address/0x7c4ebac9ff42302413552f6eca34b3582de94ced), an account without code.

## Reviewer notes

### Mechanism

_validClaim (contracts/WrigleyTicket.sol, line 102) recovers a signer on line 111 and tests it on line 112 against the signer it keeps in storage (administrator() returns 0x7c4ebac9ff42302413552f6eca34b3582de94ced). Neither isValidSignature selector is in the code, so that account is never asked. changeAdministrator (contracts/WrigleyTicket.sol, line 34) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
