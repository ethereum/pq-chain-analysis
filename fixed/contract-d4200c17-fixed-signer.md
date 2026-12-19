---
id: contract-d4200c17-fixed-signer
format: 2
title: Order checks of this executor fail if its fixed owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; the owner is a code constant.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  code: decompiled
  code_url: code/0x44f942da6b57a87a5a3974303a5a09223cc9b17cef20edc35a7261425879a025.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Before moving 0x4c07...58d5 to real code, deploy a new executor that trusts a key the owner can replace.
evidence_level: bytecode
checks:
- id: c-owner-const
  call: '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  data: '0xd737d0c7'
  is: '0x0000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5'
  says: OWNER is the constant 0x4c07...58d5
  for:
  - action
  - justification
  - what
- id: c-recover-jump
  bytecode: '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  has: 61206c56
  says: the call into the shared ECDSA routine, inside adce8a24's and ce469a88's bodies only
  for:
  - what
- id: cmp
  bytecode: '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  has: 7f0000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5169116036107da57
  says: the recovered address is compared with the constant owner
  for:
  - evidence-1
  - what
- id: sel-a
  bytecode: '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  has: 63adce8a24
  says: order check 0xadce8a24 exists
  for:
  - what
- id: sel-b
  bytecode: '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  has: 63ce469a88
  says: order check 0xce469a88 exists
  for:
  - what
- id: exec
  bytecode: '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  has: 633593564c
  says: execute exists
  for:
  - what
- id: deleg
  code: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  is: delegation
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - action
  - justification
  - what
- id: livetx
  tx: '0xdd96047acf575ff257fc3a5116b29d60119ac501446dc66befca2fed35d78ae6'
  to: '0x88b33607d841f9f3892e2ec067a64ad43656e9c2'
  ok: true
  says: a live trade through 0x88b3...e9c2 succeeded; the dossier's trace shows this executor recovering the owner
    in it
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd4200c17a05c9330d350e3c6f333f30158a85b61'
  is: '0'
  says: the executor holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap contract: only the view functions adce8a24 and ce469a88 recover the constant
    owner 0x4c07...58d5''s signature; execute() has no recovery and no caller check. A live trade through 0x88b3...e9c2
    reached one of those views, but whether any state-changing call acts on its answer is not established (no traces):
    a candidate PQ-17 notice with that question open. Re-rated MEDIUM to INFORMATIONAL. Two refuter rounds; the
    second was unsure on that link only.'
related: []
---

## What happens

Two order-check functions accept an order only if signed by the owner, a constant in the code. A contract calls them in live trades. If the owner takes real code they fail; its EIP-7702 delegation works. execute itself checks no signature. It holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd4200c17a05c9330d350e3c6f333f30158a85b61#code) compares the recovered signer with the constant owner 0x4c07...58d5.
- [A trade](https://etherscan.io/tx/0xdd96047acf575ff257fc3a5116b29d60119ac501446dc66befca2fed35d78ae6) through 0x88b3...e9c2 called the order check.

## Reviewer notes

### Mechanism

Selectors 0xadce8a24 and 0xce469a88 (views) build an EIP-712 order hash, recover it through the shared routine reached by PUSH2 0x206c JUMP (once in each body), compare it with the PUSH32 constant OWNER 0x4c078f5c6d8ae27109385dec542e21781d4f58d5 (offset 2484 in adce8a24, which then marks the nonce used; offset 909 in ce469a88). execute (0x3593564c) has no recovery and no CALLER comparison with OWNER; its only CALLER use is a refund. In transaction 0xdd96...8ae6 the EOA 0x66392c03... called 0x88b33607d841f9f3892e2ec067a64ad43656e9c2 (selector 0xb6a1b8e9), whose calldata carries an inner call to 0xce469a88; the dossier's trace shows this address recovering the owner there by STATICCALL. OWNER holds an EIP-7702 delegation today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected because only views recover: an outside contract calls the order check inside a live, state-changing transaction, so the answer matters on chain.
- Ruled out: the replay with code at the signer (it fails) is not cited: I did not show that no other step of that transaction checks the same signer.
- Ruled out: a rotation path: OWNER is a code constant with no setter.

### Questions

- What does 0x88b33607d841f9f3892e2ec067a64ad43656e9c2 do with the answer of 0xce469a88 (abort the trade on a false result?), and does it check the owner's signature anywhere else?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
