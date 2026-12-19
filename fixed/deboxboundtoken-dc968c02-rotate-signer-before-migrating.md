---
id: deboxboundtoken-dc968c02-rotate-signer-before-migrating
format: 2
title: 'DeBoxBoundToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc968c02db6b9eda63e53148f278c9b2520f1906'
  name: DeBoxBoundToken
  code: verified
  code_url: https://etherscan.io/address/0xdc968c02db6b9eda63e53148f278c9b2520f1906#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7393c2ed462ce04d5c923bf7e8953be7d7c736ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignOwner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdc968c02db6b9eda63e53148f278c9b2520f1906'
  file: guardians/debox_bound_token_v2.sol
  line: 51
  has: require(ECDSA.recover(message, signature) == _signOwner, "The signature is invalid");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdc968c02db6b9eda63e53148f278c9b2520f1906'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdc968c02db6b9eda63e53148f278c9b2520f1906'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdc968c02db6b9eda63e53148f278c9b2520f1906'
  file: guardians/debox_bound_token_v2.sol
  line: 34
  has: function setSignOwner
  says: setSignOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdc968c02db6b9eda63e53148f278c9b2520f1906'
  fn: _signOwner()(address)
  is: '0xd08c9972602d310f9f126918c45c4afe5b3d8f63'
  says: The signer it keeps in storage is 0xd08c9972602d310f9f126918c45c4afe5b3d8f63 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd08c9972602d310f9f126918c45c4afe5b3d8f63'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (line 51) checks ECDSA.recover only against stored _signOwner, has no 1271 path; owner-only setSignOwner (line 34) replaces it; the signer 0xd08c\u20268f63 has no code at the block"
  claims: "b4052c3fa350f85363070aae2c4dbe4febfdd3ab8f150ea409848b412f2d59c7"
related: []
---

## What happens

DeBoxBoundToken accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignOwner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xdc968c02db6b9eda63e53148f278c9b2520f1906#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignOwner](https://etherscan.io/address/0xdc968c02db6b9eda63e53148f278c9b2520f1906#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd08c…8f63](https://etherscan.io/address/0xd08c9972602d310f9f126918c45c4afe5b3d8f63), an account without code.

## Reviewer notes

### Mechanism

mint (guardians/debox_bound_token_v2.sol, line 49) recovers a signer on line 51 and tests it on line 51 against the signer it keeps in storage (_signOwner() returns 0xd08c9972602d310f9f126918c45c4afe5b3d8f63). Neither isValidSignature selector is in the code, so that account is never asked. setSignOwner (guardians/debox_bound_token_v2.sol, line 34) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
