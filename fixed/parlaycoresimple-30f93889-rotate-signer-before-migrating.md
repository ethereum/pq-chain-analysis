---
id: parlaycoresimple-30f93889-rotate-signer-before-migrating
format: 2
title: 'ParlayCoreSimple: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30f93889675d1cdca42c58e4b99f97fe5e29e708'
  name: ParlayCoreSimple
  code: verified
  code_url: https://etherscan.io/address/0x30f93889675d1cdca42c58e4b99f97fe5e29e708#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9bcd3305d305747fed78ffa52def0d66dbee7e81'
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
  source: '0x30f93889675d1cdca42c58e4b99f97fe5e29e708'
  file: src/ParlayV1/ParlayCoreSimple.sol
  line: 196
  has: address recoveredSigner = ECDSA.recover(digest, v, r, s);
  says: createToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x30f93889675d1cdca42c58e4b99f97fe5e29e708'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x30f93889675d1cdca42c58e4b99f97fe5e29e708'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x30f93889675d1cdca42c58e4b99f97fe5e29e708'
  file: src/ParlayV1/ParlayCoreSimple.sol
  line: 197
  has: 'require(recoveredSigner == signer, "ParlayCore: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x30f93889675d1cdca42c58e4b99f97fe5e29e708'
  file: src/ParlayV1/ParlayCoreSimple.sol
  line: 479
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x30f93889675d1cdca42c58e4b99f97fe5e29e708'
  fn: signer()(address)
  is: '0x96d61432095c86ffb278345a93d0adde2e78828f'
  says: The signer it keeps in storage is 0x96d61432095c86ffb278345a93d0adde2e78828f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x96d61432095c86ffb278345a93d0adde2e78828f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Source lines 196-197 check createToken's ECDSA signature against the stored signer, setSigner (line 479, onlyOwner) replaces it, and signer 0x96d6\u2026828f has no code."
  claims: "42d683ff40ee8a57ecb77a5c855f30dad8ef2438b29b6638530c55f2e844d8e4"
related: []
---

## What happens

ParlayCoreSimple accepts a call to createToken only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [createToken](https://etherscan.io/address/0x30f93889675d1cdca42c58e4b99f97fe5e29e708#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x30f93889675d1cdca42c58e4b99f97fe5e29e708#code) changes the signer; only the owner can call it.
- The signer at the block is [0x96d6…828f](https://etherscan.io/address/0x96d61432095c86ffb278345a93d0adde2e78828f), an account without code.

## Reviewer notes

### Mechanism

createToken (src/ParlayV1/ParlayCoreSimple.sol, line 154) recovers a signer on line 196 and tests it on line 197 against the signer it keeps in storage (signer() returns 0x96d61432095c86ffb278345a93d0adde2e78828f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/ParlayV1/ParlayCoreSimple.sol, line 479) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
