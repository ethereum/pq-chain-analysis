---
id: contract-f0a4b79f-rotate-signer-before-migrating
format: 2
title: NFT mint owner should hand over ownership before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can first move ownership to another
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  code: bytecode
  code_url: https://etherscan.io/address/0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b#code
  copies: 2
  family: a1b8ab9e5311506b0eff46d65a1e84f8
  upgradeable: 'no'
  admin: '0xf9e66a72e7f5a1f034f6aa0c772940dde0e435ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call transferOwnership to a key that keeps signing before the owner's account takes real
  code.
evidence_level: bytecode
checks:
- id: owner
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  fn: owner()(address)
  is: '0xf9e66a72e7f5a1f034f6aa0c772940dde0e435ec'
  says: owner() returns this address
  for:
  - action
  - evidence-2
  - justification
- id: ownerslot
  storage: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  slot: 8
  is: '0x000000000000000000000000f9e66a72e7f5a1f034f6aa0c772940dde0e435ec'
  says: storage slot 8 holds this address
  for:
  - what
- id: ownereoa
  code: '0xf9e66a72e7f5a1f034f6aa0c772940dde0e435ec'
  is: empty
  says: this address has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xf9e66a72e7f5a1f034f6aa0c772940dde0e435ec'
  is: 8
  says: this account has sent 8 transactions
  for:
  - notes
- id: tokenname
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  fn: name()(string)
  is: X
  says: name() returns X
  for:
  - what
- id: mintsel
  bytecode: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  has: 63ef7cf42e
  says: the runtime code pushes the selector 0xef7cf42e
  for:
  - what
- id: no1271
  selector: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no selector 0x1626ba7e
  for:
  - what
- id: mintok
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  data: '0xef7cf42e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c98bb2f73a3cee8e0d7425a9e46f26d2ffa07f7c71752eb53f885754191d5b7c63f8277e772440ba3d1edcbe57a26fc83652897b153bd1226f09144df76aeef51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6dd6a18c0da13c4d60f039a465abb1a578ebac66'
  override:
    '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the price slot 13 set to zero, the call to 0xef7cf42e with quantity 1 and the 2022 voucher, from its
    buyer, returns without reverting
  for:
  - evidence-1
  - what
- id: swapowner
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  data: '0xef7cf42e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c98bb2f73a3cee8e0d7425a9e46f26d2ffa07f7c71752eb53f885754191d5b7c63f8277e772440ba3d1edcbe57a26fc83652897b153bd1226f09144df76aeef51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6dd6a18c0da13c4d60f039a465abb1a578ebac66'
  override:
    '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: 'PH: Invalid voucher.'
  says: 'the same call, with slot 8 set to 0x000000000000000000000000000000000000dead, reverts with PH: Invalid
    voucher.'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: otherbuyer
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  data: '0xef7cf42e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c98bb2f73a3cee8e0d7425a9e46f26d2ffa07f7c71752eb53f885754191d5b7c63f8277e772440ba3d1edcbe57a26fc83652897b153bd1226f09144df76aeef51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'PH: Invalid voucher.'
  says: 'the same call from 0x000000000000000000000000000000000000dead reverts with PH: Invalid voucher.'
  for:
  - what
- id: rotate
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf9e66a72e7f5a1f034f6aa0c772940dde0e435ec'
  is: 0x
  says: transferOwnership(0x000000000000000000000000000000000000dead) called from the owner returns without reverting
  for:
  - action
  - evidence-2
  - justification
- id: rotateguard
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6dd6a18c0da13c4d60f039a465abb1a578ebac66'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'the same call from 0x6dd6a18c0da13c4d60f039a465abb1a578ebac66 reverts with Ownable: caller is not the owner'
  for:
  - evidence-2
- id: supply
  call: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  fn: totalSupply()(uint256)
  is: 1
  says: totalSupply() returns 1
  for:
  - evidence-3
  - what
- id: minted
  storage: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: storage slot 0 holds 1
  for:
  - evidence-3
  - what
- id: minttx
  tx: '0x89b4429077245ad97bc6643148ed93633c525d0cf45ea34a8ad00526b95f6d15'
  to: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  ok: true
  says: this transaction to the contract succeeded
  for:
  - evidence-3
  - what
- id: invalid
  bytecode: '0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b'
  has: 50483a20496e76616c696420766f75636865722e
  says: 'the runtime code holds the text PH: Invalid voucher.'
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0a4b79f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: NFT sale mints need a voucher signed by the owner
    key, which the owner can hand on with transferOwnership; dormant. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b03ba20db2473d4450f62287386ee45fb60367ee558954905032a55308d7f636"
related: []
---

## What happens

This NFT sale (token name X) mints only against a voucher: an ECDSA signature over the buyer's address that must recover to the contract's owner, one key. If the owner's account takes real code, vouchers stop working; an EIP-7702 delegation keeps working. It is dormant: one token minted in total.

## Evidence

- [The mint function](https://etherscan.io/address/0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b#code) still accepts the 2022 buyer's voucher, and rejects it once the owner slot holds another address.
- [transferOwnership](https://etherscan.io/address/0xf0a4b79f6d846ecead7f327d944eb5d1f3c9045b#code), callable by the owner 0xf9e66a72e7f5a1f034f6aa0c772940dde0e435ec, replaces the key vouchers must recover to.
- [The only mint so far](https://etherscan.io/tx/0x89b4429077245ad97bc6643148ed93633c525d0cf45ea34a8ad00526b95f6d15) used an owner-signed voucher.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. The payable function 0xef7cf42e(uint8 quantity, bytes voucher) checks the per-wallet limit (slot 12), the supply cap of 8,000, price times quantity equal to msg.value (slot 13), msg.sender == tx.origin, then recovers the voucher with OpenZeppelin ECDSA over the Ethereum-signed hash of the caller's address and requires the result to equal owner() (slot 8), else it reverts with PH: Invalid voucher. Simulated at the block with the price set to zero: the 2022 buyer's voucher passes; with slot 8 changed, or from another caller, it reverts with that text. So exactly one key, the owner, gates every mint. transferOwnership (Ownable, owner only) rewrites slot 8 and runs today from the owner, an account with no code that has sent 8 transactions. The recovery is a STATICCALL with all remaining gas, so no gas amount is fixed. Under EIP-8151 an owner account with real code recovers nothing and every voucher fails; mints stop, nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector, and no function asks the owner's code.
- Ruled out: a mint without a voucher: 0xef7cf42e is the only payable function and the only one that raises the supply; the owner functions set price, per-wallet limit, base URI and reveal, and withdraw.
- Ruled out: a signature others relied on: a voucher only lets its own holder buy in the same call; nobody has paid against it, so it is not a recheck after reliance.
- Ruled out: an unset key: owner() is set, so a junk voucher is rejected (the call from another caller reverts).
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: funds locked: withdraw is an owner-only direct call, not a signed path; the contract holds about 0.0001 ETH.
- Ruled out: the other copy of this code, 0x056978019d14bdbc720d649b1cf2d56ceaf83046, is its own row and was not read here.

### Questions

- Who runs the owner account 0xf9e66a72e7f5a1f034f6aa0c772940dde0e435ec: no verified source or team record names the project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
