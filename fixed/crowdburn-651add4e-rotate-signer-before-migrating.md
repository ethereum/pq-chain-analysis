---
id: crowdburn-651add4e-rotate-signer-before-migrating
format: 2
title: 'CrowdBurn: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x651add4e0c0262843c28125771aac81d189539df'
  name: CrowdBurn
  code: verified
  code_url: https://etherscan.io/address/0x651add4e0c0262843c28125771aac81d189539df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8324bdef2f30e08e368f2fa2f14143cdca77423d'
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
  source: '0x651add4e0c0262843c28125771aac81d189539df'
  file: contracts/CrowdBurn.sol
  line: 58
  has: address signer = recoverSigner(msg.sender, burnIds, evolveIds, "burn2", signature);
  says: burn2 recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x651add4e0c0262843c28125771aac81d189539df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x651add4e0c0262843c28125771aac81d189539df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x651add4e0c0262843c28125771aac81d189539df'
  file: contracts/CrowdBurn.sol
  line: 59
  has: if (signer != signerAddress) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x651add4e0c0262843c28125771aac81d189539df'
  file: contracts/CrowdBurn.sol
  line: 41
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x651add4e0c0262843c28125771aac81d189539df'
  fn: signerAddress()(address)
  is: '0x5c5f8c9edae93b1545b17ccd5f047392a93f79fd'
  says: The signer it keeps in storage is 0x5c5f8c9edae93b1545b17ccd5f047392a93f79fd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5c5f8c9edae93b1545b17ccd5f047392a93f79fd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burn2 checks ECDSA.recover against the stored signerAddress (lines 58-59), and onlyOwner setSignerAddress (line 41) replaces it. The signer 0x5c5f\u202679fd has no code and there is no ERC-1271 path."
  claims: "161c8ae739bbda0dc654e13a98075625c084085ab8337f11836f47589dc34f0e"
related: []
---

## What happens

CrowdBurn accepts a call to burn2 only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [burn2](https://etherscan.io/address/0x651add4e0c0262843c28125771aac81d189539df#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x651add4e0c0262843c28125771aac81d189539df#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5c5f…79fd](https://etherscan.io/address/0x5c5f8c9edae93b1545b17ccd5f047392a93f79fd), an account without code.

## Reviewer notes

### Mechanism

burn2 (contracts/CrowdBurn.sol, line 57) recovers a signer on line 58 and tests it on line 59 against the signer it keeps in storage (signerAddress() returns 0x5c5f8c9edae93b1545b17ccd5f047392a93f79fd). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/CrowdBurn.sol, line 41) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
