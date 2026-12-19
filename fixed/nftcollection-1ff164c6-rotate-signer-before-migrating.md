---
id: nftcollection-1ff164c6-rotate-signer-before-migrating
format: 2
title: 'NFTCollection: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ff164c69393fd603c358687c56d8c52c5c074cf'
  name: NFTCollection
  code: verified
  code_url: https://etherscan.io/address/0xbeca344c6c1a38f40eb1984392b0a81cee8b0656#code
  proxy_of: '0xbeca344c6c1a38f40eb1984392b0a81cee8b0656'
  copies: 2
  family: f003137ce4721a843c7622f082826720
  upgradeable: 'yes'
  admin: '0x16822260e87449728bbef0bbcdeb4c2a075ffe91'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setPlatformWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbeca344c6c1a38f40eb1984392b0a81cee8b0656'
  file: contracts/libs/MintLib.sol
  line: 27
  has: address signer = digest.recover(signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbeca344c6c1a38f40eb1984392b0a81cee8b0656'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbeca344c6c1a38f40eb1984392b0a81cee8b0656'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbeca344c6c1a38f40eb1984392b0a81cee8b0656'
  file: contracts/libs/MintLib.sol
  line: 28
  has: if (signer != platformWallet) revert InvalidPlatformSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbeca344c6c1a38f40eb1984392b0a81cee8b0656'
  file: contracts/NFTCollection.sol
  line: 240
  has: function setPlatformWallet
  says: setPlatformWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1ff164c69393fd603c358687c56d8c52c5c074cf'
  fn: platformWallet()(address)
  is: '0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd'
  says: The signer it keeps in storage is 0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: MintLib.sol:27-28 recovers the signer by ECDSA and checks it against the stored platformWallet; no 1271 selector; setPlatformWallet (line 240) rotates it; the signer 0xdead\u202656fd has no code."
  claims: "c854c52298d01b1f3cb8ad2a5aa011bfe7ce7ec48d29ccb47d69656a0b496731"
related: []
---

## What happens

NFTCollection checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setPlatformWallet changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0xbeca344c6c1a38f40eb1984392b0a81cee8b0656#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPlatformWallet](https://etherscan.io/address/0xbeca344c6c1a38f40eb1984392b0a81cee8b0656#code) changes the signer.
- The signer at the block is [0xdead…56fd](https://etherscan.io/address/0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/libs/MintLib.sol, line 26) recovers a signer on line 27 and tests it on line 28 against the signer it keeps in storage (platformWallet() returns 0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd). Neither isValidSignature selector is in the code, so that account is never asked. setPlatformWallet (contracts/NFTCollection.sol, line 240) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
