---
id: contract-e15416ae-fixed-signer
format: 2
title: Listed buyers cannot mint here once the fixed signing key has real code
status: confirmed
severity: INFORMATIONAL
justification: A whitelist mint needs a signature by one fixed key; with real code there, buyers cannot vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/3ebedb1551b430ae4e9192ccce1f94cfb92cc6dffdb5acf0db02528d58d5c669.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the signing key's account takes real code, mint for the listed buyers by the admin's own call.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The real mint gets past the signature check one block before it was sent and fails with one digit changed; the sale is off but the signer can reopen it and take the ETH, and another sender is refused."
  claims: "1c73f7845792efb30005d820da8e4b2ac07e995bc2ea085a57a702ef42d404eb"
related: []
unfixed: third-party
checks:
- id: minted
  tx: '0xa003d2b77f215449f8d9d74ef3991270c4928ebec8a1187a714e7a5d7bc4be59'
  to: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  ok: true
  says: a listed buyer minted with a signature of that key
  for:
  - what
  - evidence-1
  - notes
- id: signer
  bytecode: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  has: 939b8bb461108bc6c6bbc5176a758d5d983b8fd8
  says: the signer is a constant in the code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: closed
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0xca6b5076000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x61cfef8e'
  from: '0x8e8757a8f8275e4824637488481641be37627bd9'
  says: the whitelist sale is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: reopen
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0x039b2ed70000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  from: '0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
  says: the same key can switch it on again by a direct call
  for:
  - what
  - evidence-3
  - notes
- id: reopen-other
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0x039b2ed70000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x82b42900'
  from: '0x1111111111111111111111111111111111111122'
  says: nobody else can
  for:
  - notes
- id: no-transfer
  selector: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - notes
- id: no-1271
  bytecode: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: real
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0xca6b50760000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413fdf502f4f515d513547b0eae6b92840344cd9588679316b743d936f39a7090551a3745a66a9dfd50af988f2c26a1fd31dbbf576153bfe1599869da06a7bafad1b00000000000000000000000000000000000000000000000000000000000000'
  at: 16295820
  from: '0x8e8757a8f8275e4824637488481641be37627bd9'
  reverts_with: '0xd0b32bf4'
  says: the real mint's signature passes the check in the block before it was sent and stops at the payment check
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0xca6b50760000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413fdf502f4f515d513547b1eae6b92840344cd9588679316b743d936f39a7090551a3745a66a9dfd50af988f2c26a1fd31dbbf576153bfe1599869da06a7bafad1b00000000000000000000000000000000000000000000000000000000000000'
  at: 16295820
  from: '0x8e8757a8f8275e4824637488481641be37627bd9'
  reverts_with: 'ECDSA: invalid signature'
  says: the same mint with one digit of the signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: other-sender
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0xca6b50760000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413fdf502f4f515d513547b0eae6b92840344cd9588679316b743d936f39a7090551a3745a66a9dfd50af988f2c26a1fd31dbbf576153bfe1599869da06a7bafad1b00000000000000000000000000000000000000000000000000000000000000'
  at: 16295820
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: '0x8baa579f'
  says: another sender of the same signature is refused
  for:
  - notes
- id: take
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0x51cff8d90000000000000000000000001111111111111111111111111111111111111122'
  from: '0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
  is: 0x
  says: the signer takes the ETH out by a direct call
  for:
  - whose
  - action
  - notes
- id: take-other
  call: '0xe15416aed055ed6053cf4ca122dbba4d14868603'
  data: '0x51cff8d90000000000000000000000001111111111111111111111111111111111111122'
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: nobody else can
  for:
  - whose
  - notes
---

## What happens

This NFT contract lets a listed buyer mint only with a signature by one key fixed in the code, which the buyer sends. If that key's account takes real code, the mint is refused and the buyer cannot make it vouch. Nothing replaces the key. The whitelist sale is off now; the same key can switch it on.

## Evidence

- [A buyer](https://etherscan.io/tx/0xa003d2b77f215449f8d9d74ef3991270c4928ebec8a1187a714e7a5d7bc4be59) minted with such a signature.
- The [decompiled code](code/3ebedb1551b430ae4e9192ccce1f94cfb92cc6dffdb5acf0db02528d58d5c669.sol) compares the signer with one constant address, which is also its admin, and has no function that sets another.
- The [contract](https://etherscan.io/address/0xe15416aed055ed6053cf4ca122dbba4d14868603) refuses whitelist mints at the block because the sale is off; its admin can switch it on by a direct call.

## Reviewer notes

### Mechanism

whiteListMint(uint256,bytes) (0xca6b5076, payable) wants the sale flag (byte 1 of slot 8), a caller that has not minted in this round, the price and the supply of the round, recovers an EIP-712 signature with ecrecover and compares it with the constant 0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8. The digest names the caller: another sender of the same signature is refused. The same key sets rounds and flags, takes the ETH out and can mint for a buyer by direct calls (whiteListMintOffChain, 0xe9daf565, and publicMintOffChain). publicMint needs no signature, but only runs in a public round.

### Checks

- eth_getCode at block 26,660,000: 7,701 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xe15416aed055ed6053cf4ca122dbba4d14868603: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $1
- The buyer's real mint gets past the signature check one block before it was mined and stops at the payment check (check real); with one digit of the signature changed it is refused with ECDSA: invalid signature (check changed), and another sender is refused with InvalidSignature (check other-sender).
- The signer can take the ETH out by a direct call (check take); nobody else can (check take-other).
- 231 tokens are minted at the block.
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: the buyer sends the signature and loses the mint.
