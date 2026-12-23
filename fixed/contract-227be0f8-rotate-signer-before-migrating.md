---
id: contract-227be0f8-rotate-signer-before-migrating
format: 2
title: Signed calls stop if the quote signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  code: decompiled
  code_url: code/0xc730b485220068261448c1d503d741b705f032f73e4c7c878f6e47a1c4aa0b0d.sol
  copies: 2
  family: 1cf869a4143eb214b70dbd724eed7c57
  admin: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 78552
impact: liveness
action: Install a new signer key with the owner's setter before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  has: 82805260015afa1561029c57
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  has: 6001600160a01b036002541692831561017357
  says: the signed path loads the signer from slot 2 and reverts if it is unset
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  has: 5b169081159182156120ac575b505061208457600190565b7f7f023c72000000000000000000000000000000000000000000000000000000005f5260045ffd
  says: a recovered address that is zero or differs from the stored signer reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  has: 5b6001600160a01b035f5416330361019b576001600160a01b03168015610173577fffffffffffffffffffffffff000000000000000000000000000000000000000060025416176002555f80f35b
  says: a function callable only by the address in slot 0 writes a nonzero new signer into slot 2
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: dispatch
  bytecode: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  has: 63fffac7ed0361000e57346101c357
  says: selector 0xfffac7ed reaches the signer setter
  for:
  - action
  - evidence-2
- id: flag
  bytecode: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  has: 60ff5f5460a01c16156102a757
  says: the signed path requires the flag byte of slot 0 to be set
  for:
  - what
- id: slot0
  storage: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: slot 0 holds the owner 0x0bc6…dcd8 with the trading flag set
  for:
  - admin
  - what
- id: owner
  storage: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: the owner allowed to call the setter is 0x0bc6…dcd8
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  min: 192
  says: the owner is a key that has sent transactions
  for:
  - action
  - justification
- id: signer
  storage: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  slot: '0x2'
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: the stored signer is 0x57ed…6d05
  for:
  - notes
- id: signer-eoa
  code: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: tx
  tx: '0x2c8bd6454f8cba30901984a90d8b4feaf70210160eb66246566798d33792a0c0'
  to: '0x227be0f88ecb7899a0e6e0347888b909d622c8e1'
  ok: true
  says: a call to the signed function 0x39ecce49 succeeded at block 26,213,059
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-227be0f8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/direct-path: the signature is required only when one of three 16-bit quote fields (offsets
    0x80/0xa0/0xe0) is nonzero. Otherwise 0x39ecce49 skips the recovery (0x1f4f -> 0x20ef returns 0). The card should
    say that only quotes carrying those fields need the signer, and that other calls run unsigned.; Code line: the
    card cites code/0xc730b485...0b0d.sol, but no such file exists under code/. (the card was edited after this
    answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified trading code whose signed call recovers an ECDSA signature and reverts unless it equals
    the signer stored in slot 2 (no code at the block); the live owner key replaces it with 0xfffac7ed. Kept as
    an INFORMATIONAL PQ-17 migration notice on bytecode and decompiled evidence, a candidate; whose stays an open
    question. Corrections by the reader on the refuter''s objections: the signature is checked only when one of
    three fields of the call''s input is nonzero, so the card now says some calls need the signer, not every call;
    the decompiled code the card links was missing from code/, so it is added under its code hash (checked at the
    block).'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All claims settled: bytecode checks ec/cmp/revert/setter/dispatch/flag plus node reads slot0, signer, signer-eoa and tx back a stored, owner-replaceable quote signer, which fits PQ-17"
  claims: "07b3a1fc11c802df11be426ff0c39f8b306e0a89abde1c055bff6e504cba7902"
related: []
---

## What happens

Some calls to this contract recover an ECDSA signature and revert unless it matches one stored signer key. Trading is enabled at the block and the call was used within 90 days. If the signer's account takes real code, the calls that need its signature fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x227be0f88ecb7899a0e6e0347888b909d622c8e1#code) compares the recovered address with the stored signer and reverts on a mismatch.
- The owner can replace the signer through an owner-only function in the [same code](https://etherscan.io/address/0x227be0f88ecb7899a0e6e0347888b909d622c8e1#code).
- A [signed call](https://etherscan.io/tx/0x2c8bd6454f8cba30901984a90d8b4feaf70210160eb66246566798d33792a0c0) to this contract succeeded at block 26,213,059.

## Reviewer notes

### Mechanism

Selector 0x39ecce49 first requires the trading flag (byte 20 of slot 0) to be set (bytecode at 0x957), then builds a hash over the caller, the quote fields, the chain id and this address, and recovers it at 0x3064 by a staticcall to 0x01 with all remaining gas. At 0x1f8b it loads the signer from slot 2 (reverting 0x5a283a06 if unset); at 0x206d it reverts 0x7f023c72 when the recovered address is zero or differs from it. Selector 0xfffac7ed (dispatcher at 0xe6, body at 0x126) requires the caller to be the address in the low 20 bytes of slot 0 and a nonzero argument, then writes it into slot 2. Slot 2 holds 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05, a key with no code and nonce 0, the address recovered in the three latest traced calls. Slot 0 holds owner 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 (no code, nonce 192) with the flag byte set to 1. The owner can clear the flag with 0x17700f01.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the code holds no 0x1626ba7e and the only slot-2 reads are the setter and the comparison.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: the trading flag is set and the owner is a live key with no code.
- Ruled out: the old template note (a Legion sale): this code is not a Legion sale; the signer is in slot 2 and set by the owner directly.

### Questions

- Who holds the signer key 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05 and whose funds the signed calls move cannot be read from the unverified code; it is left open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
