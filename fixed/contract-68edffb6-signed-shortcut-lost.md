---
id: contract-68edffb6-signed-shortcut-lost
format: 2
title: Perlevescava permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder with real code can still approve by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68edffb662f91bebce399eeb8ad478058ebd98aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x68edffb662f91bebce399eeb8ad478058ebd98aa#code
  proxy_of: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f55e82bf496e6f32554053805d4f3c17364e867'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and to call approve directly.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x68edffb662f91bebce399eeb8ad478058ebd98aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002e18de93e152b89ab8caa91bef55627349d2e4b5'
  says: the proxy runs the code at 0x2e18de93e152b89ab8caa91bef55627349d2e4b5
  for:
  - notes
- id: permit-sel
  selector: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: ecrec
  bytecode: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  has: 896001600160a01b0316816001600160a01b031614611124576040516325c0072360e11b
  says: permit compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner when
    they differ
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: no-pause
  selector: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  fn: paused()
  absent: true
  says: the code has no paused() switch
  for:
  - what
- id: approve-sel
  selector: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - justification
- id: approve-code
  bytecode: '0x2e18de93e152b89ab8caa91bef55627349d2e4b5'
  has: 5f336107b981858561125856
  says: approve passes the caller as owner to the internal approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-68edffb6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Perlevescava (PERL) permit is ECDSA-only (bytecode), direct approve
    open; candidate on unverified code. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a6014eb89859069db0347939b8bef1511e071a5e3165fda43139a80e8a5ea500"
related: []
---

## What happens

PERL's permit recovers the signer with ECDSA and requires it to be the holder; it never asks the holder's account through ERC-1271. Permit has no pause. A holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x2e18de93e152b89ab8caa91bef55627349d2e4b5#code) reverts unless the ECDSA signer equals the holder; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy 0x68edffb662f91bebce399eeb8ad478058ebd98aa delegates to 0x2e18de93e152b89ab8caa91bef55627349d2e4b5 (EIP-1967 slot), unverified code built from OpenZeppelin 5 upgradeable ERC20Permit. permit (selector 0xd505accf, entry 0x0fe6) checks the deadline, hashes the EIP-712 message, calls ECDSA tryRecover, which calls the ecrecover precompile with all remaining gas (0x1eb7), and at 0x10e0-0x1104 compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner (0x25c00723 shifted left by 1 = 0x4b800e46) when they differ. approve (0x095ea7b3) jumps to 0x07ac, which passes CALLER as the owner to _approve with no signature. The code holds no ERC-1271 selector and no paused() function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a pause or kill switch on permit: paused() is absent from the code.
- Ruled out: a fixed gas amount to the precompile: the recovery call passes GAS (all remaining gas); the other STATICCALLs read USDC (balanceOf, decimals) and are not recoveries.
- Ruled out: no copies are listed for this code in the dossier; the card covers this proxy only.

### Questions

- When was permit last used on this token? The address emitted no log in blocks 26,437,000 to 26,438,999, and earlier use needs a wider log read than this review may make.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
