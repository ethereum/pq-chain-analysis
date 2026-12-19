---
id: paragons-c27e29c9-rotate-signer-before-migrating
format: 2
title: 'Paragons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The sale is paused. If the owner reopens it, a signer with real code breaks presale mints; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  name: Paragons
  code: verified
  code_url: https://etherscan.io/address/0xc27e29c9f4147c750d5e9f521d638ff6a6220088#code
  copies: 1
  admin: '0x34ea603dba3aa05efa49a30dd907d0e1763ee445'
value:
  usd: 271
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  file: contracts/Paragons.sol
  line: 72
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  file: contracts/Paragons.sol
  line: 160
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x70fb4cf8ce52374420abe611bf58f07723627f17'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: state-condition
  source: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  file: contracts/Paragons.sol
  line: 98
  has: require(state == State.PreSale, 'Presale is not active.');
  says: presaleMint, the caller of _verify, runs only in the PreSale stage
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-paused
  call: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  fn: getState()(uint8)
  is: 3
  says: The state is Pause at the block
  for:
  - what
  - evidence-3
  - notes
- id: state-setter
  source: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  file: contracts/Paragons.sol
  line: 79
  has: function setState(State _state) external onlyOwner {
  says: The owner can reopen PreSale or Sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  fn: owner()(address)
  is: '0x34ea603dba3aa05efa49a30dd907d0e1763ee445'
  says: The owner is an account without code that can reopen the sale and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x34ea603dba3aa05efa49a30dd907d0e1763ee445'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x34ea603dba3aa05efa49a30dd907d0e1763ee445'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
- id: supply
  call: '0xc27e29c9f4147c750d5e9f521d638ff6a6220088'
  fn: totalSupply()(uint256)
  is: '2667'
  says: 2667 of 9424 tokens exist
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint and mint call _verify vs _signer (Paragons.sol:72,102,120); state Pause (3); owner EOA can setState/setSigner"
  claims: "133913483e48e16e8e086d1f0ff544a71d2950a41aca7f1e17ab129f646a1152"
related: []
---

## What happens

Paragons's two signed mints are closed: the sale stage is Pause. The owner can reopen PreSale or Sale; then a mint needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [presaleMint and mint](https://etherscan.io/address/0xc27e29c9f4147c750d5e9f521d638ff6a6220088#code) run only in PreSale or Sale and recover the signature with ECDSA against the stored signer.
- [setSigner and setState](https://etherscan.io/address/0xc27e29c9f4147c750d5e9f521d638ff6a6220088#code) replace the signer and reopen the sale; only the owner can call them.
- The state is Pause; the owner is [0x34Ea…E445](https://etherscan.io/address/0x34ea603dba3aa05efa49a30dd907d0e1763ee445), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/Paragons.sol, line 71) recovers a signer on line 72 and tests it on line 72 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Paragons.sol, line 160) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getState() is 3 (Pause) and both presaleMint (line 98) and mint (line 115) need PreSale or Sale. The owner, an account without code that has sent transactions, can reopen either with setState (line 79); the path is not closed for good. Supply leaves room (2667 of 9424).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused sale and the owner's way to reopen it; migration notice and rating stand.
