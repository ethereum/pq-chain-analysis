---
id: contract-fe19db69-rotate-signer-before-migrating
format: 2
title: Operator requests stop if the authorizer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the authorizer's account takes real code; the admin can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe19db6974322c951e3f79705aa3591a5055e144#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa62f2adcb158e2e7ad990196d5698778a1743506'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the authorizer with setAuthorizer before the current authorizer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  has: 600187604051602001612865919061540f565b604051602081830303815290604052805190602001208285856040515f815260200160405260405161289a9493929190615443565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas on a prefixed hash
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  has: 60025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661140a828787612784565b73ffffffffffffffffffffffffffffffffffffffff161461146057
  says: the recovered address is compared with the address stored in slot 2, and the call reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: authsig
  bytecode: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  has: 415554485f5349474e4154555245
  says: the code carries the revert reason AUTH_SIGNATURE
  for:
  - evidence-1
  - what
- id: operator
  bytecode: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  has: 60015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: the signed function requires the caller to be the operator stored in slot 1
  for:
  - what
- id: authorizer
  call: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  fn: authorizer()(address)
  is: '0x42a01f527d302e6b733547e381aa05c0acd1a4ee'
  says: the stored authorizer key at the block
  for:
  - what
- id: authorizer-slot
  storage: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  slot: '0x2'
  is: '0x00000000000000000000000042a01f527d302e6b733547e381aa05c0acd1a4ee'
  says: slot 2, which the recovery is compared with, holds the authorizer
  for:
  - what
- id: authorizer-eoa
  code: '0x42a01f527d302e6b733547e381aa05c0acd1a4ee'
  is: empty
  says: the authorizer's account has no code at the block, so its signatures count today
  for:
  - what
- id: no-1271
  bytecode: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: rotate
  bytecode: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  has: 5f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610797576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161078e90614561565b60405180910390fd5b5f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561081e57505f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614155b8015610877575060015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614155b6108b6576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016108ad906145c9565b60405180910390fd5b8073ffffffffffffffffffffffffffffffffffffffff1660025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff167f662d2b49e91208da36bd4107560100ec490758ac0639152fae6a64fca5ef9aee60405160405180910390a38060025f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: a function callable only by the admin in slot 0 emits AuthorizerChanged and writes a new authorizer into
    slot 2
  for:
  - action
  - evidence-2
  - justification
- id: setauth-selector
  selector: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  fn: setAuthorizer(address)
  says: the code exposes setAuthorizer(address)
  for:
  - action
  - evidence-2
- id: admin
  call: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  fn: admin()(address)
  is: '0xa62f2adcb158e2e7ad990196d5698778a1743506'
  says: the admin at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0xa62f2adcb158e2e7ad990196d5698778a1743506'
  is: empty
  says: the admin is an account without code, able to send transactions
  for:
  - action
  - evidence-2
  - justification
- id: admin-live
  tx: '0x3f8f812b7a2f365f924b4bb7415d20e25a090532b76b75ccff96e60b5e1e1970'
  to: '0xfe19db6974322c951e3f79705aa3591a5055e144'
  ok: true
  says: the admin configured this contract successfully in November 2026
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe19db69, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: the operator''s function (0x79253e9a) passes only with an ECDSA signature
    from the authorizer in slot 2, plain ecrecover, no ERC-1271 path; the admin, a live account, can replace it
    with setAuthorizer. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter
    agreed. Candidate on bytecode evidence; whose and the key holder are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "aa8cea29e365208e330e490569d1d115307705023ca0548d5249fe67df0729e2"
related: []
---

## What happens

The operator's requests to this contract go through only with an ECDSA signature from one stored authorizer key. If that key's account moves to real code, its signatures stop counting and requests stop; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xfe19db6974322c951e3f79705aa3591a5055e144#code) recovers the signer with ECDSA and reverts unless it equals the stored authorizer.
- The admin, an account without code, can install a new authorizer with setAuthorizer ([code](https://etherscan.io/address/0xfe19db6974322c951e3f79705aa3591a5055e144#code)).

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The function behind selector 0x79253e9a requires the caller to be the operator (slot 1), then hashes the request with the Ethereum signed-message prefix and calls the ecrecover precompile (address 1) with all remaining gas. The recovered address is compared with the authorizer in slot 2; on mismatch the call reverts with AUTH_SIGNATURE, on match the authorization id is marked used and the request proceeds. setAuthorizer (0x058a628f) requires the caller to be the admin (slot 0), refuses zero, the admin and the operator, emits AuthorizerChanged and writes slot 2. At the block the admin is an account without code that sent 136 transactions and configured this contract in November 2026; the authorizer is an account without code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: neither the ERC-1271 selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade: the tool read upgradeable no; the key is replaced by setAuthorizer, not by an upgrade.
- Ruled out: what the contract holds and whose it is: the tool read no ETH and no priced tokens; unpriced tokens were not read, so whose is left empty.

### Questions

- Who holds the authorizer key 0x42a01f527d302e6b733547e381aa05c0acd1a4ee (the team or another service)? It has never sent a transaction.
- Which tokens or rights does this contract move for whom when the operator's request runs? The code is unverified, so whose money relies on it is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
