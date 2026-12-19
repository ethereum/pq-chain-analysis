---
id: contract-87e321f2-rotate-signer-before-migrating
format: 2
title: Bridge claims stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signing key's account takes real code; the owner can replace it, so rotate
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87e321f2bef7111b8c3c311da5156fc605bcfe76'
  code: bytecode
  code_url: https://etherscan.io/address/0x87e321f2bef7111b8c3c311da5156fc605bcfe76#code
  proxy_of: '0xf0e9317e5861b318807f15998003e365d46c9022'
  copies: 2
  family: 6543bc8bb90396f9748a00b3fd883437
  upgradeable: 'yes'
  admin: '0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a fresh signing key with setSigner before the current signing key's account is ever moved to real
  code.
evidence_level: bytecode
checks:
- id: claimsel
  bytecode: '0xf0e9317e5861b318807f15998003e365d46c9022'
  has: '0x634a04864214'
  says: the claim function's entry selector is in the runtime code
  for:
  - what
- id: eip191
  bytecode: '0xf0e9317e5861b318807f15998003e365d46c9022'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the claim's message is hashed behind the Ethereum signed-message prefix
  for:
  - evidence-1
  - justification
  - what
- id: sbound
  bytecode: '0xf0e9317e5861b318807f15998003e365d46c9022'
  has: '0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'
  says: the recovery applies the standard ECDSA library's s-value bound and calls the precompile with all remaining
    gas
  for:
  - evidence-1
  - justification
  - what
- id: invalidsig
  bytecode: '0xf0e9317e5861b318807f15998003e365d46c9022'
  has: '0x4252494447453a20696e76616c6964207369676e6174757265'
  says: 'a signature that does not match the stored key reverts ''BRIDGE: invalid signature'''
  for:
  - evidence-1
  - what
- id: spentmark
  bytecode: '0xf0e9317e5861b318807f15998003e365d46c9022'
  has: '0x105b1c9958591e481cdc195b9d'
  says: a claim hash already used reverts 'Already spent', so a claim cannot be replayed
  for:
  - notes
- id: erc1271
  selector: '0xf0e9317e5861b318807f15998003e365d46c9022'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: 'no ERC-1271 path: a signer whose account holds code is never asked for its own answer'
  for:
  - justification
  - what
- id: mintsel
  bytecode: '0xf0e9317e5861b318807f15998003e365d46c9022'
  has: '0x6340c10f1960e01b'
  says: the claim's payout can mint the claimed token
  for:
  - what
- id: transfersel
  bytecode: '0xf0e9317e5861b318807f15998003e365d46c9022'
  has: '0x63a9059cbb60e01b'
  says: the claim's payout can move the token to the recipient
  for:
  - what
- id: signer
  call: '0x87e321f2bef7111b8c3c311da5156fc605bcfe76'
  fn: signer()(address)
  is: '0x4a68e0df7451aaaf0292663a10554e565b48d0fe'
  says: the stored signing key at the block
  for:
  - evidence-1
  - evidence-2
  - what
- id: signerslot
  storage: '0x87e321f2bef7111b8c3c311da5156fc605bcfe76'
  slot: '0xcc'
  is: '0x0000000000000000000000004a68e0df7451aaaf0292663a10554e565b48d0fe'
  says: the signing key sits in storage, in the slot the claim's check compares the recovered address against
  for:
  - what
- id: signercode
  code: '0x4a68e0df7451aaaf0292663a10554e565b48d0fe'
  is: empty
  says: the signing key's account has no code at the block, so claims work today
  for:
  - notes
- id: signernonce
  nonce: '0x4a68e0df7451aaaf0292663a10554e565b48d0fe'
  is: 0
  says: the signing key has never sent a transaction; it signs off chain
  for:
  - notes
- id: owner
  call: '0x87e321f2bef7111b8c3c311da5156fc605bcfe76'
  fn: owner()(address)
  is: '0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11'
  says: the owner at the block, the only account that can install a new signing key
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11'
  is: 97
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: setgate
  call: '0x87e321f2bef7111b8c3c311da5156fc605bcfe76'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can install a new signing key
  for:
  - action
  - justification
  - what
- id: claimcount
  call: '0x87e321f2bef7111b8c3c311da5156fc605bcfe76'
  fn: getClaimCount()(uint256)
  is: 1
  says: exactly one claim has been processed
  for:
  - evidence-2
- id: claimtx
  tx: '0xec0d679f191eccf6d34fc4d6f5554d8bfd46338240e9d1744ff473fb70a3a9ee'
  to: '0x87e321f2bef7111b8c3c311da5156fc605bcfe76'
  ok: true
  says: the one claim, a July 2023 transaction that succeeded with a signature from the stored key
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87e321f2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bridge proxy over an unverified implementation (EIP-1967 to 0xf0e9317e): the claim path reads
    the stored signer from slot 0xcc, recovers with one plain precompile call (all gas, no ERC-1271 selector, no
    code-size branch), reverts on a spent nonce, then mints or transfers; setSigner is owner-gated (owner a live
    key, 97 transactions). INFORMATIONAL PQ-17 notice, not LOW: if that signer account takes real code, claims revert
    until the owner installs a fresh key. Dormant (0 calls in 90 days, one claim ever, July 2023) but the path is
    open and both keys are set, which the card states. The row''s family has a second address; the card''s ruled_out
    covers the copies read at the block. Bytecode evidence and the open question about what a native claim pays
    keep it a candidate. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the claim recovers with one plain precompile call against the stored slot-0xcc key with no ERC-1271 fallback, the owner-gated setSigner writes that slot, and the July 2023 claim's signature still matches the stored key"
  claims: "d8cc11e421421384b887732052a523b9df90e29e6ccaf7e5ec10983894f923ef"
related: []
---

## What happens

A claim on this bridge carries a signature made with one stored signing key. It passes only when the signature recovers to that key; the tokens are then minted or moved. When the key's account takes real code, claims revert until the owner installs a fresh key; an EIP-7702 delegation keeps working.

## Evidence

- [Claims](https://etherscan.io/address/0x87e321f2bef7111b8c3c311da5156fc605bcfe76#code) are accepted only with a signature that recovers to the stored signing key; a wrong one reverts 'BRIDGE: invalid signature'.
- [The bridge's one claim so far](https://etherscan.io/tx/0xec0d679f191eccf6d34fc4d6f5554d8bfd46338240e9d1744ff473fb70a3a9ee) succeeded in July 2023, its signature matching the key still stored at this block.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xf0e9317e5861b318807f15998003e365d46c9022. Its claim entry (selector 0x4a048642) takes the token, the recipient, a network name, a source-transaction string and a 65-byte signature; the recorded call named network 'PULSECHAIN'. The claim body (runtime offsets 2875-3780) reverts 'Already spent' if the claim hash (mapping keyed at slot 0xcf) was used, then builds a packed message from the call's arguments, the bridge's own address and the chain id, hashes it behind the '\x19Ethereum Signed Message:\n32' prefix, and recovers with OpenZeppelin-style ECDSA: the 65-byte form, the s <= half-order bound (0x7fff...20a0), a STATICCALL given all gas. The recovered address must equal the value at storage slot 0xcc, else it reverts 'BRIDGE: invalid signature'. On a pass it marks the hash used, increments the claim counter (slot 0xd5, 1 at the block), emits the claim event, and pays out by the token's settings: mint (0x40c10f19) for tokens flagged mintable, a token transfer (0xa9059cbb) otherwise. setSigner(address) (0x6c19e783) writes slot 0xcc, owner-only. At the block the stored signer is 0x4a68e0df7451aaaf0292663a10554e565b48d0fe (no code, never sent a transaction; the 2023 claim recovered to it) and the owner is 0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11 (97 transactions). Slot 0xcc is read only by the signer getter, the claim check and the two writes; names are leads.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: 0x1626ba7e, 0x20c13b0b and 0x0b135d3f are absent from the code; the only test of a signer is the precompile recovery against slot 0xcc.
- Ruled out: fixed-gas recovery: the recovery call is given all gas, not a constant, so no fixed-gas row applies.
- Ruled out: a second signed path: the direct conversion function works from the caller's own tokens without a signature.
- Ruled out: path closed for good: no pause or flag shuts the claim path; the counter, the signer and the owner are live state at the block.
- Ruled out: not in use: no transactions in the study's 90-day window and one claim ever, but the path is open and owner and signer are set: a dormant finding, not a closed one.
- Ruled out: the row stands for 2 addresses on this code; the dossier names none, and this card claims only this address's state.
- Ruled out: a replay showing the break: the dossier lists no replay for this contract, so the finding rests on the code.
- Ruled out: whose the 0.004 ETH is: it sat there before the one claim and is still there, so value.whose is left empty.

### Questions

- What a native-token claim pays out: the one processed claim moved no funds and the bridge's balance did not change, so whether the native branch pays from this contract's balance is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
