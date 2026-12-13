---
id: multisigwalletproxy-eaabdfbc-signed-shortcut-lost
format: 2
title: MultiSigWalletProxy owners lose signed confirmation on taking real code
status: confirmed
severity: INFORMATIONAL
justification: An owner whose account takes real code loses only the signed path; it can still confirm by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74'
  name: MultiSigWalletProxy
  code: verified
  code_url: https://etherscan.io/address/0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74#code
  copies: 32
  family: ac6dda8cbb1f6e19498534e48949fcd8
value:
  usd: 54136
  basis: held
activity: {}
impact: liveness
action: Before an owner's account moves to real code, have it confirm through confirmTransaction, or swap the key
  with replaceOwner.
evidence_level: source
checks:
- id: recover
  source: '0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74'
  file: MultiSigWalletImplementation.sol
  line: 485
  has: address currentOwner = ecrecover(digest, v, r, s);
  says: batchSignature recovers each signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74'
  file: MultiSigWalletImplementation.sol
  line: 488
  has: isOwner[currentOwner] && signer == currentOwner
  says: the recovered address must be on the owner list
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74'
  file: MultiSigWalletImplementation.sol
  lines:
  - 227
  - 236
  has: ownerExists(msg.sender)
  says: confirmTransaction lets any owner confirm by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replace
  source: '0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74'
  file: MultiSigWalletImplementation.sol
  line: 187
  has: function replaceOwner
  says: replaceOwner swaps an owner key
  for:
  - action
- id: required
  call: '0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74'
  fn: required()(uint256)
  is: '3'
  says: three confirmations are needed
  for:
  - what
- id: signer-code
  code: '0x3b5e729537a607480f64e97658e678df03aab4be'
  is: empty
  says: this owner has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchSignature ecrecover (line 485) must match an owner (line 488), no ERC-1271; confirmTransaction (line 227) still lets an owner confirm directly, which is PQ-19."
  claims: "195f752b16579d38e7d3b2933e565abb9c421e6f8c80be22ef19bfd839f04659"
related: []
---

## What happens

batchSignature runs a transaction once enough owners sign it with ECDSA. An owner whose account takes real code stops counting there, but can still confirm by calling confirmTransaction itself. Owner 0x3b5e…b4be is an account without code.

## Evidence

- [batchSignature](https://etherscan.io/address/0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74#code) accepts a recovered address only if it is on the owner list.
- [confirmTransaction](https://etherscan.io/address/0xeaabdfbcdce1d38b26006f61c3e0fa5bca91ed74#code) lets an owner confirm by calling directly.

## Reviewer notes

### Mechanism

batchSignature (MultiSigWalletImplementation.sol, line 464) recovers each signer on line 485 and requires it on the owner list (line 488); no ERC-1271 path. confirmTransaction (line 227) accepts any msg.sender on the owner list, so an owner with real code still confirms directly. replaceOwner swaps a key through the wallet itself. Proxy slot 0 holds the implementation, the same one the parent card's address uses.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: The parent card (0x139cfd93…) files this code as PQ-17; here the direct confirmTransaction path shows PQ-19. Same implementation at both.
- Ruled out: ERC-1271: batchSignature has none (lines 464-508).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
