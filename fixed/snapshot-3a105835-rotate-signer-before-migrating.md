---
id: snapshot-3a105835-rotate-signer-before-migrating
format: 2
title: 'Snapshot: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a1058358dce3d313f94503f362814da0fe24a2b'
  name: Snapshot
  code: verified
  code_url: https://etherscan.io/address/0x3a1058358dce3d313f94503f362814da0fe24a2b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2a97c6ee7b546399521ea6a880456e756fceb557'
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
  source: '0x3a1058358dce3d313f94503f362814da0fe24a2b'
  file: contracts/Snapshot.sol
  line: 51
  has: address signer = _verify(voucher);
  says: redeem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3a1058358dce3d313f94503f362814da0fe24a2b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3a1058358dce3d313f94503f362814da0fe24a2b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3a1058358dce3d313f94503f362814da0fe24a2b'
  file: contracts/Snapshot.sol
  line: 52
  has: require(PORT4_SIGNER == signer, "Signature invalid or unauthorized");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3a1058358dce3d313f94503f362814da0fe24a2b'
  file: contracts/Snapshot.sol
  line: 80
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3a1058358dce3d313f94503f362814da0fe24a2b'
  fn: PORT4_SIGNER()(address)
  is: '0x95680d3701325e2bbb0fbae24cdb17da4fcf0f73'
  says: The signer it keeps in storage is 0x95680d3701325e2bbb0fbae24cdb17da4fcf0f73 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x95680d3701325e2bbb0fbae24cdb17da4fcf0f73'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: redeem compares ECDSA recovery to stored PORT4_SIGNER (Snapshot.sol:51-52), no 1271 selector; owner-only setSigner (line 80) rotates it; signer 0x9568\u20260f73 has no code"
  claims: "7eee61358a036180382283f3f2570101e1a24e3ad8ca772be648d287a3d8f032"
related: []
---

## What happens

Snapshot accepts a call to redeem only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [redeem](https://etherscan.io/address/0x3a1058358dce3d313f94503f362814da0fe24a2b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x3a1058358dce3d313f94503f362814da0fe24a2b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9568…0f73](https://etherscan.io/address/0x95680d3701325e2bbb0fbae24cdb17da4fcf0f73), an account without code.

## Reviewer notes

### Mechanism

redeem (contracts/Snapshot.sol, line 48) recovers a signer on line 51 and tests it on line 52 against the signer it keeps in storage (PORT4_SIGNER() returns 0x95680d3701325e2bbb0fbae24cdb17da4fcf0f73). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Snapshot.sol, line 80) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
