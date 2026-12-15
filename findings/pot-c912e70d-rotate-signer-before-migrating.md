---
id: pot-c912e70d-rotate-signer-before-migrating
format: 2
title: Pot's voucher signer must rotate its key before that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Minting needs the stored signer's ECDSA signature; once that account takes real code, minting fails
  until it is rotated.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  name: Pot
  code: bytecode
  code_url: https://etherscan.io/address/0xc912e70d53544835845be713ca2f9dfa603d6c6c#code
  copies: 2
  family: 171528ca4a49b0276bd2efbde5113518
  upgradeable: 'no'
  admin: '0xc0766d28e0edf29caecd254265f09f8b54813f9f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setVoucherSigner before that key's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  fn: name()(string)
  is: Pot
  says: the token's own name is Pot
  for:
  - name
- id: supply
  call: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: signer
  call: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  fn: voucherSigner()(address)
  is: '0x5ffd657cf385624f970ee2c0de2bb796a034d928'
  says: the contract reports 0x5ffd…d928 as its voucher signer
  for:
  - justification
  - what
- id: slot8
  storage: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  slot: '0x8'
  is: '0x0000000000000000000000005ffd657cf385624f970ee2c0de2bb796a034d928'
  says: slot 8 holds that same signer, which the mint compares against
  for:
  - what
- id: owner
  call: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  fn: owner()(address)
  is: '0xc0766d28e0edf29caecd254265f09f8b54813f9f'
  says: the owner at the block is 0xc076…3f9f
  for:
  - evidence-2
  - what
- id: onlyowner
  call: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  fn: setVoucherSigner(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: anyone but the owner is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: rotate
  call: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  fn: setVoucherSigner(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0xc0766d28e0edf29caecd254265f09f8b54813f9f'
  is: 0x
  says: the owner's call to setVoucherSigner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  bytecode: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  has: 8160085f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: setVoucherSigner writes the address into slot 8
  for:
  - notes
- id: mintsel
  bytecode: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  has: 635626bfb4
  says: the mint's selector is in the dispatcher
  for:
  - notes
- id: ec
  bytecode: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  has: 5f6001888888886040515f8152602001604052604051611f4c9493929190612b17565b6020604051602081039080840390855afa
  says: the mint calls the precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  has: 60085f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610a3057
  says: after the recovery the code loads slot 8, masks it to an address and compares it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  has: 806040517fd855c4f400000000000000000000000000000000000000000000000000000000815260
  says: a recovered address that differs from slot 8 reverts with 0xd855c4f4
  for:
  - evidence-1
  - what
- id: price2
  call: '0xc912e70d53544835845be713ca2f9dfa603d6c6c'
  data: '0x5626bfb40000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x7f7d5b96000000000000000000000000000000000000000000000000000e35fa931a0000'
  says: two units without payment are refused, asking 0.004 ETH, so the mint costs 0.002 ETH a unit
  for:
  - what
- id: signercode
  code: '0x5ffd657cf385624f970ee2c0de2bb796a034d928'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing from the recovery when the recovered account's raw code is not empty and not
    a delegation
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c912e70d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pot''s contract at 0xc912e70d takes a voucher signed by the signer stored in slot 8: it calls the
    ecrecover precompile with all gas and reverts unless the recovered address equals that signer. setVoucherSigner
    is owner-only; the owner 0xc0763f9f is a live account with no code, and the signer 0x5ffd…d928 has no code and
    has never sent a transaction. No Pot token exists yet (supply 0) and minting costs 0.002 ETH a unit. A signer
    whose account takes real code cannot sign vouchers, so minting fails until the owner rotates the key: PQ-17
    migration notice, INFORMATIONAL; the code is unverified, so the card is a candidate.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The code calls the ecrecover precompile with all gas and reverts unless the recovered address equals the signer stored in slot 8; setVoucherSigner succeeds from the owner 0xc0763f9f in an eth_call and reverts for another caller; the signer 0x5ffd\u2026d928 and the owner are accounts with no code. Supply is zero, so the card's statement that no Pot token exists yet is true and its price claim (0.002 ETH a unit) is backed. A signer whose account takes real code cannot sign vouchers, so minting fails until the owner rotates: a PQ-17 migration notice at INFORMATIONAL, correctly a candidate because the code is unverified."
  claims: "43c763d64ca0ab72604f615d96eac8eba5fbf97eef7acad10bf737d4571a61fb"
related: []
---

## What happens

No Pot token exists yet; minting costs 0.002 ETH a unit and needs a voucher signed by the voucher signer. It recovers the signature and compares it with the signer stored in slot 8. If that account takes real code, recovery returns nothing and minting fails until the owner replaces it.

## Evidence

- [The code](https://etherscan.io/address/0xc912e70d53544835845be713ca2f9dfa603d6c6c#code) calls the precompile with all gas and reverts unless the recovered address equals the signer in slot 8.
- [setVoucherSigner](https://etherscan.io/address/0xc912e70d53544835845be713ca2f9dfa603d6c6c#code) is owner-only: it succeeds from the owner 0xc076…3f9f and reverts for anyone else.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing once the recovered account has real code, so this mint stops.

## Reviewer notes

### Mechanism

The mint (selector 0x5626bfb4) is the only function that calls the recovery precompile. It takes units, an expiry, two address arguments and a signature; it requires units != 0, msg.value = 0.002 ETH * units, expiry >= block.timestamp and an unused nonce (the fourth argument), then hashes an EIP-712 struct (typehash 0xac265b98…, the caller and the four arguments) under the domain (Pot, 1, chain 1, this address) and calls ECDSA.recover with all gas. The recovered address must equal the signer in slot 8 or the call reverts 0xd855c4f4; then the nonce is marked used, 1000e18 * units is minted to the caller and the ETH is forwarded to the treasury. setVoucherSigner (0xaf6e40d0) is onlyOwner, rejects the zero address and writes slot 8. Simulation at the block with slot 8 stubbed to a key I control: the mint succeeded; with another signer it reverted 0xd855c4f4; with a signature that recovers nothing it reverted 0xf645eedf (ECDSAInvalidSignature), which is what EIP-8151 produces once the signer's account has real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No fixed gas amount: the precompile is called with all remaining gas, so the rise in the recovery's price alone does not fail a call.
- Ruled out: No ERC-1271 path: the contract never calls a signer's isValidSignature; the one recovered address is compared only with the stored signer.
- Ruled out: The signer's account has no code at the block (an EOA that has never sent a transaction), so its signatures count today.
- Ruled out: Nothing has been minted: total supply is 0 and no function burns, so no mint has succeeded.
- Ruled out: The signer can only be changed by setVoucherSigner: the address is not a proxy, has no upgrade path, and no other function writes slot 8.
- Ruled out: Other addresses run this code (the header counts 2); this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
