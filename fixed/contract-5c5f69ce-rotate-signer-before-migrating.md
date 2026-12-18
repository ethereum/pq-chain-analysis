---
id: contract-5c5f69ce-rotate-signer-before-migrating
format: 2
title: Signed calls stop if the stored signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2'
  code: bytecode
  code_url: https://etherscan.io/address/0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f45fdc76ff39c8654bb103cbebef9e65c172e4b'
value:
  usd: 101
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2'
  has: '0x2d16565b6002549091506001600160a01b038083169116146117'
  says: the recovery routine's result is compared with storage slot 2 and the call jumps on to revert when they
    differ
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2'
  has: '0x434c203a20496e76616c6964207369676e6174757265'
  says: 'the code carries the revert reason ''CL : Invalid signature'''
  for:
  - what
- id: slot2
  storage: '0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2'
  slot: '0x2'
  is: '0x000000000000000000000000cfa1bafc6626b36a6930f2f9059ad115850faa75'
  says: the stored signer is set
  for:
  - what
- id: signereoa
  code: '0xcfa1bafc6626b36a6930f2f9059ad115850faa75'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: setter
  selector: '0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2'
  fn: changeSigner(address)
  says: the code has changeSigner, which the owner calls to write the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2'
  fn: owner()(address)
  is: '0x3f45fdc76ff39c8654bb103cbebef9e65c172e4b'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x3f45fdc76ff39c8654bb103cbebef9e65c172e4b'
  min: 1
  says: the owner's account has sent transactions
  for:
  - justification
- id: no1271
  selector: '0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer with code through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c5f69ce-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Two signed entry points (selectors 0x6003e4e2 and 0x94a1edba) build a message hash, recover it
    (internal routine at 0x2d16) and compare the result with storage slot 2; on mismatch the call reverts with ''CL
    : Invalid signature''. Slot 2 holds 0xcfa1bafc6626b36a6930f2f9059ad115850faa75, an account with no code. changeSigner
    (0xaad2b723) is gated by owner() (slot 0, 0x3f45fdc76ff39c8654bb103cbebef9e65c172e4b, an account with an EIP-7702
    delegation) and writes slot 2. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author
    found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovered signer is compared with storage slot 2 (an EOA) and changeSigner, gated by the live owner, rewrites slot 2; every recovery staticcall passes all remaining gas, so PQ-17 INFORMATIONAL with liveness impact fits and every claim is backed by a passing check."
  claims: "9f58bb86c6301431fbf1feef095e95a3178f107d864c3ce55f2980e59cc8e65d"
related: []
---

## What happens

Its signed functions recover an ECDSA signature and revert unless it matches the one signer kept in storage. If that signer's account takes real code, the signature no longer recovers and those calls fail; an EIP-7702 delegation keeps working. The owner can replace the signer with changeSigner.

## Evidence

- The [code](https://etherscan.io/address/0x5c5f69ce88ea25146bdc348b8078ba86b3dcfce2#code) compares the recovered address with the stored signer and holds a changeSigner function.

## Reviewer notes

### Mechanism

Two signed entry points (selectors 0x6003e4e2 and 0x94a1edba) build a message hash, recover it (internal routine at 0x2d16) and compare the result with storage slot 2; on mismatch the call reverts with 'CL : Invalid signature'. Slot 2 holds 0xcfa1bafc6626b36a6930f2f9059ad115850faa75, an account with no code. changeSigner (0xaad2b723) is gated by owner() (slot 0, 0x3f45fdc76ff39c8654bb103cbebef9e65c172e4b, an account with an EIP-7702 delegation) and writes slot 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the staticcalls pass all remaining gas (GAS before STATICCALL).

### Questions

- Who holds the signer key (the owner's team or another service) is not shown by the chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
