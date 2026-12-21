---
id: ethdenverstaking-cf4301f7-rotate-signer-before-migrating
format: 2
title: 'ETHDenverStaking: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720'
  name: ETHDenverStaking
  code: verified
  code_url: https://etherscan.io/address/0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720#code
  copies: 1
  upgradeable: 'no'
  admin: '0x45e31da42ca045cff81d3ff983cd15055ba4b246'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setGrantSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720'
  file: ETHDenverStaking.sol
  line: 224
  has: address signer = hashMessage.toEthSignedMessageHash().recover(_signature);
  says: stake recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720'
  file: ETHDenverStaking.sol
  line: 226
  has: require(signer == grantSigner, "Signature is not valid");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720'
  file: ETHDenverStaking.sol
  line: 257
  has: function setGrantSigner
  says: setGrantSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720'
  fn: grantSigner()(address)
  is: '0x2506aee523668057e948bba2d4ec84f7d14b6003'
  says: The signer it keeps in storage is 0x2506aee523668057e948bba2d4ec84f7d14b6003 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2506aee523668057e948bba2d4ec84f7d14b6003'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: stake checks the recovered signer against stored grantSigner (lines 224/226), no 1271 path; signer 0x2506 has no code; setGrantSigner is owner-only and the owner is a live EOA."
  claims: "cc8242cb838b23d745a6acaaa922ad15a89f901ab7d91099242fbe77af06ae00"
related: []
---

## What happens

ETHDenverStaking accepts a call to stake only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setGrantSigner changes the signer.

## Evidence

- [stake](https://etherscan.io/address/0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setGrantSigner](https://etherscan.io/address/0xcf4301f7f4315e98b6ecdc5df67d18f68c1e7720#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2506…6003](https://etherscan.io/address/0x2506aee523668057e948bba2d4ec84f7d14b6003), an account without code.

## Reviewer notes

### Mechanism

stake (ETHDenverStaking.sol, line 222) recovers a signer on line 224 and tests it on line 226 against the signer it keeps in storage (grantSigner() returns 0x2506aee523668057e948bba2d4ec84f7d14b6003). Neither isValidSignature selector is in the code, so that account is never asked. setGrantSigner (ETHDenverStaking.sol, line 257) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
