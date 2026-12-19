---
id: yabumi-be1b7258-rotate-signer-before-migrating
format: 2
title: 'Yabumi: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe1b725826107229be9c713841eea8846f6722c6'
  name: Yabumi
  code: verified
  code_url: https://etherscan.io/address/0xbe1b725826107229be9c713841eea8846f6722c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b0a167a0b6800207c89544d2ebdc98dcdd33bec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignatureAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe1b725826107229be9c713841eea8846f6722c6'
  file: contracts/Yabumi.sol
  line: 71
  has: _signatureAddress == verifySignatureAddress(jointedId, v, r, s),
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbe1b725826107229be9c713841eea8846f6722c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbe1b725826107229be9c713841eea8846f6722c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbe1b725826107229be9c713841eea8846f6722c6'
  file: contracts/Yabumi.sol
  line: 182
  has: function setSignatureAddress
  says: setSignatureAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbe1b725826107229be9c713841eea8846f6722c6'
  fn: _signatureAddress()(address)
  is: '0x4b2cf297342df10b88ed57e55fc8de7e8448002a'
  says: The signer it keeps in storage is 0x4b2cf297342df10b88ed57e55fc8de7e8448002a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4b2cf297342df10b88ed57e55fc8de7e8448002a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks ecrecover against stored _signatureAddress (Yabumi.sol:71,144) with no ERC-1271 path; owner-only setSignatureAddress (line 182) rotates it; signer 0x4b2c\u2026002a has no code."
  claims: "a98dd77b68324d2529c6ac91b02e3744711286189c25d0ec4dcb257f2fe7f131"
related: []
---

## What happens

Yabumi accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignatureAddress changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xbe1b725826107229be9c713841eea8846f6722c6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureAddress](https://etherscan.io/address/0xbe1b725826107229be9c713841eea8846f6722c6#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4b2c…002a](https://etherscan.io/address/0x4b2cf297342df10b88ed57e55fc8de7e8448002a), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/Yabumi.sol, line 63) recovers a signer on line 71 and tests it on line 71 against the signer it keeps in storage (_signatureAddress() returns 0x4b2cf297342df10b88ed57e55fc8de7e8448002a). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureAddress (contracts/Yabumi.sol, line 182) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
