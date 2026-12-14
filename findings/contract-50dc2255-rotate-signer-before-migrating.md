---
id: contract-50dc2255-rotate-signer-before-migrating
format: 2
title: Crate requests lose their signed path if the signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; a config role holder can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50dc22553988de047a00328963faee8ec5e19b12'
  code: bytecode
  code_url: https://etherscan.io/address/0x50dc22553988de047a00328963faee8ec5e19b12#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x50dc22553988de047a00328963faee8ec5e19b12'
  fn: name()(string)
  is: MotorHeads Scrap Crates
  says: the contract's token name on chain
  for:
  - what
- id: sig-entry
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 63317ff2a81461030a57
  says: the dispatcher sends selector 0x317ff2a8 (the signed settlement) to 0x030a
  for:
  - what
- id: hash
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 5b60405160208101904682523060601b604082015287605482015288607482015260748152610d1481610670565b5190207f19457468657265756d205369676e6564204d6573736167653a0a333200000000600052601c52603c600020
  says: the signed message is chainid, this address, the request and the value, with the eth_sign prefix
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 600092839182805260015afa156118ed57
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 600b54610d6e906001600160a01b03165b6001600160a01b031690565b6001600160a01b03909116146121d1565b61299d
  says: the recovered address is compared with the signer in slot 11, then the settlement at 0x299d runs
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 5b156121d857565b60405162461bcd60e51b815260206004820152600d60248201526c626164207369676e617475726560981b
  says: when the comparison fails the call reverts with 'bad signature'
  for:
  - evidence-1
- id: signer
  call: '0x50dc22553988de047a00328963faee8ec5e19b12'
  fn: signer()(address)
  is: '0x0fe3877dc27b20768110bc1de27aac5719312697'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x0fe3877dc27b20768110bc1de27aac5719312697'
  is: empty
  says: the signer has no code at the block, so its signatures still count
  for:
  - notes
- id: no-1271
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: no-1271-oz
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: direct
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 5b3461035c57604036600319011261035c5761114e6128ba565b61115661272f565b61116460243560043561299d565b600160055500
  says: function 0x44dbdac9 (body 0x1135) checks CONFIG_ROLE and runs the same settlement 0x299d without a signature
  for:
  - evidence-2
  - what
- id: direct-entry
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 6344dbdac9146102e757
  says: the dispatcher sends selector 0x44dbdac9 to 0x02e7, which jumps to 0x1135
  for:
  - notes
- id: set
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 5b3461035c57602036600319011261035c576004356113448161034b565b61134c61272f565b6001600160a01b0316801561139457600b80546001600160a01b031916821790557f9eaa897564d022fb8c5efaf0acdb5d9d27b440b2aad44400b6e1c702e65b9ed3600080a2
  says: setSigner checks CONFIG_ROLE, refuses zero, writes the new signer into slot 11 and emits SignerSet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-sel
  selector: '0x50dc22553988de047a00328963faee8ec5e19b12'
  fn: setSigner(address)
  says: the contract has setSigner
  for:
  - notes
- id: role-guard
  bytecode: '0x50dc22553988de047a00328963faee8ec5e19b12'
  has: 5b3360009081527fe17a3662b7be2cdde41358207b836de8e81394bf08bc2fa8bb14da2ac9638c01602052604090207f82db594318110a04b6349ce48645aa69f0892751bc893d15e61d9e2b9c4630f59060ff905b541615611a6e575056
  says: the guard at 0x272f reverts unless the caller holds CONFIG_ROLE (keccak 0x82db...30f5)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: config-holder
  call: '0x50dc22553988de047a00328963faee8ec5e19b12'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x82db594318110a04b6349ce48645aa69f0892751bc893d15e61d9e2b9c4630f5'
  - '0x95a6fb3087b3469ed777120052e0ac3f262c81c1'
  is: true
  says: 0x95a6...81c1 holds CONFIG_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder-nonce
  nonce: '0x95a6fb3087b3469ed777120052e0ac3f262c81c1'
  is: 598
  says: the config role holder is a live account that has sent transactions
  for:
  - action
  - evidence-2
- id: paused
  call: '0x50dc22553988de047a00328963faee8ec5e19b12'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50dc2255, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified MotorHeads Scrap Crates contract (bytecode evidence, candidate): signed settlement
    (0x317ff2a8) recovers with OpenZeppelin ECDSA and compares with the signer in slot 11 (no code). There is no
    ERC-1271 or code-size branch, and all gas is forwarded. A CONFIG_ROLE holder (an account with an EIP-7702 delegation)
    can replace the signer with setSigner, or settle a request itself without a signature. Migration notice under
    PQ-17, INFORMATIONAL (re-rated from the study''s LOW); it holds 0 ETH. The refuter agreed on every part; no
    corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show eth_sign recover compared with slot-11 signer, 'bad signature' revert; CONFIG_ROLE holder 0x95a6 (nonce 598) can setSigner or settle directly; not paused"
  claims: "bea9e7beb006304bf45fc602a06f9914716f5a2885a642547739698db1375b56"
related: []
---

## What happens

This MotorHeads crate contract settles pending requests with a value signed by its stored signer key, checked with ECDSA. If that account takes real code, signed settlements are refused; an EIP-7702 delegation keeps working. A config role holder can still settle directly or set a new signer.

## Evidence

- The [contract code](https://etherscan.io/address/0x50dc22553988de047a00328963faee8ec5e19b12#code) recovers the signed request with ECDSA and reverts "bad signature" unless it matches the stored signer.
- The [config role holder](https://etherscan.io/address/0x95a6fb3087b3469ed777120052e0ac3f262c81c1) can set a new signer with setSigner, or settle a request directly without a signature.

## Reviewer notes

### Mechanism

Unverified code (14,110 bytes), read from the bytecode with a decompiler's output as a guide. Selector 0x317ff2a8 (uint256 request, uint256 value, bytes signature) jumps to 0x0c9b: after a reentrancy guard it hashes chainid, this address, the request and the value, applies the eth_sign prefix, recovers the signature (helper at 0x28dd; the ecrecover STATICCALL at 0x36b8 forwards all gas), loads slot 11 (signer(), 0x0fe3...2697, no code, nonce 0, presumed live), and reverts 'bad signature' unless they are equal; it then runs the settlement at 0x299d, which reads and clears the pending request in mapping slot 0x10. Selector 0x44dbdac9 (uint256, uint256) jumps to 0x1135: reentrancy guard, the CONFIG_ROLE check at 0x272f (roles mapping, caller's membership, else revert), then the same settlement 0x299d with no signature. setSigner (0x6c19e783, body 0x1327) runs the same CONFIG_ROLE check, refuses zero, writes slot 11 and emits SignerSet. At the block 0x95a6...81c1 holds CONFIG_ROLE and DEFAULT_ADMIN_ROLE; it is an account with an EIP-7702 delegation and nonce 598, and it sent this contract's latest transactions. The contract is not paused and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e, its shifted form 0x0b135d3f, nor the legacy 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to address 1 with GAS forwarded.
- Ruled out: a signature another party already holds and relies on: the signed value is checked in the same call that settles the request, and a config role holder can settle the same request directly, so this is a notice, not a rated issue.
- Ruled out: a closed path: the contract is not paused and the signer is set; no replay of this contract is in the study's record, and its latest traced transactions (setActivationFee, withdraw, activate) made no recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
