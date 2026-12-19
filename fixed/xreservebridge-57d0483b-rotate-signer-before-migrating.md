---
id: xreservebridge-57d0483b-rotate-signer-before-migrating
format: 2
title: 'XReserveBridge: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57d0483bf35e66c965dc5363bfc73ec192722fb3'
  name: XReserveBridge
  code: verified
  code_url: https://etherscan.io/address/0x57d0483bf35e66c965dc5363bfc73ec192722fb3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad938b235df9db4aad9963f84b451d834a871153'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x57d0483bf35e66c965dc5363bfc73ec192722fb3'
  file: ethereum/contracts/XReserveBridge.sol
  line: 73
  has: if (_signerAddress != ECDSA.recover(hash, signature)) {
  says: fundsInXReserve recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x57d0483bf35e66c965dc5363bfc73ec192722fb3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x57d0483bf35e66c965dc5363bfc73ec192722fb3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x57d0483bf35e66c965dc5363bfc73ec192722fb3'
  file: ethereum/contracts/XReserveBridge.sol
  line: 145
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x57d0483bf35e66c965dc5363bfc73ec192722fb3'
  fn: getSignerAddress()(address)
  is: '0xad938b235df9db4aad9963f84b451d834a871153'
  says: The signer it keeps in storage is 0xad938b235df9db4aad9963f84b451d834a871153 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xad938b235df9db4aad9963f84b451d834a871153'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: fundsInXReserve (XReserveBridge.sol:73) checks only the stored signer 0xad93\u20261153, which has no code; the bytecode has no 1271 selector; the live owner can change the signer with setSignerAddress (line 145)."
  claims: "973c604485be2189d586d66d487a7881ee5599df4605406c080c5c0b13c4ab15"
related: []
---

## What happens

XReserveBridge accepts a call to fundsInXReserve only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x57d0483bf35e66c965dc5363bfc73ec192722fb3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x57d0483bf35e66c965dc5363bfc73ec192722fb3#code) changes the signer; only the owner can call it.
- The signer at the block is [0xad93…1153](https://etherscan.io/address/0xad938b235df9db4aad9963f84b451d834a871153), an account without code.

## Reviewer notes

### Mechanism

fundsInXReserve (ethereum/contracts/XReserveBridge.sol, line 61) recovers a signer on line 73 and tests it on line 73 against the signer it keeps in storage (getSignerAddress() returns 0xad938b235df9db4aad9963f84b451d834a871153). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (ethereum/contracts/XReserveBridge.sol, line 145) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
