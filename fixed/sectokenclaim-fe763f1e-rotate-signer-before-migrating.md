---
id: sectokenclaim-fe763f1e-rotate-signer-before-migrating
format: 2
title: 'SECTokenClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe763f1ec37de673b674511abcead7e7755c4ade'
  name: SECTokenClaim
  code: verified
  code_url: https://etherscan.io/address/0xfe763f1ec37de673b674511abcead7e7755c4ade#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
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
  source: '0xfe763f1ec37de673b674511abcead7e7755c4ade'
  file: SECTokenClaim.sol
  line: 72
  has: address recovered = ethHash.recover(signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfe763f1ec37de673b674511abcead7e7755c4ade'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfe763f1ec37de673b674511abcead7e7755c4ade'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfe763f1ec37de673b674511abcead7e7755c4ade'
  file: SECTokenClaim.sol
  line: 73
  has: require(recovered == signer, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfe763f1ec37de673b674511abcead7e7755c4ade'
  file: SECTokenClaim.sol
  line: 108
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfe763f1ec37de673b674511abcead7e7755c4ade'
  fn: signer()(address)
  is: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
  says: The signer it keeps in storage is 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim recovers with ecrecover (line 72) and requires the stored signer (line 73); no 1271 selector; owner-only setSigner (line 108); signer is a live 7702-delegated owner; no duplicates"
  claims: "730cbcc1b373c08d0b1591bfe3ac8b4fe5a68d8f96279a139bfc3b0ddc7909a8"
related: []
---

## What happens

SECTokenClaim accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xfe763f1ec37de673b674511abcead7e7755c4ade#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xfe763f1ec37de673b674511abcead7e7755c4ade#code) changes the signer; only the owner can call it.
- The signer at the block is [0x87b9…49d2](https://etherscan.io/address/0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

claim (SECTokenClaim.sol, line 65) recovers a signer on line 72 and tests it on line 73 against the signer it keeps in storage (signer() returns 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (SECTokenClaim.sol, line 108) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
