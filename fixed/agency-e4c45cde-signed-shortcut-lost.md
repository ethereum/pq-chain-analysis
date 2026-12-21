---
id: agency-e4c45cde-signed-shortcut-lost
format: 2
title: AGENCY token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  name: AGENCY
  code: bytecode
  code_url: https://etherscan.io/address/0xe4c45cde478891025e3d004af10879efc71cefc4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Sign permits or approve spenders before moving the signing account to real code; after that, approve directly.
evidence_level: executed
checks:
- id: code-main
  code: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  is: contract
  bytes: 3133
  says: the runtime code at this address is the 3,133-byte contract the card describes
  for:
  - evidence-2
  - what
- id: typehash
  bytecode: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 Permit typehash is in the runtime code, so the recovery belongs to the permit path
  for:
  - evidence-1
  - what
- id: ec-gas
  bytecode: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  has: '0x60015afa'
  says: the ecrecover call's gas operand is the GAS opcode (PUSH1 0x01, GAS, STATICCALL), not a fixed amount
  for:
  - justification
  - what
- id: no-erc1271
  bytecode: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector is absent from the runtime code: no contract-signature path'
  for:
  - notes
- id: name
  call: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  fn: name()(string)
  is: AGENCY
  says: the token's name is AGENCY
  for:
  - name
- id: ds
  call: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xa644fb4d16aee282b26b438b57bbd50ecd12bfbb0f4ea9d6cb04ee98e241bdf1'
  says: the cached domain separator the permit digest is built from
  for:
  - notes
- id: supply
  call: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion whole tokens are in circulation, held by their owners
  for:
  - whose
- id: nonce-slot
  storage: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  slot: '0xdb538cf8e5be159c15ffe3aca286e3a5673069b1f8d44e970958ef4029adad36'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the holder's nonce in the keccak256(owner, 7) mapping is 0, the value the signed digest binds
  for:
  - notes
- id: permit-ok
  call: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  data: '0xd505accf000000000000000000000000d141bb81f8bc60ffe41d96998246151b8f8dee2400000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c068fcb5b6f739f7cf5d7c2d2cb62bfb6184ded37dbb1ebec7409e9f8eb5b5dc35d3d9d8ab42b78cfdd0ed824d6d4a5632fa1ee0e5dfe2ff28787c03890237fe2'
  from: '0x00000000000000000000000000000000000000d2'
  says: a permit whose signature recovers to the owner named in the call succeeds, submitted by another address
  is: ''
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
  - whose
- id: permit-mismatch
  call: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000e200000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c068fcb5b6f739f7cf5d7c2d2cb62bfb6184ded37dbb1ebec7409e9f8eb5b5dc35d3d9d8ab42b78cfdd0ed824d6d4a5632fa1ee0e5dfe2ff28787c03890237fe2'
  from: '0x00000000000000000000000000000000000000d2'
  reverts_with: '0x4b800e46'
  says: the same signature with another address as owner reverts with the two-address invalid-signer error
  for:
  - evidence-1
  - what
  - whose
- id: permit-expired
  call: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  data: '0xd505accf000000000000000000000000d141bb81f8bc60ffe41d96998246151b8f8dee2400000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c068fcb5b6f739f7cf5d7c2d2cb62bfb6184ded37dbb1ebec7409e9f8eb5b5dc35d3d9d8ab42b78cfdd0ed824d6d4a5632fa1ee0e5dfe2ff28787c03890237fe2'
  from: '0x00000000000000000000000000000000000000d2'
  reverts_with: '0x62791302'
  says: a permit whose deadline has passed reverts with the expired-signature error carrying the deadline
  for:
  - notes
- id: approve-direct
  call: '0xe4c45cde478891025e3d004af10879efc71cefc4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 1000
  from: '0xd141bB81f8BC60fFE41D96998246151b8f8dEe24'
  is: true
  says: 'approve called directly by the holder returns true: the same act is open without a signature'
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
reviews:
- who: r-e4c45cde, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AGENCY (AGCY), an ERC-20 with EIP-2612 permit (unverified 3,133-byte code, judged from a full
    disassembly): permit hashes the standard Permit struct with the cached domain separator, recovers through one
    staticcall to the precompile whose gas operand is the GAS opcode (not the fixed-gas issue), and reverts ERC2612InvalidSigner
    unless the recovered address equals the owner named in the call - a calldata argument, not a stored key, the
    caller, or the contract''s own address (no stored-key issue, no PQ-15) - while approve runs the same write from
    msg.sender with no signature. PQ-19, INFORMATIONAL (the row was LOW), kept a candidate by its bytecode evidence
    with the refuter''s re-run as the second check: a holder whose account takes real code loses the permit path
    while approve keeps working; a delegation keeps recovers; nothing is locked. The executed probes prove the mechanism:
    a valid permit succeeds even when another address submits it, the same signature with another owner reverts
    0x4b800e46, an expired deadline reverts its own error, and a direct approve returns true. There is no owner,
    pause, mint or upgrade path in the 14-function dispatch. Refuter agreed with no objections; reader settled from
    the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the permit path hashes the standard EIP-2612 struct with the cached domain separator (re-read on chain, matching the EIP-712 domain for name AGENCY, version 1, chainid 1, this address), recovers through one staticcall to the precompile whose gas operand is the GAS opcode (bytecode check 0x60015afa, not PQ-14), and reverts ERC2612InvalidSigner unless the recovered address equals the owner named in the call (a calldata argument, not a stored key, the caller, or the contract's own address - no PQ-15); approve runs the same write from msg.sender with no signature. The executed probes back the mechanism: a valid permit succeeds even when another address submits it, the same signature with another owner reverts 0x4b800e46, an expired deadline reverts its own error, and a direct approve returns true - the PQ-19 shape: a holder whose account takes real code loses permit while approve keeps working, and an EIP-7702 delegation still recovers. There is no owner, pause, mint or upgrade path in the 14-function dispatch. The card is bytecode-level (unverified code, full disassembly) and states it; whose left unset is honest. No other card covers this address."
  claims: "ec4583bd5c28c2779116badf010300e292eeea24d672c77b7a70230f2018c220"
related: []
---

## What happens

A holder sets a spender allowance by signing a permit or by a direct approve call. The permit recovers the signature with the ecrecover precompile and reverts unless it equals the owner in the call. When a holder's account takes real code the permit stops; approve and a delegation keep working.

## Evidence

- The permit reverts unless the address the [ecrecover precompile call](https://etherscan.io/address/0xe4c45cde478891025e3d004af10879efc71cefc4#code) returns equals the owner named in the call.
- A permit signed for the [holder's own address](https://etherscan.io/address/0xe4c45cde478891025e3d004af10879efc71cefc4#code) succeeds at the block even when another address submits it.

## Reviewer notes

### Mechanism

The runtime's entry dispatch (0x0000-0x00b5) selects 14 functions: the ERC-20 set, DOMAIN_SEPARATOR, nonces, the EIP-5267 eip712Domain report, and permit (selector 0xd505accf) at 0x010a; there is no owner, pause, mint or upgrade path. permit reads value, deadline and v from calldata, reverts with an expired-signature error carrying the deadline once the block timestamp passes it (checked before anything else), reads the holder's current nonce from the mapping keyed keccak256(owner, 7), writes the incremented nonce back, hashes abi.encode(PERMIT_TYPEHASH 0x6e71edae..., owner, spender, value, nonce, deadline) and wraps it as keccak256(0x1901, DOMAIN_SEPARATOR, structHash) with the cached domain separator 0xa644fb4d... (the EIP-712 domain for the name AGENCY, version 1, chainid 1, this address). The recovery is one staticcall to the ecrecover precompile at 0x0b56 whose gas operand is the GAS opcode, so the call gets whatever gas remains. If the recovered address differs from the owner argument the call reverts with a two-address invalid-signer error (0x4b800e46, recovered first, owner second); otherwise it writes the owner's allowance for the spender and emits Approval. approve (0x095ea7b3 at 0x0629) runs the same approval write with msg.sender as the owner and no signature: the direct path beside the signed one. The comparison target is a calldata argument, not a stored key, the caller, or the contract's own address, and the signature is recovered and spent in the same call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the precompile call's gas operand is the GAS opcode (runtime 0x0b55), so the recovery gets whatever gas remains and nothing fails on the change's activation day.
- Ruled out: An ERC-1271 path or a stored signer key: the runtime has no isValidSignature selector and no key the recovered address is compared with; the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds that is checked later: the permit call recovers the signature and spends it in the same call, writing the allowance and emitting Approval; nothing is stored for a later step.
- Ruled out: The direct path missing: approve called by the holder itself sets the same allowance and returns true, executed as a read-only call at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
