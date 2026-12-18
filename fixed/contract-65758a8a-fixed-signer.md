---
id: contract-65758a8a-fixed-signer
format: 2
title: Signed orders stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the signer is a constant in the code, so no setting
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  code: bytecode
  code_url: https://etherscan.io/address/0x65758a8ac660b8be0f301b43541b945871c4f088#code
  copies: 3
  family: 1fc5d73aa1431ef177a16a4168ebdb9a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Keep the signer account free of real code, or deploy a new contract with another signer before that account
  migrates.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  has: 806360b9af761461080357806391dd7346146107ae57806394d0d3a6146107805780639b45843c14610746578063a483f8c1146106f3578063ad5c4648146106c5578063adce8a2414610407578063bbc4f688146103b057
  says: the dispatcher routes 0x60b9af76 to 0x0803 and 0xadce8a24 to 0x0407, the two signed functions
  for:
  - what
- id: recover
  bytecode: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  has: 5b90604183036124e8578260201161018557803590836040116101855760208101359360401015610c7f576040013560f81c7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a084116124e057601b81106124c9575b9160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15
  says: the helper at 0x2437 takes a 65-byte signature, rejects a high s and calls the ecrecover precompile (address
    1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmpa
  bytecode: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  has: 5b519020612437565b6001600160a01b03807f000000000000000000000000ea2abb76e4a9babd568056e9c1ffad4bc6b924c21691160361038857
  says: the first signed function recovers its digest and reverts unless the result equals the constant 0xea2abb76…b924c2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmpb
  bytecode: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  has: 9161126592612437565b937f000000000000000000000000ea2abb76e4a9babd568056e9c1ffad4bc6b924c2946001600160a01b038616906001600160a01b03160361038857
  says: the second signed function recovers its digest and reverts unless the result equals the same constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  bytecode: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  has: 42861061069d5761012083016001600160a01b036110d682610fca565b16330361038857
  says: the second signed function checks the deadline and requires the caller to equal an address in the signed
    order
  for:
  - notes
- id: ownerdirect
  bytecode: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  has: 421161069d577f000000000000000000000000ea2abb76e4a9babd568056e9c1ffad4bc6b924c2946001600160a01b038616330361038857
  says: execute checks the deadline and requires the caller to be the constant address, with no signature
  for:
  - what
- id: no1271
  bytecode: '0x65758a8ac660b8be0f301b43541b945871c4f088'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: deleg
  code: '0xea2abb76e4a9babd568056e9c1ffad4bc6b924c2'
  is: delegation
  target: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  says: the signer's account holds an EIP-7702 delegation at the block, not real code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65758a8a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: two signed functions accept a message only when ECDSA recovers
    a signer written into the code, which no function can replace; that signer holds an EIP-7702 delegation at the
    block. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice; a candidate at bytecode level. The refuter
    agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signed functions compare the recovered signer with a constant (recover, cmpa, cmpb); no setter, no ERC-1271 (no1271); owner calls stay direct (ownerdirect); signer is delegated (deleg)"
  claims: "3bf8d0676ca0d112745e0ad620f90f599b2712aa2d948d1efe9b65e6aa1fb0df"
related: []
---

## What happens

This unverified trading contract accepts signed messages in two functions only when ECDSA recovers one address written into its code. If that account takes real code, both refuse its signatures; an EIP-7702 delegation keeps working. Its owner-only functions still accept direct calls.

## Evidence

- [The bytecode](https://etherscan.io/address/0x65758a8ac660b8be0f301b43541b945871c4f088#code) compares the recovered signer with the constant 0xea2abb76e4a9babd568056e9c1ffad4bc6b924c2 in both signed functions.
- [The signer's account](https://etherscan.io/address/0xea2abb76e4a9babd568056e9c1ffad4bc6b924c2) holds an EIP-7702 delegation, not real code, so it still signs here.

## Reviewer notes

### Mechanism

The dispatcher sends selector 0xadce8a24 to 0x0407 and 0x60b9af76 to 0x0803. Both read a deadline (revert 0x203d82d8 when passed) and a nonce in a used-nonce mapping (revert 0x1f6d5aef when used), build an EIP-712 digest and jump to the recovery helper at 0x2437: it takes a 65-byte signature, rejects a high s and calls the precompile at address 1 with all gas. The caller compares the result with the PUSH32 constant 0xea2abb76e4a9babd568056e9c1ffad4bc6b924c2 and reverts 0x05312688 otherwise (0x0536 and 0x1265). 0x60b9af76 (via 0x10af) also requires the caller to be an address named in the signed order (0x10d8). The signer is a constant in the code, not in storage, so no function replaces it. execute(bytes,bytes[],uint256) checks CALLER against the same constant (0x0921) and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code has no 0x1626ba7e.
- Ruled out: the family's replay of 0xa0db4ab3c4637d11c7a89277d1502b3729662a20065d413b6404e4e37d1389e0: its root call is handleOps (0x765e827f) and the signer is the account behind it, whose own validation also checks that key, so the revert is not cited.
- Ruled out: a fixed gas amount: the recovery call passes all remaining gas (GAS before STATICCALL at 0x24be).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
