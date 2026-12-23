---
id: test4-b85941da-rotate-signer-before-migrating
format: 2
title: 'Test4: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb85941da58abf241073b560f9d0939dda75754bb'
  name: Test4
  code: verified
  code_url: https://etherscan.io/address/0xb85941da58abf241073b560f9d0939dda75754bb#code
  copies: 1
  admin: '0x15731f40c4c5ecd43942bfca76d638ed9a43b963'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb85941da58abf241073b560f9d0939dda75754bb'
  file: contracts/Test4.sol
  line: 86
  has: ).toEthSignedMessageHash().recover(sig);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb85941da58abf241073b560f9d0939dda75754bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb85941da58abf241073b560f9d0939dda75754bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb85941da58abf241073b560f9d0939dda75754bb'
  file: contracts/Test4.sol
  line: 88
  has: if (sigRecover != signer) revert InvalidSignerError();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb85941da58abf241073b560f9d0939dda75754bb'
  file: contracts/Test4.sol
  line: 131
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb85941da58abf241073b560f9d0939dda75754bb'
  fn: signer()(address)
  is: '0x1f8b54af6a505c922108d9eb451587a895ae2e35'
  says: The signer it keeps in storage is 0x1f8b54af6a505c922108d9eb451587a895ae2e35 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1f8b54af6a505c922108d9eb451587a895ae2e35'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint recovers with ECDSA (Test4.sol:86) and compares the result to the stored signer (line 88), with no ERC-1271 path; owner-only setSignerWallet (line 131) can replace it; the signer has no code."
  claims: "08dfed81b06f92fec0884a34dd8603f27ac3d8bb09422a72c2bf69b41aa04152"
related: []
---

## What happens

Test4 accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerWallet changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xb85941da58abf241073b560f9d0939dda75754bb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet](https://etherscan.io/address/0xb85941da58abf241073b560f9d0939dda75754bb#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1f8b…2e35](https://etherscan.io/address/0x1f8b54af6a505c922108d9eb451587a895ae2e35), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/Test4.sol, line 78) recovers a signer on line 86 and tests it on line 88 against the signer it keeps in storage (signer() returns 0x1f8b54af6a505c922108d9eb451587a895ae2e35). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/Test4.sol, line 131) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
