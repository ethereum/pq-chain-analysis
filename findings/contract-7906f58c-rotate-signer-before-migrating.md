---
id: contract-7906f58c-rotate-signer-before-migrating
format: 2
title: Stored report signer key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the owner, the same account, can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  code: bytecode
  code_url: https://etherscan.io/address/0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a#code
  proxy_of: '0xc927cd5aa9cbd163603da5030889860c72586669'
  copies: 1
  upgradeable: 'yes'
  admin: '0x686103772635b9930529b4525685b1b2898c392d'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the stored report signer with a fresh key through the owner before moving that account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: reportSigner()(address)
  is: '0x686103772635b9930529B4525685B1b2898C392d'
  says: the stored report signer is this account
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: owner
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: owner()(address)
  is: '0x686103772635b9930529B4525685B1b2898C392d'
  says: the owner is the same account
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: eoa
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: the account holds no code
  for:
  - evidence-1
  - what
- id: nonce
  nonce: '0x686103772635b9930529b4525685b1b2898c392d'
  min: 1000
  says: the account has sent over a thousand transactions
  for:
  - evidence-1
  - what
- id: paused
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-2
- id: guard-bad
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: setReportSigner(address)
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x118cdaa700000000000000000000000000000000000000000000000000000000000000aa'
  says: another account is refused by the owner check
  for:
  - action
  - what
- id: guard-ok
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: setReportSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x686103772635b9930529B4525685B1b2898C392d'
  is: ''
  says: the owner's call to the setter does not revert
  for:
  - action
  - justification
  - what
- id: unauth
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: settle(uint256,uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '1794969479'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xf0f76044'
  says: another caller is refused
  for:
  - notes
- id: garbage
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: settle(uint256,uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '1794969479'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x686103772635b9930529B4525685B1b2898C392d'
  reverts_with: '0xf645eedf'
  says: an unrecoverable signature is refused at the recovery
  for:
  - evidence-2
  - what
- id: mismatch
  call: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  fn: settle(uint256,uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '1794969479'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x686103772635b9930529B4525685B1b2898C392d'
  reverts_with: '0x10c74b03'
  says: a recoverable signature from another key is refused at the signer compare
  for:
  - evidence-2
  - what
- id: cmp
  bytecode: '0xc927cd5aa9cbd163603da5030889860c72586669'
  has: '0x91820120600354601f880183900483028501830190935286845293506001600160a01b03909116916113879184919088908890819084018382808284375f9201919091525061250992505050565b6001600160a01b0316146113ae576040516310c74b0360e01b815260040160405180910390fd5b60'
  says: the settle path compares the recovered address with the stored signer slot and reverts when they differ
  for:
  - justification
  - what
- id: setter
  bytecode: '0xc927cd5aa9cbd163603da5030889860c72586669'
  has: '0x5b611623611781565b6001600160a01b03811661164a5760405163e6c4247b60e01b815260040160405180910390fd5b6003805460016001'
  says: the setter checks the owner, then writes the signer slot
  for:
  - action
  - what
- id: no1271
  says: the code has no ERC-1271 selector
  selector: '0xc927cd5aa9cbd163603da5030889860c72586669'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  for:
  - what
- id: slot3
  storage: '0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a'
  slot: '0x3'
  is: '0x000000000000000000000000686103772635b9930529b4525685b1b2898c392d'
  says: storage slot 3, the slot the settle path compares and the setter writes, holds this account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-64, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy of an unverified implementation: settle(0xe0c6067e) recovers an ECDSA signer and compares
    it with storage slot 3, which only the owner-guarded setReportSigner writes (bytecode, storage and call checks;
    a candidate at evidence level bytecode); the signer and owner are the same account with no code; no ERC-1271
    selector. PQ-17, INFORMATIONAL (was LOW). The first author stopped at question; the first refuter''s bytecode
    read gave the leads and a fresh author wrote the card. The second refuter says unsure: its attempts stay could-not-check
    (an unsigned path in settle, what settle stores, the targets of the implementation''s calls) because the code
    is unverified; the card claims nothing on them (open Questions); use of the path is not established. Reader
    correction after the reviewer''s rejection (unproven): a storage check of slot 3 now ties the stored signer
    to the compared slot.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot3 reads the signer account from slot 3, which cmp (SLOAD 3, compare, revert 10c74b03) and setter (writes slot 3) use; guard-bad/guard-ok, mismatch, garbage, no1271 settle the rest."
  claims: "c08819c10604ac7594ee823f38c64b378490053fde1fee1eafb95948084aae19"
related: []
---

## What happens

A signed settle call passes only if the signature recovers to the stored report signer, a plain account that has sent transactions. The owner is the same account and can replace the signer. If that account took real code, its signature would stop recovering to it.

## Evidence

- The [proxy](https://etherscan.io/address/0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a#readProxyContract) names one account as report signer and as owner; it holds no code and has sent transactions.
- A settle call from the owner with a fresh timestamp reaches the [signature check](https://etherscan.io/address/0x7906f58c4c41a73395bc8c68c0ceea1f8e76160a#code) and is refused when the signer differs.

## Reviewer notes

### Mechanism

cmp: the settle path hashes its arguments, recovers with ECDSA and compares the result with the stored signer. setter: the owner-only setter writes the signer slot; guard-bad and guard-ok show who may call it. mismatch and garbage show the path runs from the owner at a fresh timestamp.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the code has no ERC-1271 selector, so a signer with real code is not asked.
- Ruled out: paused: not paused at the block.
- Ruled out: unauth: another caller is refused before the signature check; the owner is the account the signature must come from.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
