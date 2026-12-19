---
id: kooltocollect-5c11c6d2-rotate-signer-before-migrating
format: 2
title: 'KOOLToCollect: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8'
  name: KOOLToCollect
  code: verified
  code_url: https://etherscan.io/address/0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8'
  file: contracts/KOOLToCollect.sol
  line: 286
  has: ).toEthSignedMessageHash().recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8'
  file: contracts/KOOLToCollect.sol
  line: 152
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8'
  fn: signer()(address)
  is: '0xc657e1a4d26abbb099aa5042231c44bc73812a95'
  says: The signer it keeps in storage is 0xc657e1a4d26abbb099aa5042231c44bc73812a95 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc657e1a4d26abbb099aa5042231c44bc73812a95'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (KOOLToCollect.sol:286) compares an ECDSA recovery with the stored signer; no 1271 selector; setSigner (line 152) replaces it; signer 0xc657\u20262a95 has no code."
  claims: "945beebea439b7fb404f4f005f33d4dd1b84a82a8fa9feadb5e5f66717732a98"
related: []
---

## What happens

KOOLToCollect checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x5c11c6d20e263eb9d4818fe4fa1475698eca3db8#code) changes the signer.
- The signer at the block is [0xc657…2a95](https://etherscan.io/address/0xc657e1a4d26abbb099aa5042231c44bc73812a95), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/KOOLToCollect.sol, line 273) recovers a signer on line 286 and tests it on line 286 against the signer it keeps in storage (signer() returns 0xc657e1a4d26abbb099aa5042231c44bc73812a95). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/KOOLToCollect.sol, line 152) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
