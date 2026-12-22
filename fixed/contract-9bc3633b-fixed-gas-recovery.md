---
id: contract-9bc3633b-fixed-gas-recovery
format: 2
title: Signature helper will return a wrong signer once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every valid signature recovers a wrong address after the change, and the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  code: bytecode
  code_url: https://etherscan.io/address/0x9bc3633b5be0b0783bf48fb404a281433b2bcf40#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move any contract that calls this helper to a recovery that forwards all gas and checks success, before
  EIP-8151.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  has: 6001610bb8f19250805191505080
  says: the call to the recovery precompile gets a constant 3,000 gas; its success flag is set aside and the output
    word is read
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fn
  selector: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  fn: ecrecovery(bytes32,bytes)
  says: the code dispatches the function ecrecovery(bytes32,bytes)
  for:
  - what
- id: size
  code: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  is: contract
  bytes: 469
  says: the address runs 469 bytes of code, one small helper
  for:
  - justification
  - what
- id: good
  call: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  data: '0x77d32e940ebcb1dbd46fd3f98e23335ddbb6514bc12e2938a9a0aa8c9e61b4a80d8ba2b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cd2a9fa51e6d201d6349e5d34947587f5a0e6a2d2cca6aed04feba99d9d9e2684fcb6a2625d108e15f2bf244b850dabef3f58c3c8215e7af9d4faa7c8ae1d83c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: today a valid signature by private key 1 recovers its address 0x7e5f…5bdf
  for:
  - what
- id: stale
  call: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  data: '0x77d32e940ebcb1dbd46fd3f98e23335ddbb6514bc12e2938a9a0aa8c9e61b4a80d8ba2b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000dbb6514bc12e2938a9a0aa8c9e61b4a80d8ba2b6'
  says: when the precompile returns nothing, the helper returns the last 20 bytes of the hash instead of failing
  for:
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x9bc3633b5be0b0783bf48fb404a281433b2bcf40'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-9bc3633b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified 469-byte helper with one function, ecrecovery(bytes32,bytes): it calls the precompile
    with a fixed 3,000 gas and ignores the success flag, so under EIP-8151 every valid signature returns a wrong
    address (the hash''s last 20 bytes, shown by read-only calls), not its signer. No proxy, upgrade or storage.
    Re-rated MEDIUM to CRITICAL, PQ-14 (a wrong verdict with no update path). Whether any contract calls it is open.
    Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified 469-byte helper with one function, ecrecovery(bytes32,bytes): it calls the precompile with a fixed 3,000 gas and ignores the success flag, so under EIP-8151 every valid signature returns..."
  claims: "b2c441b0f11bf3710a2bfc12767dc8b771cb9d3646ebdb4c6f288000e291758c"
related: []
---

## What happens

This helper recovers the signer of a hash and signature, giving the recovery a fixed 3,000 gas. It ignores whether the recovery ran and returns the hash's last 20 bytes when nothing comes back. Once the change makes recovery cost more, every valid signature gets that wrong address, for good.

## Evidence

- The [deployed code](https://etherscan.io/address/0x9bc3633b5be0b0783bf48fb404a281433b2bcf40#code) calls the recovery with a constant 3,000 gas and drops the call's success flag.

## Reviewer notes

### Mechanism

Unverified 469-byte contract with one function, selector 0x77d32e94 (ecrecovery(bytes32,bytes)). It requires a 65-byte signature (else returns 0), reads r, s and v, adds 27 to v below 27, returns 0 unless v is 27 or 28, then writes hash, v, r, s at the free memory pointer and calls 0x01 with constant gas 3,000 (PUSH1 0x01 PUSH2 0x0bb8 CALL at 0x190), output written over the same pointer. The success flag is dropped and the word at the pointer is returned as the address. When the precompile writes nothing (an invalid signature today; an out-of-gas call under EIP-8151) the word is still the hash, so the function returns its last 20 bytes. Under EIP-8151 a successful recovery needs 3,200 or 6,100 gas, so the 3,000-gas call always fails and every valid signature yields that wrong address. Today a valid signature returns its signer. The contract has no storage, no admin, no proxy slot and no upgrade function, so nothing can change the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and upgradeTo is absent; the code has no DELEGATECALL and only one function.
- Ruled out: a recovery in creation code only: the 3,000-gas call is in the runtime code at this address, and calling it at the block recovers a real signer.
- Ruled out: a handled failure: an invalid signature returns the hash's last 20 bytes, not zero or a revert, so a failed recovery is not detected.
- Ruled out: another full-gas path: the code has a single function, so no other path does the same recovery.

### Questions

- Does any contract call this helper? It holds nothing, no transaction called it in the 90 days to the block, and internal calls cannot be read through the gateway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
