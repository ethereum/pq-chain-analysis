---
id: pixelsagatoken-d42ecc1f-rotate-signer-before-migrating
format: 2
title: 'PixelSagaToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1'
  name: PixelSagaToken
  code: verified
  code_url: https://etherscan.io/address/0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6446176265ad82844c1bab40904c84d5619ae583'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWithdrawSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1'
  file: contracts/PixelSagaToken.sol
  line: 112
  has: require(hash.recover(sig) == withdrawSigner, "bad signature");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1'
  file: contracts/PixelSagaToken.sol
  line: 136
  has: function setWithdrawSigner
  says: setWithdrawSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1'
  fn: withdrawSigner()(address)
  is: '0x6446176265ad82844c1bab40904c84d5619ae583'
  says: The signer it keeps in storage is 0x6446176265ad82844c1bab40904c84d5619ae583 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6446176265ad82844c1bab40904c84d5619ae583'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (PixelSagaToken.sol:112) accepts only the stored withdrawSigner with no 1271 path; onlyOwner setWithdrawSigner (l.136) replaces it; signer 0x6446\u2026e583 has no code and is live"
  claims: "1cb33e07ceb6598d52722743bef2e22e1cd1dd5151e96e01ce434524a081a80d"
related: []
---

## What happens

PixelSagaToken accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWithdrawSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWithdrawSigner](https://etherscan.io/address/0xd42ecc1fd6bb8e614876693ac4f77e4c6707f1c1#code) changes the signer; only the owner can call it.
- The signer at the block is [0x6446…e583](https://etherscan.io/address/0x6446176265ad82844c1bab40904c84d5619ae583), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/PixelSagaToken.sol, line 88) recovers a signer on line 112 and tests it on line 112 against the signer it keeps in storage (withdrawSigner() returns 0x6446176265ad82844c1bab40904c84d5619ae583). Neither isValidSignature selector is in the code, so that account is never asked. setWithdrawSigner (contracts/PixelSagaToken.sol, line 136) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
