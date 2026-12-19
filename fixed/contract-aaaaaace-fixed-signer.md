---
id: contract-aaaaaace-fixed-signer
format: 2
title: Account's signed calls stop if its fixed signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the fixed key's holder moves it to real code; the account can delegate to new code
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaaaaaceeed2b24ef8083f8703c6d6f3a36e1137'
  code: bytecode
  code_url: https://etherscan.io/address/0xaaaaaaceeed2b24ef8083f8703c6d6f3a36e1137#code
  copies: 1
value:
  usd: 20111
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Delegate this account to code with another signer before the fixed signer key moves its account to real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaaaaaaceeed2b24ef8083f8703c6d6f3a36e1137'
  is: delegation
  target: '0xe311567908a3c8bde4f2b6743fd273d01960d00d'
  says: the account is an EOA with an EIP-7702 delegation to 0xe3115679...
  for:
  - action
  - justification
  - what
  - whose
- id: eoa-nonce
  nonce: '0xaaaaaaceeed2b24ef8083f8703c6d6f3a36e1137'
  is: 5045
  says: the account's own key has sent 5,045 transactions
  for:
  - whose
- id: sel
  bytecode: '0xe311567908a3c8bde4f2b6743fd273d01960d00d'
  has: 63687d54661461047d57
  says: the delegated code dispatches selector 0x687d5466, the signed-call function
  for:
  - what
- id: access
  bytecode: '0xe311567908a3c8bde4f2b6743fd273d01960d00d'
  has: '303314158061112557'
  says: the caller must be the account itself, else a flag in the caller mapping is read
  for:
  - what
- id: ecrec
  bytecode: '0xe311567908a3c8bde4f2b6743fd273d01960d00d'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: const
  bytecode: '0xe311567908a3c8bde4f2b6743fd273d01960d00d'
  has: 7376163a4766ad03debd41223155cc1fd2e15cd22d915014
  says: the recovered address is compared with the constant 0x76163a4766ad03debd41223155cc1fd2e15cd22d
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0xe311567908a3c8bde4f2b6743fd273d01960d00d'
  has: 8baa579f
  says: the code reverts with InvalidSignature() on a mismatch
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xe311567908a3c8bde4f2b6743fd273d01960d00d'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: nonce3
  storage: '0xaaaaaaceeed2b24ef8083f8703c6d6f3a36e1137'
  slot: 3
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the signed-call nonce is 0: the function has not succeeded at this account'
  for:
  - what
- id: signer-code
  code: '0x76163a4766ad03debd41223155cc1fd2e15cd22d'
  is: empty
  says: the fixed signer has no code today
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x76163a4766ad03debd41223155cc1fd2e15cd22d'
  is: 0
  says: the fixed signer has sent no transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aaaaaace, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA with an EIP-7702 delegation to unverified code 0xe3115679; its signed-call function accepts
    only the hard-coded key 0x76163a…d22d, so signed calls stop if that key''s account takes real code until the
    account re-delegates. Never used (nonce slot 3 is 0). Migration notice PQ-17 INFORMATIONAL, re-rated from HIGH.
    Bytecode evidence, stays candidate. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account delegates to 0xe3115679, whose code compares ecrecover with a constant signer and has no ERC-1271 path; the signer has no code and nonce 0, and the slot-3 nonce is 0. Every claim is backed. No other card covers it."
  claims: "f1e40d6fbf211f9f649223b6d7c5f5449279730a00fd242e81d412d3a0a32ed1"
related: []
---

## What happens

This account delegates to code whose signed-call function lets approved callers run a call signed by one ECDSA key fixed in that code. If that key's account takes real code, every such call is refused. The function's nonce is 0: it has not run here yet.

## Evidence

- The [delegated code](https://etherscan.io/address/0xe311567908a3c8bde4f2b6743fd273d01960d00d#code) recovers the signer with ecrecover and reverts unless it equals one constant address; it has no ERC-1271 path.
- The [fixed signer](https://etherscan.io/address/0x76163a4766ad03debd41223155cc1fd2e15cd22d) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

The account 0xaaaaaace... holds an EIP-7702 delegation to 0xe3115679... (unverified, 4,474 bytes, read from the disassembly). Selector 0x687d5466 first requires the caller to be the account itself or flagged in the mapping at slot 0 (else Unauthorized), then a deadline above the timestamp and a nonce equal to slot 3 (incremented). It builds an EIP-712 digest (domain with name, version, chainId, this address), calls precompile 0x01 with all gas, and reverts with InvalidSignature() when the recovered address is zero or differs from the PUSH20 constant 0x76163a4766ad03debd41223155cc1fd2e15cd22d. It then makes the signed call and requires a token balance increase. No function stores or replaces the signer; only a new delegation by the account's own key changes the code. The account's key acts directly: it sent 5,045 transactions, including recent ones from the account itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the delegated code, and the recovered address is compared only with the constant.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to 0x01 forwarding GAS (60015afa), so nothing breaks at activation by itself.
- Ruled out: use of the signed path: slot 3 (its nonce) is 0 at the block, so the function has never succeeded here; it stays open to any approved caller, so the card states the dormancy instead of calling it closed.
- Ruled out: the signer being the account itself: the constant is 0x76163a..., not 0xaaaaaace..., so this is not account logic that accepts only its own key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
