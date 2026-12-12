---
id: contract-1206640e-rotate-signer-before-migrating
format: 2
title: Signed quotes of this paused maker stop if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: paused, signer unset. Once set, a signer that moves to real code stops all quotes until
  replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1206640ebafac78e12045d487f523b20bf262fec'
  code: bytecode
  code_url: https://etherscan.io/address/0x1206640ebafac78e12045d487f523b20bf262fec#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 87
impact: liveness
action: Have the owner Safe set a new key with setSigner before the quote signer's account moves to real code.
evidence_level: bytecode
checks:
- id: fill
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 63b8631e7c14610
  says: the dispatcher routes selector 0xb8631e7c, the quote fill
  for:
  - what
- id: slotload
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 5b6004546001600160a01b0316916104fb611a9556
  says: the fill function loads the signer address from storage slot 4
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: ozerr
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 63f645eedf
  says: the recovery uses OpenZeppelin ECDSA, which rejects a zero recovered address with ECDSAInvalidSignature
  for:
  - notes
- id: cmp
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 5b9281159283156106ef575b5050506106e05760e4
  says: a zero signer reverts; otherwise the signature is recovered and compared, and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector does not occur in the code
  for:
  - evidence-1
  - what
- id: signer
  call: '0x1206640ebafac78e12045d487f523b20bf262fec'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the signer is unset at the block
  for:
  - evidence-2
  - justification
  - what
- id: slot4
  storage: '0x1206640ebafac78e12045d487f523b20bf262fec'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: storage slot 4, which the fill compares with, is zero
  for:
  - evidence-2
  - what
- id: paused
  call: '0x1206640ebafac78e12045d487f523b20bf262fec'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - evidence-2
  - justification
  - what
- id: setter
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 602061118a6119b7565b6111926120a7565b600480546001600160a01b0319166001600160a01b03929092169182179055
  says: setSigner reads an address, runs the owner check and writes it to slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 5b5f546001600160a01b031633036110d8
  says: the owner check reverts unless the caller is the owner in slot 0
  for:
  - action
  - evidence-2
  - what
- id: unpause
  bytecode: '0x1206640ebafac78e12045d487f523b20bf262fec'
  has: 5b34610220575f3660031901126102205761172a6120a7565b60ff196006
  says: unpause runs the owner check and clears the pause byte of slot 6
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1206640ebafac78e12045d487f523b20bf262fec'
  fn: owner()(address)
  is: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  says: the owner at the block
  for:
  - action
  - what
- id: safe
  call: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - action
  - what
- id: safeowners
  call: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  fn: getOwners()(address[])
  is:
  - '0x5cb358dba2d06915b55243ac8c0b91e32de1f6b6'
  - '0xe5246c4df6954c9f0a4b324b85eea51691b51fbd'
  - '0x5a85ceb2f25c2739599e3503f0d101718b979d3d'
  says: the owner Safe has three owners
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1206640e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified WraxMaker: a quote fill succeeds only when ECDSA recovers the signer in slot 4, no
    ERC-1271. Dormant: paused and signer unset at the block, but the live 2-of-3 Safe owner can unpause and call
    setSigner. A separate solver-only CoW fill needs no signature and is not the signer acting directly. PQ-17,
    INFORMATIONAL (re-rated from LOW), candidate (bytecode). Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fill 0xb8631e7c loads slot 4, reverts on a zero signer (0x6e0), recovers via precompile 1 with no 1271 selector; signer zero, paused, owner-only setSigner/unpause, 2-of-3 Safe owner"
  claims: "ef66b56cc62e14fbacdd4108801d4664f5258491ca002b6e240bdc5c68132b3c"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the fill loads the slot-4 signer, reverts on a zero signer, recovers by ECDSA only, and is paused with the signer unset"
  claims: "ef66b56cc62e14fbacdd4108801d4664f5258491ca002b6e240bdc5c68132b3c"
related: []
---

## What happens

This maker fills a quote only if ECDSA recovers its stored signer from the signature, with no ERC-1271 path. It is paused and its signer is unset; its owner, a 2-of-3 Safe, can unpause it and set a signer. A signer that moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1206640ebafac78e12045d487f523b20bf262fec#code) recovers the quote signature with ECDSA, compares it with the stored signer and has no ERC-1271 call.
- At the block [signer()](https://etherscan.io/address/0x1206640ebafac78e12045d487f523b20bf262fec#code) is the zero address and paused() is true; setSigner and unpause are owner-only.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Function 0xb8631e7c (the quote fill) loads the signer from storage slot 4 (offset 0x4e6), reverts with 0x1309a563 when the pause flag (low byte of slot 6) is set, requires the deadline and that the taker is the caller, builds an EIP-712 digest (domain WraxMaker, version 1), then: if the signer is zero it reverts with 0x5cd5d233 (offsets 0x57d-0x592, 0x6e0); otherwise it recovers the 65-byte signature through OpenZeppelin 5 ECDSA.tryRecover (precompile 1 with all gas, offset 0x2595; zero result rejected with 0xf645eedf) and reverts with 0x5cd5d233 unless the recovered address equals the signer (offset 0x738). This is the only call into the recovery routine. setSigner (0x6c19e783, offset 0x114e) calls the owner check at 0x20a7 (slot 0 must equal the caller) and writes slot 4. unpause (0x3f4ba83a, offset 0x1712) is owner-only and clears the pause byte; pause (0x8456cb59, offset 0xfe1) is open to the operator (slot 5) or the owner. The owner at the block is a Safe proxy with threshold 2 and three owners.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e does not occur in the bytecode, and the recovery has no code-size branch.
- Ruled out: a forged quote while the signer is unset: a zero signer reverts before any recovery (offsets 0x57d-0x592, 0x6e0), and a zero recovered address is rejected by tryRecover.
- Ruled out: a closed path: the pause and the unset signer are both reversible by the owner Safe (unpause and setSigner are owner-only and the owner is a live 2-of-3 Safe), so the path is dormant, not closed.
- Ruled out: a second recovery: the bytecode has a single call to precompile 1, reached only from function 0xb8631e7c; the frequently called function 0x56242fad does not recover a signature.
- Ruled out: a failure under EIP-8151 with nobody migrating: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount is involved; no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
