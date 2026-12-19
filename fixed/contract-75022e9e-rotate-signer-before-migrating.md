---
id: contract-75022e9e-rotate-signer-before-migrating
format: 2
title: Actions stop if the trusted signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the governor can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75022e9e8497f061fa5352c09121254c7a306447'
  code: bytecode
  code_url: https://etherscan.io/address/0x75022e9e8497f061fa5352c09121254c7a306447#code
  proxy_of: '0xbb81faea0a1473fa35eda3e2826a0da5e623d234'
  copies: 2
  family: af6659e968c75cfa63efed08ce97fa0c
  upgradeable: 'yes'
  admin: '0x1fb19bfa3d101de3cbe2732124eacf763f7c55e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the trusted signer with setTrustedSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xbb81faea0a1473fa35eda3e2826a0da5e623d234'
  has: 60019060a0016020604051602081039080840390855afa158015
  says: the implementation calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xbb81faea0a1473fa35eda3e2826a0da5e623d234'
  has: 6004546001600160a01b03838116911614155b156111095760405163d8f8c1cd60e01b815260040160405180910390fd
  says: the recovered address is compared with storage slot 4 and a mismatch reverts with InvalidActionAuthorization()
  for:
  - evidence-1
  - justification
  - what
- id: slot
  storage: '0x75022e9e8497f061fa5352c09121254c7a306447'
  slot: 4
  is: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  says: storage slot 4 of the proxy holds the trusted signer
  for:
  - what
- id: signer
  call: '0x75022e9e8497f061fa5352c09121254c7a306447'
  fn: trustedSigner()(address)
  is: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  says: the trusted signer at the block
  for:
  - notes
- id: nonce
  nonce: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  is: 0
  says: the trusted signer has sent no transaction; it signs off chain
  for:
  - what
- id: gov
  call: '0x75022e9e8497f061fa5352c09121254c7a306447'
  fn: governor()(address)
  is: '0xd8180b8ca7b221171ae4ba67577aa936461f3914'
  says: the governor at the block
  for:
  - action
  - justification
  - what
- id: govcode
  code: '0xd8180b8ca7b221171ae4ba67577aa936461f3914'
  is: empty
  says: the governor is an account without code
  for:
  - what
- id: govnonce
  nonce: '0xd8180b8ca7b221171ae4ba67577aa936461f3914'
  min: 332
  says: the governor has sent transactions and is live
  for:
  - notes
- id: setgov
  call: '0x75022e9e8497f061fa5352c09121254c7a306447'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd8180b8ca7b221171ae4ba67577aa936461f3914'
  is: 0x
  says: setTrustedSigner succeeds when the governor calls it
  for:
  - action
  - justification
  - what
- id: setother
  call: '0x75022e9e8497f061fa5352c09121254c7a306447'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  reverts_with: '0xee3675d4'
  says: setTrustedSigner reverts with NotGovernor() for anyone else, the signer included
  for:
  - action
  - what
- id: tx
  tx: '0x30e22321d590feef2ae804c7748ef7bc4d7f86f884fec53d71fb6b7e346c5e5a'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: a real action transaction succeeded on 2026-11-02
  for:
  - evidence-2
- id: log
  logs: '0x75022e9e8497f061fa5352c09121254c7a306447'
  topic: '0x60aea5b55281a3cdccf39d180c254972ca90d1237e1751fba0dbbd5c01e427fd'
  from: 26328937
  to: 26328937
  count: 1
  says: this contract emitted its action event in that transaction's block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75022e9e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy whose unverified implementation recovers each action authorization with ECDSA (all gas)
    and requires the trustedSigner in slot 4, no ERC-1271; the governor (account without code, 332 transactions)
    replaces it with setTrustedSigner. Not paused. Migration notice, PQ-17, INFORMATIONAL (from LOW); candidate
    (bytecode; team and key holder open). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecr and cmp show the all-gas recovery compared with slot 4 (trustedSigner); setgov shows the governor, an account without code, replaces it; an action on 2026-11-02 shows the path live"
  claims: "5a4242657c90c6c4afbf45755279fbbeb562017c1be78249ad6098c36c9fed60"
related: []
---

## What happens

This contract checks action authorizations by recovering an ECDSA signature and comparing it with its stored trusted signer. If that signer's account moves to real code, those authorizations are refused; an EIP-7702 delegation keeps working. The governor, an ordinary account, can replace the signer.

## Evidence

- The [implementation code](https://etherscan.io/address/0xbb81faea0a1473fa35eda3e2826a0da5e623d234#code) compares the recovered address with the stored signer and reverts on a mismatch.
- An [action on 2026-11-02](https://etherscan.io/tx/0x30e22321d590feef2ae804c7748ef7bc4d7f86f884fec53d71fb6b7e346c5e5a) went through this contract.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation (unverified) calls the ecrecover precompile with all remaining gas (offset 0x14e7), checks the recovery error as OpenZeppelin ECDSA.tryRecover does, then compares the recovered address with storage slot 4 (offset 0x10d9), which trustedSigner() returns, and reverts with InvalidActionAuthorization() (0xd8f8c1cd) when the error is set or the address differs. Under EIP-8151 a signer account with real code recovers nothing, so the check reverts. setTrustedSigner(address) succeeds from the governor and reverts NotGovernor() from others; the governor is an account without code that has sent 332 transactions. The trusted signer has no code and has sent no transaction: it signs off chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e does not appear in the implementation code.
- Ruled out: a fixed gas amount to the precompile: the ecrecover STATICCALL passes GAS (all remaining gas).
- Ruled out: the other address that runs this code is not in the dossier's copies list and was not reviewed here.

### Questions

- Who holds the trusted signer key 0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7, and which team runs this contract? The code is unverified and no source names it.
- Which external functions reach the signer check: both 0xf9ed74ff and 0xb21575b0, or only one? This was not traced through the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
