---
id: contract-f702feb9-rotate-signer-before-migrating
format: 2
title: Trading contract refuses signed trades if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  code: bytecode
  code_url: https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55d585e5db04eb5d235bc086c3f16bac82d1acd0'
value:
  usd: 65
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSpectreSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: sel-place
  selector: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  fn: placeTradeUser(uint256,string,uint8,uint256,uint256,uint256,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches placeTradeUser, which takes v, r and s
  for:
  - what
- id: recover
  bytecode: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  has: 5b60006001611ebe8e8e8e8e8e8e8e8e8e61261c56
  says: placeTradeUser's check sets up a call to the ecrecover precompile (address 1) on the hash of the trade terms
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  has: 6000865af11515611f1357600080fd5b505060206040510351600a54909150600160a060020a0380831691161461103157600080fd
  says: the recovered address is compared with storage slot 10 and the call reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  has: 5b60005433600160a060020a0390811691161461135e57600080fd5b600160a060020a038116151561137357600080fd5b600a805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a038381169190911791829055
  says: setSpectreSigner requires the caller to be the owner in slot 0, refuses the zero address and writes the
    new key to slot 10
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-rotate
  selector: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  fn: setSpectreSigner(address)
  says: the code dispatches setSpectreSigner
  for:
  - action
  - evidence-2
- id: signer
  storage: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  slot: 10
  is: '0x0000000000000000000000004154791bd007e335eea489ce15618d067cde019c'
  says: the stored signer key is set
  for:
  - evidence-2
  - evidence-3
  - what
- id: signer-code
  code: '0x4154791bd007e335eea489ce15618d067cde019c'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: owner
  storage: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  slot: 0
  is: '0x00000000000000000000000055d585e5db04eb5d235bc086c3f16bac82d1acd0'
  says: the owner that can replace the signer is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x55d585e5db04eb5d235bc086c3f16bac82d1acd0'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: frozen-guard
  bytecode: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  has: 5b60075460ff1615610f0057600080fd
  says: placeTradeUser reverts when the low byte of slot 7, the freeze flag, is set
  for:
  - evidence-3
- id: frozen
  storage: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  slot: 7
  is: '0x0000000000000000000000f39400641742e42645e9b8f33012ebfb5b8081de00'
  says: the freeze byte of slot 7 is 0, so trading is not frozen
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f702feb9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract, judged from bytecode (candidate): placeTradeUser accepts a trade
    only when the ECDSA signature recovers to the signer in slot 10, no ERC-1271; the owner (account without code)
    replaces it with setSpectreSigner. Not frozen at the block. A migration notice: INFORMATIONAL PQ-17 (was LOW).
    whose left empty (0.036 ETH, owner not shown). Flagged operators may also open trades without a signature; the
    card does not deny it. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare check: recovered address must equal slot 10 signer, else revert; rotate check: owner-only setSpectreSigner writes slot 10; signer and owner have no code; freeze byte is 0"
  claims: "c5bf3df4c9e649d04bcf1fdff2deeb55383a9a564a9b916000c3574c4c9a2bfd"
related: []
---

## What happens

This trading contract opens a user's trade in placeTradeUser only if the signature on its terms recovers to the signer key it stores. If that signer's account takes real code, signed trades are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code) compares the recovered address with the stored signer and reverts when they differ.
- [setSpectreSigner](https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code) lets the owner replace the signer; the owner and the signer are accounts without code.
- [The trade gate](https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code) is open: the freeze flag is off and the signer is set.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. placeTradeUser (selector 0x714491ca, entry 0x0506, body 0x0ef0) reverts if the low byte of slot 7 (freeze flag) is set, requires slots 7 (high bytes), 8, 9 and 10 to hold non-zero addresses and slots 11-13 to be non-zero, and msg.value to equal an argument. It then hashes this contract's address, msg.sender and the trade terms (0x261c), calls the ecrecover precompile (address 1, all remaining gas, 0x1ea9-0x1f08) with the caller's v, r, s, and requires the result to equal slot 10 (0x1f1d-0x1f34), else reverts; only then is the trade stored (0x1f39). setSpectreSigner (0x982af999, body 0x1343) requires msg.sender to equal slot 0 (owner), refuses the zero address and writes slot 10. At the block slot 10 is 0x4154791bd007e335eea489ce15618d067cde019c and slot 0 is 0x55d585e5db04eb5d235bc086c3f16bac82d1acd0, both without code; the freeze flag is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the recovered address goes straight to the equality check with slot 10 (0x1f1d-0x1f34); the only EXTCODESIZE checks in the code guard outgoing calls to other contracts.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (0x1f07), so the price change alone does not break it.
- Ruled out: a direct path for the signer: placeTradeSpectre (0xf85f505c) places a trade without a signature, but only for callers in the admins mapping (slot 0x12), a separate role; whether the signer is an admin is not read.
- Ruled out: a proxy or copies: the code is not a proxy and the family has this one address.
- Ruled out: a frozen or unset path: slot 7's freeze byte is 0 and slot 10 holds a non-zero key at the block; the remaining checks in placeTradeUser depend on the trade's own arguments.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
