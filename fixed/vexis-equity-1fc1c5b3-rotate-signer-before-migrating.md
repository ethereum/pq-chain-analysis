---
id: vexis-equity-1fc1c5b3-rotate-signer-before-migrating
format: 2
title: 'Vexis_Equity: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf'
  name: Vexis_Equity
  code: verified
  code_url: https://etherscan.io/address/0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1265ddf188e598a7d638df5b6fec43a5d7b6ec0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSign_address before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf'
  file: Vexis_20251016/12_Equity.sol
  line: 189
  has: signer = ecrecover(keyHash,v,r,s);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf'
  file: Vexis_20251016/12_Equity.sol
  line: 190
  has: require(signer==sign_address,"Verification failed");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf'
  file: Vexis_20251016/12_Equity.sol
  line: 142
  has: function setSign_address
  says: setSign_address changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf'
  fn: sign_address()(address)
  is: '0xf9ace30d3b01b76521f2e40298a3dead72b1b7c3'
  says: The signer it keeps in storage is 0xf9ace30d3b01b76521f2e40298a3dead72b1b7c3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf9ace30d3b01b76521f2e40298a3dead72b1b7c3'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature ecrecovers (line 189) and requires the stored sign_address (line 190), no 1271 selector; owner-only setSign_address (line 142) rotates it; the signer has no code."
  claims: "ba2c740a2d00c673d4f3fe270735b4376f6025c9c126a773845e4577eebaa7cc"
related: []
---

## What happens

Vexis_Equity accepts a call to verifySignature only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSign_address changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSign_address](https://etherscan.io/address/0x1fc1c5b3441690a5fcd9d7f1dae55174ab3b15cf#code) changes the signer.
- The signer at the block is [0xf9ac…b7c3](https://etherscan.io/address/0xf9ace30d3b01b76521f2e40298a3dead72b1b7c3), an account without code.

## Reviewer notes

### Mechanism

verifySignature (Vexis_20251016/12_Equity.sol, line 167) recovers a signer on line 189 and tests it on line 190 against the signer it keeps in storage (sign_address() returns 0xf9ace30d3b01b76521f2e40298a3dead72b1b7c3). Neither isValidSignature selector is in the code, so that account is never asked. setSign_address (Vexis_20251016/12_Equity.sol, line 142) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
