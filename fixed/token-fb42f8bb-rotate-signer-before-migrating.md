---
id: token-fb42f8bb-rotate-signer-before-migrating
format: 2
title: 'Token: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679#code
  copies: 1
  admin: '0x0387816e006043bd1475146c7c6480e76930440d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateTeamAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679'
  file: contracts/token/token.sol
  line: 196
  has: address signer = ecrecover(hash, _v, _r, _s);
  says: executeSetIfSignatureMatch recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679'
  file: contracts/token/token.sol
  line: 197
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679'
  file: contracts/token/token.sol
  line: 166
  has: function updateTeamAddress
  says: updateTeamAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679'
  fn: teamAddress()(address)
  is: '0xca60de1a030a3c78822950edc594f7f282108f5e'
  says: The signer it keeps in storage is 0xca60de1a030a3c78822950edc594f7f282108f5e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xca60de1a030a3c78822950edc594f7f282108f5e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: token.sol:196-198 recovers via ecrecover and requires signer == teamAddress (0xca60\u20268f5e, no code); no 1271 selector; owner-only updateTeamAddress (line 166) rotates it, owner is a live EOA."
  claims: "518f56e66af984f03c252b34de13629f4b20e30159c35cec6c2cc13d7c07ee53"
related: []
---

## What happens

Token checks an ECDSA signature in executeSetIfSignatureMatch and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateTeamAddress changes the signer.

## Evidence

- [executeSetIfSignatureMatch](https://etherscan.io/address/0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateTeamAddress](https://etherscan.io/address/0xfb42f8bb1d37ccf21001772fb4ba7d6b6106b679#code) changes the signer; only the owner can call it.
- The signer at the block is [0xca60…8f5e](https://etherscan.io/address/0xca60de1a030a3c78822950edc594f7f282108f5e), an account without code.

## Reviewer notes

### Mechanism

executeSetIfSignatureMatch (contracts/token/token.sol, line 174) recovers a signer on line 196 and tests it on line 197 against the signer it keeps in storage (teamAddress() returns 0xca60de1a030a3c78822950edc594f7f282108f5e). Neither isValidSignature selector is in the code, so that account is never asked. updateTeamAddress (contracts/token/token.sol, line 166) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
