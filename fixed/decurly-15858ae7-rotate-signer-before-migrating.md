---
id: decurly-15858ae7-rotate-signer-before-migrating
format: 2
title: 'Decurly: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15858ae7f7c37969fe667e59c6757929e61b0399'
  name: Decurly
  code: verified
  code_url: https://etherscan.io/address/0x15858ae7f7c37969fe667e59c6757929e61b0399#code
  copies: 2
  family: d0aa6d3a81c1c673e1dcf37f53ee27db
  upgradeable: 'no'
  admin: '0xafbb7ebfd5ee005dbffce16d54540c91647d6643'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use addMinter so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x15858ae7f7c37969fe667e59c6757929e61b0399'
  file: Decurly.sol
  line: 333
  has: require(_minters[hashed.recover(v, r, s)] == true, "Error:Unsigned tx");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x15858ae7f7c37969fe667e59c6757929e61b0399'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x15858ae7f7c37969fe667e59c6757929e61b0399'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x15858ae7f7c37969fe667e59c6757929e61b0399'
  file: Decurly.sol
  line: 536
  has: function addMinter
  says: addMinter changes who may sign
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (Decurly.sol:333) accepts only a recovered address on _minters, has no 1271 path, and owner-only addMinter (line 536) can add a new signer; the owner is a live EOA (nonce 1978)."
  claims: "1956d2b1d03f3179358d160d6d7691b4dbd91177d6afb4d71a8e54bd27d430f8"
related: []
---

## What happens

Decurly accepts a call to mint only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addMinter changes who may sign.

## Evidence

- [mint](https://etherscan.io/address/0x15858ae7f7c37969fe667e59c6757929e61b0399#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addMinter](https://etherscan.io/address/0x15858ae7f7c37969fe667e59c6757929e61b0399#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

mint (Decurly.sol, line 307) recovers a signer on line 333 and tests it on line 333 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addMinter (Decurly.sol, line 536) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
