---
id: zenvelope-e728f3f5-rotate-signer-before-migrating
format: 2
title: 'zEnvelope: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe728f3f581df57afc16b8be7c050b90797d81b5f'
  name: zEnvelope
  code: verified
  code_url: https://etherscan.io/address/0xe728f3f581df57afc16b8be7c050b90797d81b5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x37e4034b8d075af3265f69b1f7ab8ff679159046'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe728f3f581df57afc16b8be7c050b90797d81b5f'
  file: zEnvelope.v5.sol
  line: 280
  has: require(ECDSA.recover(ethSignedMessageHash, _signature) == verifier, "Invalid signature");
  says: confirmClaimWithPassword recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe728f3f581df57afc16b8be7c050b90797d81b5f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe728f3f581df57afc16b8be7c050b90797d81b5f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe728f3f581df57afc16b8be7c050b90797d81b5f'
  file: zEnvelope.v5.sol
  line: 113
  has: function updateVerifier
  says: updateVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe728f3f581df57afc16b8be7c050b90797d81b5f'
  fn: verifier()(address)
  is: '0x37e4034b8d075af3265f69b1f7ab8ff679159046'
  says: The signer it keeps in storage is 0x37e4034b8d075af3265f69b1f7ab8ff679159046 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x37e4034b8d075af3265f69b1f7ab8ff679159046'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 280 checks the ECDSA signer against the stored verifier, with no ERC-1271 path; owner-only updateVerifier (line 113) replaces it; verifier 0x37e4\u20269046 has no code."
  claims: "056603f9d1905ba5fea04d2ea38a7f9b5fe950dc93a166337bbdb5236e1c77f0"
related: []
---

## What happens

zEnvelope accepts a call to confirmClaimWithPassword only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateVerifier changes the signer.

## Evidence

- [confirmClaimWithPassword](https://etherscan.io/address/0xe728f3f581df57afc16b8be7c050b90797d81b5f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateVerifier](https://etherscan.io/address/0xe728f3f581df57afc16b8be7c050b90797d81b5f#code) changes the signer; only the owner can call it.
- The signer at the block is [0x37e4…9046](https://etherscan.io/address/0x37e4034b8d075af3265f69b1f7ab8ff679159046), an account without code.

## Reviewer notes

### Mechanism

confirmClaimWithPassword (zEnvelope.v5.sol, line 264) recovers a signer on line 280 and tests it on line 280 against the signer it keeps in storage (verifier() returns 0x37e4034b8d075af3265f69b1f7ab8ff679159046). Neither isValidSignature selector is in the code, so that account is never asked. updateVerifier (zEnvelope.v5.sol, line 113) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
