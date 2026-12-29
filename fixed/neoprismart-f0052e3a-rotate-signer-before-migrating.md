---
id: neoprismart-f0052e3a-rotate-signer-before-migrating
format: 2
title: 'NeoPrismArt: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c'
  name: NeoPrismArt
  code: verified
  code_url: https://etherscan.io/address/0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Replace the signer with setClaimSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c'
  file: project/contracts/NeoPrismArt.sol
  line: 156
  has: address signer = ECDSA.recover(digest, signature);
  says: claimArtNFT recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c'
  file: project/contracts/NeoPrismArt.sol
  line: 157
  has: require(signer == claimSigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c'
  file: project/contracts/NeoPrismArt.sol
  line: 96
  has: function setClaimSigner
  says: setClaimSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c'
  fn: claimSigner()(address)
  is: '0x958df8e683b05140eb97999a5b00be0ff06ef976'
  says: The signer it keeps in storage is 0x958df8e683b05140eb97999a5b00be0ff06ef976 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x958df8e683b05140eb97999a5b00be0ff06ef976'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

NeoPrismArt accepts a call to claimArtNFT only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setClaimSigner changes the signer.

## Evidence

- [claimArtNFT](https://etherscan.io/address/0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setClaimSigner](https://etherscan.io/address/0xf0052e3aac0be3210e0765e7d51cd828d0cafb8c#code) changes the signer.
- The signer at the block is [0x958d…f976](https://etherscan.io/address/0x958df8e683b05140eb97999a5b00be0ff06ef976), an account without code.

## Reviewer notes

### Mechanism

claimArtNFT (project/contracts/NeoPrismArt.sol, line 130) recovers a signer on line 156 and tests it on line 157 against the signer it keeps in storage (claimSigner() returns 0x958df8e683b05140eb97999a5b00be0ff06ef976). Neither isValidSignature selector is in the code, so that account is never asked. setClaimSigner (project/contracts/NeoPrismArt.sol, line 96) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; 44 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: confirmed directly against the node that setClaimSigner reverts for a stranger (a parameterized custom error naming the caller); the setter is genuinely gated, not open as the mechanical pass's bare "refused" result might suggest. Holds.
