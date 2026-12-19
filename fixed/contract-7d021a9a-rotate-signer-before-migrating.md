---
id: contract-7d021a9a-rotate-signer-before-migrating
format: 2
title: Trading contract's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed swaps fail once the signer key's account has real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  code: bytecode
  code_url: https://etherscan.io/address/0x7d021a9a50f09fcb6c5a0105ffd25eb957589935#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2327
impact: liveness
action: Have the owner set a new signer key before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: eth-sign
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash is wrapped as an Ethereum signed message before recovery
  for:
  - evidence-1
- id: hash-input
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 466101a0820152306101c0820152
  says: the signed hash includes the chain id and this contract's address
  for:
  - evidence-1
  - what
- id: signer-slot
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 73ffffffffffffffffffffffffffffffffffffffff600254
  says: the signature check loads the expected signer from storage slot 2
  for:
  - evidence-1
  - justification
  - what
- id: sig-revert
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 7f7f023c7200000000000000000000000000000000000000000000000000000000
  says: a signature that does not recover the stored signer reverts with error 0x7f023c72
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 6080810161ffff81511615801590611f6057
  says: the check first tests whether a 16-bit field of the order is zero
  for:
  - what
- id: gate-skip
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 5b50505f9056
  says: when the 16-bit fields are zero the check returns without a signature
  for:
  - what
- id: setter
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff5f5416330361019f5773ffffffffffffffffffffffffffffffffffffffff16801561017757
  says: the setter requires the caller to be the owner stored in slot 0 and a nonzero new address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-store
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 7fffffffffffffffffffffffff00000000000000000000000000000000000000006002541617600255
  says: the setter writes the new address into slot 2, the signer the check reads
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dispatch-setter
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 63fffac7ed
  says: the setter is reachable as function 0xfffac7ed
  for:
  - action
  - evidence-2
- id: signer-value
  storage: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  slot: 2
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: the stored signer is set at the block
  for:
  - what
- id: signer-code
  code: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner-slot
  storage: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  slot: 0
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: slot 0 holds the owner 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 and the trading flag set
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  is: 192
  says: the owner has sent 192 transactions, so it is a live key
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: pull-from-caller
  bytecode: '0x7d021a9a50f09fcb6c5a0105ffd25eb957589935'
  has: 7f23b872dd0000000000000000000000000000000000000000000000000000000081523360048201523060248201
  says: swaps pull the caller's own tokens with transferFrom(caller, this, amount)
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-7d021a9a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap contract (the old note''s Legion sale with legionSigner was the wrong code):
    swaps that set any of three 16-bit fields need an ECDSA signature (ecrecover, all remaining gas, no ERC-1271
    or code-size check) matching the signer stored in slot 2, 0x57ed...6d05 (no code, nonce 0); the owner-only setter
    0xfffac7ed is the only writer of slot 2, and the owner (no code, nonce 192) is live. Re-rated LOW to INFORMATIONAL,
    PQ-17 (migration notice): those swaps stop only if the signer key''s account takes real code, and the owner
    can rotate it first. Trading on, 0 ETH; the delegate-called libraries have no ecrecover. Candidate on bytecode;
    the 16-bit fields are not named as fees. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "1d192172295f4032371013398d6da5f241cc90b8f5595e6c0c0faf0dfd65acc4"
related: []
---

## What happens

This trading contract needs a signature from one stored signer key for swaps that set any of three extra 16-bit fields; swaps that leave them at zero need none. If the signer's account takes real code, those swaps fail; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [code](https://etherscan.io/address/0x7d021a9a50f09fcb6c5a0105ffd25eb957589935#code) recovers the signer with ecrecover over the caller, the swap, the chain and this address, and compares it with the stored signer.
- The [code](https://etherscan.io/address/0x7d021a9a50f09fcb6c5a0105ffd25eb957589935#code) lets its owner, an account with no code that has sent 192 transactions, store a new nonzero signer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Function 0x39ecce49 (a swap entry; it requires the trading flag, bit 160 of slot 0, which is set at the block) calls an internal check at 0x1d82. That check returns without a signature when three 16-bit fields of the order (offsets 0x80, 0xa0, 0xe0) are all zero (jump to 0x1f49, return 0). Otherwise it requires a nonzero address field, loads the signer from slot 2 (reverts 0x5a283a06 if unset), hashes caller, the order fields, chainid and address(this), wraps it as an eth_sign message, and at 0x3087 calls the ecrecover precompile with all gas. A mismatch reverts with 0x7f023c72. Function 0xfffac7ed requires msg.sender to equal the owner in the low 160 bits of slot 0, requires a nonzero argument, and writes it into slot 2. At the block, slot 2 holds 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05 (no code, nonce 0: it signs off-chain only) and the owner is 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 (no code, nonce 192). Swaps pull tokens from the caller with transferFrom(caller, this, amount).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a fixed gas amount: the only call to the precompile (0x3087) forwards all gas (PUSH1 0x01 GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: the old note's Legion sale reading (legionSigner, syncLegionAddresses): this code is a swap contract with no such functions; the stored key in slot 2 is set by the owner directly.
- Ruled out: an unset key: slot 2 holds a nonzero address with no code at the block.
- Ruled out: a recovery inside the delegate-called helpers (0x95acbf0a..., 0x5b39bbcd..., 0xb6065915..., 0x19afdfc7...): the recovery that matters is the precompile call in this address's own code; the helpers were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
