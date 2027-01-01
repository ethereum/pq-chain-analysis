---
id: contract-4f6c266f-entry-by-own-signature-only
format: 2
title: Trades stop when a user's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An operator sends the signed-order batch; a user whose account takes real code cannot vouch there.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 207
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell users to finish trades before moving accounts to code, or accept ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: batch-sel
  bytecode: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  has: 6327e874ea
  says: the runtime code has the 0x27e874ea selector
  for:
  - evidence-1
  - what
- id: op-gate
  bytecode: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  has: 600960003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16151561055157600080fd
  says: 0x27e874ea requires the caller to be on a list in storage slot 9
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-trade
  bytecode: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  has: 63d8938437
  says: the runtime code has the 0xd8938437 trade selector
  for:
  - what
- id: ecrecover
  bytecode: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  has: 865af1151561207a57600080fd5b50506020604051035173ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054
  says: the trade code calls ecrecover with all gas, reverts when it returns nothing, and keys a mapping by the
    result
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: tx
  tx: '0xed1dd38d397025d476625b67ce7aefdd0e71e95a83eced050aa62c1ecc7650fe'
  to: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  ok: true
  says: a real trade transaction to the contract succeeded at block 6,594,776
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f6c266f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. Unverified 0x4f6c266f (18,967
    bytes): selector 0x27e874ea is gated on keccak256(caller,9) in storage slot 9; the trade selectors (0xd8938437
    and siblings) call ecrecover with all gas (0x206f), revert when it returns nothing, and key the account mapping
    by the recovered address (0x20b0-0x20c1). A real trade tx 0xed1dd38d... succeeded at block 6,594,776; the contract
    holds 0.1148 ETH. No ERC-1271 selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "9071ba95cbe168d1036c626007ca2387366e46efd4b6662de098ca75da0ac9d6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x27e874ea takes only listed operators, and the trade code keys the account by the recovered address and reverts on an empty one; a real trade succeeded."
  claims: "5684bff0eb670d49cbf6ad2fb141d0619387b4c67595291d061c75bdcb27687c"
related: []
---

## What happens

The code settles orders from signatures: it recovers the signer with ecrecover, reverts when it returns nothing, and keys the account record by that address. An operator on a list kept in storage sends the batch 0x27e874ea, so the signer cannot vouch; a 7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b#code) has selector 0x27e874ea, gated on a caller list in storage slot 9.
- Its [trade code](https://etherscan.io/address/0x4f6c266fa3608e1bc67ac6431fe15f97373fa48b#code) calls ecrecover, reverts when it returns nothing, and keys a mapping by the recovered address.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

Unverified code at 0x4f6c266f (18,967 bytes). Selector 0x27e874ea is the operator batch: its body checks a boolean at keccak256(caller, 9) (storage slot 9) and reverts when it is zero (0x4fa-0x550). The trade selectors (0xd8938437 and siblings) build the signed message, call ecrecover with all remaining gas (CALL at 0x206f), revert when the result is zero, and use the recovered address as the key of the account mapping (keccak256 + SLOAD at 0x20b0-0x20c1). The recovered signer is the user whose balance the order moves. The operator sends the batch, so the signer's code does not run in the transaction. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the trade reverts. A real transaction from 0xda3b29e1 called 0xd8938437 and succeeded at block 6,594,776; the contract holds 0.1148 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path: the trade functions need the signature; the owner can change the operator list but not the check.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that settles the order.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards all remaining gas (ecrecover).
- Ruled out: An unused address: a real trade transaction succeeded (tx) and the contract holds 0.1148 ETH.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
