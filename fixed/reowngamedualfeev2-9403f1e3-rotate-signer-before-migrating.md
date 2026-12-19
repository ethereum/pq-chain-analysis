---
id: reowngamedualfeev2-9403f1e3-rotate-signer-before-migrating
format: 2
title: 'ReownGameDualFeeV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9403f1e384211aa2441a519c2887c7cbec3c62ae'
  name: ReownGameDualFeeV2
  code: verified
  code_url: https://etherscan.io/address/0x9403f1e384211aa2441a519c2887c7cbec3c62ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d8d5190ec36a5a971b10b701f3e61c618f9ff59'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setScoreSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9403f1e384211aa2441a519c2887c7cbec3c62ae'
  file: ReownGameDualFeeV2.sol
  line: 299
  has: return ECDSA.recover(ethSigned, signature) == scoreSigner;
  says: _verifyScoreSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9403f1e384211aa2441a519c2887c7cbec3c62ae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9403f1e384211aa2441a519c2887c7cbec3c62ae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9403f1e384211aa2441a519c2887c7cbec3c62ae'
  file: ReownGameDualFeeV2.sol
  line: 249
  has: function setScoreSigner
  says: setScoreSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9403f1e384211aa2441a519c2887c7cbec3c62ae'
  fn: scoreSigner()(address)
  is: '0xf7ca2e4e520b4c041cd63579dcea7c3c76deb1ca'
  says: The signer it keeps in storage is 0xf7ca2e4e520b4c041cd63579dcea7c3c76deb1ca at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf7ca2e4e520b4c041cd63579dcea7c3c76deb1ca'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 299 compares ECDSA.recover only with the stored scoreSigner, and there is no ERC-1271 path. setScoreSigner (line 249, onlyOwner) replaces it. The signer 0xf7ca\u2026b1ca has no code."
  claims: "b69cf1703f2813cbabd6720e6faa0439c9f70592786536948583bdccff269b11"
related: []
---

## What happens

ReownGameDualFeeV2 checks an ECDSA signature in _verifyScoreSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setScoreSigner changes the signer.

## Evidence

- [_verifyScoreSignature](https://etherscan.io/address/0x9403f1e384211aa2441a519c2887c7cbec3c62ae#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setScoreSigner](https://etherscan.io/address/0x9403f1e384211aa2441a519c2887c7cbec3c62ae#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf7ca…b1ca](https://etherscan.io/address/0xf7ca2e4e520b4c041cd63579dcea7c3c76deb1ca), an account without code.

## Reviewer notes

### Mechanism

_verifyScoreSignature (ReownGameDualFeeV2.sol, line 285) recovers a signer on line 299 and tests it on line 299 against the signer it keeps in storage (scoreSigner() returns 0xf7ca2e4e520b4c041cd63579dcea7c3c76deb1ca). Neither isValidSignature selector is in the code, so that account is never asked. setScoreSigner (ReownGameDualFeeV2.sol, line 249) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
