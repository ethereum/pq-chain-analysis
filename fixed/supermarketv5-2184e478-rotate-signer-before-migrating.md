---
id: supermarketv5-2184e478-rotate-signer-before-migrating
format: 2
title: 'SuperMarketV5: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2184e4780ae760af1b662fb80e52cec9b5e2b819'
  name: SuperMarketV5
  code: verified
  code_url: https://etherscan.io/address/0x2184e4780ae760af1b662fb80e52cec9b5e2b819#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e95775aa9440c47846514addd942e95bb438f02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMemeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2184e4780ae760af1b662fb80e52cec9b5e2b819'
  file: SuperMarketV5.sol
  line: 2026
  has: require(_verify(d,signature)==SuprMktSigner,"SIGN:04");//"Invalid Signature!");
  says: superBet recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2184e4780ae760af1b662fb80e52cec9b5e2b819'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2184e4780ae760af1b662fb80e52cec9b5e2b819'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2184e4780ae760af1b662fb80e52cec9b5e2b819'
  file: SuperMarketV5.sol
  line: 2207
  has: function setMemeSigner
  says: setMemeSigner changes the signer
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: superBet line 2026 requires ECDSA recovery to stored SuprMktSigner with no 1271 path; setMemeSigner (line 2207) replaces it, reachable via a live owner who can setAdmin."
  claims: "e47421477a75dbf81695db14c3ece230e3544da43b448d38a982066d1ce618a5"
related: []
---

## What happens

SuperMarketV5 accepts a call to superBet only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMemeSigner changes the signer.

## Evidence

- [superBet](https://etherscan.io/address/0x2184e4780ae760af1b662fb80e52cec9b5e2b819#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMemeSigner](https://etherscan.io/address/0x2184e4780ae760af1b662fb80e52cec9b5e2b819#code) changes the signer; only a role holder can call it.

## Reviewer notes

### Mechanism

superBet (SuperMarketV5.sol, line 1998) recovers a signer on line 2026 and tests it on line 2026 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setMemeSigner (SuperMarketV5.sol, line 2207) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
