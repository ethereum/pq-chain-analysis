---
id: metamartiannftminter-ff0447d1-rotate-signer-before-migrating
format: 2
title: 'MetaMartianNFTMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff0447d108ebeda78d89ae48ff40def5a2865cd3'
  name: MetaMartianNFTMinter
  code: verified
  code_url: https://etherscan.io/address/0xff0447d108ebeda78d89ae48ff40def5a2865cd3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09e3af9e3f775a7f745e34a8346b026e73579779'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xff0447d108ebeda78d89ae48ff40def5a2865cd3'
  file: contracts/MetaMartianNFTMinter.sol
  line: 55
  has: address sigSigner = hash.recover(sig);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff0447d108ebeda78d89ae48ff40def5a2865cd3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff0447d108ebeda78d89ae48ff40def5a2865cd3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xff0447d108ebeda78d89ae48ff40def5a2865cd3'
  file: contracts/MetaMartianNFTMinter.sol
  line: 56
  has: require(sigSigner == signer, "!sig");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xff0447d108ebeda78d89ae48ff40def5a2865cd3'
  file: contracts/MetaMartianNFTMinter.sol
  line: 80
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xff0447d108ebeda78d89ae48ff40def5a2865cd3'
  fn: signer()(address)
  is: '0x7e9e166eec3affe3bd2b1175849f73d6eb53bafe'
  says: The signer it keeps in storage is 0x7e9e166eec3affe3bd2b1175849f73d6eb53bafe at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7e9e166eec3affe3bd2b1175849f73d6eb53bafe'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint recovers via ECDSA and requires a match with the stored signer (lines 55-56), no 1271 selector; owner-only updateSigner (line 80) rotates it; signer 0x7e9e\u2026bafe has no code"
  claims: "9c615d4ee5380d69fd8b49b4547dac40309c50ee97bf3139175b266fd0a8d736"
related: []
---

## What happens

MetaMartianNFTMinter accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xff0447d108ebeda78d89ae48ff40def5a2865cd3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xff0447d108ebeda78d89ae48ff40def5a2865cd3#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7e9e…bafe](https://etherscan.io/address/0x7e9e166eec3affe3bd2b1175849f73d6eb53bafe), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MetaMartianNFTMinter.sol, line 43) recovers a signer on line 55 and tests it on line 56 against the signer it keeps in storage (signer() returns 0x7e9e166eec3affe3bd2b1175849f73d6eb53bafe). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/MetaMartianNFTMinter.sol, line 80) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
