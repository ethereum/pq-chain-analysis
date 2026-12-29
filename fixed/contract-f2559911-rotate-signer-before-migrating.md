---
id: contract-f2559911-rotate-signer-before-migrating
format: 2
title: Game contract signatures stop if the operator signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator signer takes real code; the owner can replace that signer with selector
  0x50eb160e.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf255991108a3b58ae06bfee83fc893179212268d'
  code: bytecode
  code_url: https://etherscan.io/address/0xf255991108a3b58ae06bfee83fc893179212268d#code
  copies: 1
  admin: '0x996213ed4099707059b8b5d7489fff23dac9770d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the operator signer takes real code, have the owner replace it with selector 0x50eb160e.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xf255991108a3b58ae06bfee83fc893179212268d'
  has: 015282805260015afa
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xf255991108a3b58ae06bfee83fc893179212268d'
  has: 60035460081c6001600160a01b0390811691161490
  says: the recovered address is compared with the signer in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: getter
  bytecode: '0xf255991108a3b58ae06bfee83fc893179212268d'
  has: 60035460405160089190911c6001600160a01b03
  says: operatorSigner reads slot 3 shifted by 8 bits
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xf255991108a3b58ae06bfee83fc893179212268d'
  has: 5b60038054610100600160a81b03191660089290921b610100600160a81b0316919091179055
  says: selector 0x50eb160e writes the signer field of slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  bytecode: '0xf255991108a3b58ae06bfee83fc893179212268d'
  has: 6350eb160e
  says: selector 0x50eb160e is in the dispatcher
  for:
  - evidence-2
- id: only-owner
  bytecode: '0xf255991108a3b58ae06bfee83fc893179212268d'
  has: 5b5f546001600160a01b031633036111fc57
  says: the setter checks that the caller is the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-zero
  call: '0xf255991108a3b58ae06bfee83fc893179212268d'
  fn: operatorSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: operatorSigner is zero at the block
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovered signer stops counting once its account has real code
  for:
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
- who: r-f2559911, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to rotate-signer-before-migrating: unverified game contract: the signature check compares
    the recovered address with slot 3 shifted right by 8 bits (bytes 60035460081c...), the field operatorSigner()
    (selector f92e6492) returns. Selector 0x50eb160e checks the caller against the owner in slot 0 and writes that
    field (bytes 5b60038054...9055), so the owner can replace the signer without an upgrade. operatorSigner() is
    zero at block 26438999, but the owner 0x996213ed can set it. INFORMATIONAL PQ-17 migration notice, not LOW.
    Draft written by the reader from the bytecode; the refuter agreed with no objection, and the card check accepted
    it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the helper compares the recovered address with slot 3 shifted by 8 bits (bytes 60035460081c6001600160a01b0390811691161490), the field operatorSigner() returns; selector 0x50eb160e checks the owner and writes that field (bytes 5b60038054610100600160a81b03191660089290921b610100600160a81b0316919091179055), so the owner can rotate the signer"
  claims: "eb93eae3387fd00dff950d8d8170e14f6d09793df59d488800216a0f809b75d3"
related: []
---

## What happens

This game contract accepts an operator signature only when it recovers to operatorSigner(), kept in slot 3 shifted by 8 bits. If that signer account takes real code, those signatures stop counting until the owner replaces the signer; the owner can do that with selector 0x50eb160e.

## Evidence

- The [contract code](https://etherscan.io/address/0xf255991108a3b58ae06bfee83fc893179212268d#code) recovers a signature and compares it with slot 3 shifted right by 8 bits, the value operatorSigner() returns.
- The [contract code](https://etherscan.io/address/0xf255991108a3b58ae06bfee83fc893179212268d#code) lets the owner write that field through selector 0x50eb160e, which checks the caller against the owner in slot 0.

## Reviewer notes

### Mechanism

The code is unverified. operatorSigner() (selector f92e6492) returns slot 3 shifted right by 8 bits (bytes 60035460405160089190911c6001600160a01b03). The helper at 0x2b79 loads the same field and compares it with the recovered address (bytes 60035460081c6001600160a01b0390811691161490). The recovery calls the ecrecover precompile by STATICCALL (bytes 015282805260015afa). Selector 0x50eb160e checks the caller against the owner in slot 0 through 0x2ae2 (bytes 5b5f546001600160a01b031633036111fc57) and then writes slot 3, clearing the address field and storing the new value shifted left by 8 bits (bytes 5b60038054610100600160a81b03191660089290921b610100600160a81b0316919091179055). The row was placed as signer-upgrade-only, but the owner can replace the signer without an upgrade, so the root issue is rotate-signer-before-migrating. At block 26438999 operatorSigner() is zero, treasury is zero, currentSeasonId is 0 and the balance is 0, while owner() is 0x996213ed, which has no code. The owner can set the signer, so the path is not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signer replaceable only by an upgrade: selector 0x50eb160e, callable by the owner, writes the signer field.
- Ruled out: the contract being a proxy: the EIP-1967 slot is empty and owner() answers at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132. Holds.
