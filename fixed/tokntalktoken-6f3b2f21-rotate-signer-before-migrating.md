---
id: tokntalktoken-6f3b2f21-rotate-signer-before-migrating
format: 2
title: 'ToknTalkToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db'
  name: ToknTalkToken
  code: verified
  code_url: https://etherscan.io/address/0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db'
  file: ToknTalkToken.sol
  line: 65
  has: require(ecrecover(hash, v, r, s) == mintSigner);
  says: mintUsingSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db'
  file: ToknTalkToken.sol
  line: 101
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db'
  fn: mintSigner()(address)
  is: '0x6f3b2f1f6a5e4fcabbca91c1a3118d201e18a9b9'
  says: The signer it keeps in storage is 0x6f3b2f1f6a5e4fcabbca91c1a3118d201e18a9b9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6f3b2f1f6a5e4fcabbca91c1a3118d201e18a9b9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintUsingSignature requires ecrecover == stored mintSigner (line 65), no 1271 selector; setMintSigner (line 101) replaces it; signer 0x6f3b\u2026a9b9 has no code at the block."
  claims: "6ec7fbb82c2d99e082f534a86029026e57dd8ee477001295a71b0ce5ddb0d807"
related: []
---

## What happens

ToknTalkToken accepts a call to mintUsingSignature only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMintSigner changes the signer.

## Evidence

- [mintUsingSignature](https://etherscan.io/address/0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner](https://etherscan.io/address/0x6f3b2f2100875409c5c011bc3bb97ea6e0f671db#code) changes the signer.
- The signer at the block is [0x6f3b…a9b9](https://etherscan.io/address/0x6f3b2f1f6a5e4fcabbca91c1a3118d201e18a9b9), an account without code.

## Reviewer notes

### Mechanism

mintUsingSignature (ToknTalkToken.sol, line 52) recovers a signer on line 65 and tests it on line 65 against the signer it keeps in storage (mintSigner() returns 0x6f3b2f1f6a5e4fcabbca91c1a3118d201e18a9b9). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (ToknTalkToken.sol, line 101) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
