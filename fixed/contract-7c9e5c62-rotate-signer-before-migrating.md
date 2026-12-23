---
id: contract-7c9e5c62-rotate-signer-before-migrating
format: 2
title: Quote signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the quote signer's account takes real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda68602c9d65337c75bf0593972d9731895592e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the half-order bound that an ECDSA recovery routine checks before it calls ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  has: 60019060a0016020604051602081039080840390855afa
  says: a static call to precompile address 1 (ecrecover) with all remaining gas, a 0x20-byte answer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so no signer with code is asked
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  selector: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: signer
  call: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  fn: quoteSigner()(address)
  is: '0xA26c71326FAc07469C2Af7cFeA49641660aB66DC'
  says: the stored quote signer is a set, non-zero address
  for:
  - what
- id: signer-eoa
  code: '0xa26c71326fac07469c2af7cfea49641660ab66dc'
  is: empty
  says: the quote signer is an account with no code at the block
  for:
  - notes
- id: setter
  selector: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  fn: setQuoteSigner(address)
  says: the code has a setQuoteSigner function
  for:
  - evidence-2
  - justification
  - what
- id: setter-owner
  call: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  fn: setQuoteSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: an arbitrary caller is refused with the owner-only error
  for:
  - evidence-2
  - justification
  - what
- id: setter-ok
  call: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  fn: setQuoteSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xda68602c9d65337c75bf0593972d9731895592e3'
  is: null
  says: the same call from the owner does not revert
  for:
  - evidence-2
  - what
- id: owner
  call: '0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81'
  fn: owner()(address)
  is: '0xDa68602c9d65337C75BF0593972d9731895592e3'
  says: the owner is a set, non-zero address
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7c9e5c62, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty though the fix is established; it should say the owner calls setQuoteSigner
    with a new key before the signer''s account takes real code; whose: not stated; the contract holds nothing and
    the only allowlisted caller is the owner, so any money at stake is the operator''s'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Quote signer key must be rotated before its account takes real code. The contract accepts a signed
    quote only from its stored quote signer, checked with ECDSA. If the quote signer''s account takes real code,
    every quote is refused; an EIP-7702 delegation keeps working. The owner can replace the quote signer with setQuoteSigner.
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: action: left empty though the fix is established; it should say the owner calls
    setQuoteSigner with a new key before the signer''s account takes real code; whose: not stated; the contract
    holds nothing and the only allowlisted caller is the owner, so any money at stake is the operator''s.'
related: []
---

## What happens

The contract accepts a signed quote only from its stored quote signer, checked with ECDSA. If the quote signer's account takes real code, every quote is refused; an EIP-7702 delegation keeps working. The owner can replace the quote signer with setQuoteSigner.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81#code) recovers the quote's signer with ECDSA and has no ERC-1271 call.
- [setQuoteSigner](https://etherscan.io/address/0x7c9e5c62c5c5889630ce9b2089a3f0e72e0e8a81#readContract) refuses any caller but the owner and has no signature path.

## Reviewer notes

### Mechanism

Unverified code, read from a disassembly of the runtime code. The signed function (selector 0x6b291987; arguments three uint256, two uint64 and a bytes signature) first requires the caller to be marked in a mapping (slot 3) and the quote not used before (mapping slot 4). It hashes the quote as EIP-712 (domain with chain id and this address), recovers the signer with OpenZeppelin-style ECDSA tryRecover (staticcall to the ecrecover precompile with all gas), and reverts unless the recovered address equals the address in slot 2, quoteSigner(). There is no staticcall to the signer and no isValidSignature selector in the code. setQuoteSigner(address) (0x56ce180a) requires msg.sender to equal owner() (slot 0), rejects the current value and writes slot 2. owner() is a 7702-delegated account, so it calls directly and the change does not touch its own calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a missing setter: setQuoteSigner exists and the owner is live (nonce 73), not zero or dead.
- Ruled out: an unset key: quoteSigner() is a non-zero account that holds no code and has never sent a transaction at the block.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: the owner being affected: its account is an EIP-7702 delegation, which EIP-8151 still recovers, and the owner acts by direct call, not by signature.
- Ruled out: a failure under the change by itself: the recovery gives the precompile all the gas it has, not a fixed amount.

### Questions

- Who holds the quote signer key? Nothing on chain shows whether it is the owner's team or a service, so the action is left empty.
- The code is unverified: the comparison of the recovered address with slot 2 and the owner-only rule of the setter are read from disassembly and not from source; a second reader should confirm them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
