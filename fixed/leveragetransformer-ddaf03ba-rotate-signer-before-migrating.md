---
id: leveragetransformer-ddaf03ba-rotate-signer-before-migrating
format: 2
title: Trusted signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A key marked trusted is swapped by an owner-only setter; swap it before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  name: LeverageTransformer
  code: verified
  code_url: https://etherscan.io/address/0xddaf03ba17a63ddc395e01a170d5d57c9fc91656#code
  copies: 3
  family: 6b1b75565a3235888687cddeb67c018c
  upgradeable: 'no'
  admin: '0xc5f5e4e6dbd759a9ac9890de04035b792af641c3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  file: contracts/rb8.sol
  line: 182
  has: contract LeverageTransformer is
  says: the contract name
  for:
  - name
- id: flash
  source: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  file: contracts/rb8.sol
  line: 313
  has: function flashLeverageMint(
  says: the signed entry
  for:
  - what
- id: recover
  source: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  file: contracts/rb8.sol
  line: 437
  has: address signer = ecrecover(hash, v, r, s);
  says: ecrecover recovers the signer
  for:
  - evidence-1
  - what
- id: gate
  source: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  file: contracts/rb8.sol
  line: 438
  has: '!isTrustedSigner[signer]'
  says: the signer must be trusted
  for:
  - evidence-1
  - what
- id: setter
  source: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  file: contracts/rb8.sol
  line: 293
  has: function setTrustedSigner(address signer, bool status) external onlyOwner {
  says: the setter and its guard
  for:
  - justification
  - what
- id: trusted
  call: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  fn: isTrustedSigner(address)(bool)
  args:
  - '0xcc9d59f25cf2f110042a3b85b824030ed7cf154c'
  is: 'true'
  says: this address is trusted
  for:
  - justification
  - what
- id: nocode
  code: '0xcc9d59f25cf2f110042a3b85b824030ed7cf154c'
  is: empty
  says: the trusted signer has no code
  for:
  - what
- id: nonce
  nonce: '0xcc9d59f25cf2f110042a3b85b824030ed7cf154c'
  is: 0
  says: the trusted signer has sent no transaction
  for:
  - what
- id: paused
  call: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  fn: paused()(bool)
  is: 'false'
  says: paused reads false
  for:
  - what
- id: usdc
  call: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  fn: usdc()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: usdc reads this address
  for:
  - what
- id: supp
  call: '0xddaf03ba17a63ddc395e01a170d5d57c9fc91656'
  fn: isSupportedToken(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 'false'
  says: isSupportedToken for it reads false
  for:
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
- who: r-0xddaf03ba, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A key marked trusted is swapped by an owner-only setter; swap it before
    its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: name, flashLeverageMint, ecrecover at line 437, isTrustedSigner gate at 438, onlyOwner setter at 293, trusted signer true/no code/nonce 0, paused false, isSupportedToken(usdc) false all read by checks. The card states the guard state it read (paused false; usdc unsupported) without claiming live or closed."
  claims: "91d931c67f170a61bc5c29f0d7bbf7ca908b11b408d9681fc81ade8f2ff5f16c"
related: []
---

## What happens

flashLeverageMint recovers a signature with ecrecover and requires the signer to be marked in isTrustedSigner. The trusted signer read has no code and no transactions. setTrustedSigner is onlyOwner. paused() reads false; isSupportedToken reads false for usdc().

## Evidence

- [The signature check](https://etherscan.io/address/0xddaf03ba17a63ddc395e01a170d5d57c9fc91656#code) recovers with ecrecover and tests isTrustedSigner.

## Reviewer notes

### Mechanism

recover and gate show the recovery and the trusted-signer test; setter shows the owner-only setter; trusted, nocode and nonce read the signer found as the constructor argument.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: recover and gate show ecrecover then isTrustedSigner; no other check was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
