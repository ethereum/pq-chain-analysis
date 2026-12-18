---
id: distributerewards-0dcb6691-rotate-signer-before-migrating
format: 2
title: 'DistributeRewards: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dcb6691e768457469899c97ac1ab9308a03950e'
  name: DistributeRewards
  code: verified
  code_url: https://etherscan.io/address/0x0dcb6691e768457469899c97ac1ab9308a03950e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e1117676a2904828fc5c0fa89b56808243f516c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x0dcb6691e768457469899c97ac1ab9308a03950e'
  file: DistributeRewards.sol
  line: 933
  has: address signer = ECDSA.recover(hash, input.v, input.r, input.s);
  says: _verifyInputSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0dcb6691e768457469899c97ac1ab9308a03950e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0dcb6691e768457469899c97ac1ab9308a03950e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0dcb6691e768457469899c97ac1ab9308a03950e'
  file: DistributeRewards.sol
  line: 934
  has: require(signers[signer], 'Input signature error');
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0dcb6691e768457469899c97ac1ab9308a03950e'
  file: DistributeRewards.sol
  line: 902
  has: function grantRole
  says: grantRole changes who may sign
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyInputSignature (lines 933-934) recovers with ECDSA and requires signers[signer]; no 1271 selector; grantRole (onlyOwner, line 902) sets signers; owner is a live EOA."
  claims: "8fd36f312e30c4d4b3822c52af0f27ad3fd2d3f206bbb3aa89bf48e45794b6c9"
related: []
---

## What happens

DistributeRewards checks an ECDSA signature in _verifyInputSignature and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [_verifyInputSignature](https://etherscan.io/address/0x0dcb6691e768457469899c97ac1ab9308a03950e#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x0dcb6691e768457469899c97ac1ab9308a03950e#code) changes who may sign (through _grantRole); only the owner can call it.

## Reviewer notes

### Mechanism

_verifyInputSignature (DistributeRewards.sol, line 930) recovers a signer on line 933 and tests it on line 934 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _grantRole (DistributeRewards.sol, line 910) writes it, called by grantRole. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
