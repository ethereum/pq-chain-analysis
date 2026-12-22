---
id: doors-aa727f77-rotate-signer-before-migrating
format: 2
title: 'Doors: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa727f77e0e9954582d24878d2d7a9872d137b07'
  name: Doors
  code: verified
  code_url: https://etherscan.io/address/0xaa727f77e0e9954582d24878d2d7a9872d137b07#code
  copies: 1
  upgradeable: 'no'
  admin: '0x288b037b777749a01f3168ff8c30efcce9ce3e85'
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
  source: '0xaa727f77e0e9954582d24878d2d7a9872d137b07'
  file: Doors.sol
  line: 858
  has: signerAdress == hash.toEthSignedMessageHash().recover(signature),
  says: validateUsingECDASignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaa727f77e0e9954582d24878d2d7a9872d137b07'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaa727f77e0e9954582d24878d2d7a9872d137b07'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xaa727f77e0e9954582d24878d2d7a9872d137b07'
  file: Doors.sol
  line: 902
  has: function setSignerAddress
  says: setSignerAddress changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Doors.sol:858 compares ECDSA recover with stored signerAdress, no 1271 selector in bytecode; setSignerAddress (line 902) is onlyOwner and owner is a live EOA (nonce 128)."
  claims: "f5adae9f0dae70f07ea39787d2a8863dafd55c429052a959cf5157ba0a4b0127"
related: []
---

## What happens

Doors checks an ECDSA signature in validateUsingECDASignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [validateUsingECDASignature](https://etherscan.io/address/0xaa727f77e0e9954582d24878d2d7a9872d137b07#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xaa727f77e0e9954582d24878d2d7a9872d137b07#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

validateUsingECDASignature (Doors.sol, line 851) recovers a signer on line 858 and tests it on line 858 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (Doors.sol, line 902) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
