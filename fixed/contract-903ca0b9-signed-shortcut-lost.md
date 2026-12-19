---
id: contract-903ca0b9-signed-shortcut-lost
format: 2
title: MUSDC holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x903ca0b90d252120507921658548e2f644266fcd'
  code: bytecode
  code_url: https://etherscan.io/address/0x903ca0b90d252120507921658548e2f644266fcd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x903ca0b90d252120507921658548e2f644266fcd'
  is: contract
  bytes: 4215
  says: the address holds 4,215 bytes of contract code, the code read for this card
  for:
  - notes
- id: name
  call: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: name()(string)
  is: USD Coin
  says: the token's name() reads USD Coin
  for:
  - what
- id: symbol
  call: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: symbol()(string)
  is: MUSDC
  says: the token's symbol() reads MUSDC
  for:
  - what
- id: permit-fn
  selector: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-bytes-fn
  selector: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the code has a permit that takes the signature as bytes
  for:
  - evidence-1
  - what
- id: forward
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 63d505accf60e01b
  says: the bytes permit builds a call to the v, r, s permit (selector d505accf), which it sends to its own address
  for:
  - evidence-1
- id: recover
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 4d6f636b555344433a20696e76616c6964207369676e6174757265
  says: the code holds the invalid-signature revert message that permit raises when the recovered address is not
    the owner
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 0b135d3f
  absent: true
  says: the code holds no one-bit-shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-twin
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 9033610b6856
  says: approve passes msg.sender (CALLER) as the owner to the internal approval, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: 42116108a457
  says: permit compares block.timestamp with the signature's deadline and reverts once it has passed
  for:
  - what
- id: nonce-slot
  bytecode: '0x903ca0b90d252120507921658548e2f644266fcd'
  has: '60076020526040'
  says: permit reads and raises the owner's nonce in the mapping at slot 7
  for:
  - what
- id: no-owner
  selector: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: no-pause
  selector: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: supply
  call: '0x903ca0b90d252120507921658548e2f644266fcd'
  fn: totalSupply()(uint256)
  is: 1393796574908163946346000843784596303675393
  says: the token has a supply minted at this address, so it is set up and used here, not an idle implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-903ca0b9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): MUSDC holders whose accounts take real
    code lose signed permit approvals. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md checks all pass: both permits end in ecrecover (60015afa) with the invalid-signature revert, no 1271 selector in any form, approve uses CALLER (9033610b6856), no owner/paused"
  claims: "b747fb0704cc0248604a29e7fd385744a3870b6c6e665cb82d728a0e164e3ff4"
related: []
---

## What happens

This token (name USD Coin, symbol MUSDC) lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; approve keeps working, and so does an EIP-7702 delegation. Permit is live: the code has no owner or pause.

## Evidence

- Both permit functions in the [unverified code](https://etherscan.io/address/0x903ca0b90d252120507921658548e2f644266fcd#code) end in an ECDSA recovery that must match the holder; none asks the account.
- [approve](https://etherscan.io/address/0x903ca0b90d252120507921658548e2f644266fcd#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Read from the runtime bytecode (no verified source). permit(address,address,uint256,uint256,uint8,bytes32,bytes32) reverts once block.timestamp passes the deadline, raises the owner's nonce (mapping at slot 7), hashes the EIP-2612 permit typehash under the EIP-712 domain, calls the ecrecover precompile with all gas and requires the result to equal the owner argument, else reverts with an invalid-signature message; it then sets the allowance. permit(address,address,uint256,uint256,bytes) requires a 65-byte signature, splits it into r, s and v and calls the first permit at its own address. approve(address,uint256) sets the allowance of msg.sender with no signature. The code holds no ERC-1271 selector in any form, no owner() and no paused().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e, its one-bit-shifted form 0b135d3f, nor the legacy 20c13b0b is in the code.
- Ruled out: a guard that closes permit: the only checks on the path are the signature's own deadline and the owner's next nonce; the code has no owner() or paused() function.
- Ruled out: an implementation unused at its own address: totalSupply() here is non-zero, so tokens were minted at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
