---
id: contract-978889a2-rotate-signer-before-migrating
format: 2
title: Signed NFT mints stop if the minter's signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  code: bytecode
  code_url: https://etherscan.io/address/0x978889a2fafb15e935cd8e07106be92353a4aa25#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 74
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: nft-name
  call: '0x79121e9ffa0390c617da70cad6d11610856a7d18'
  fn: name()(string)
  is: Nonco Genesis
  says: the minted token is Nonco Genesis
  for:
  - what
- id: mint-call
  bytecode: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  has: 7f00000000000000000000000079121e9ffa0390c617da70cad6d11610856a7d1873ffffffffffffffffffffffffffffffffffffffff1663ce1a02a8
  says: the mint helper calls the NFT contract's mint function 0xce1a02a8
  for:
  - what
- id: forge-flow
  bytecode: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  has: 6109296109203387876107fc565b86868686611c0d565b61093233611af156
  says: the signed mint builds the digest from the caller, checks the signature, then mints to the caller
  for:
  - notes
- id: signer
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  fn: signer()(address)
  is: '0xed48df411c5f0da51fceeffd8c099f3956468aa6'
  says: the stored signer key
  for:
  - action
- id: signer-code
  code: '0xed48df411c5f0da51fceeffd8c099f3956468aa6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: flags
  storage: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  slot: '0x1'
  is: '0x000000000000000000000101ed48df411c5f0da51fceeffd8c099f3956468aa6'
  says: slot 1 holds the signer and both open flags (bytes 20 and 21) set to 1
  for:
  - what
- id: flag-forge
  bytecode: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  has: 600160159054906101000a900460ff16
  says: the signed mint reads the flag in byte 21 of slot 1 before anything else
  for:
  - what
- id: flagset-owner
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x61c874390000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  is: 0x
  says: the owner can set the minting flag
  for:
  - what
- id: flagset-other
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x61c874390000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: anyone else is refused
  for:
  - what
- id: mint-sim
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x40455cfd00000000000000000000000000000000000000000000000000000000000abc01000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041a0415f9db5aa98034a9a34c25eb648f098289cf150f4b5bb9ab9079a88edae277c8b9004b19c74428309c4bc11e5b51d6290c276ce68fc0d8beb3a7f29cc96681b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x978889a2fafb15e935cd8e07106be92353a4aa25':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000001012c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: '0x000000000000000000000000000000000000000000000000000000000000088a'
  says: 'with the signer slot set to a test key, a signature from that key mints token 2186 to a fresh caller at
    the block: every other guard passes'
  for:
  - what
  - whose
- id: nosig
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x40455cfd00000000000000000000000000000000000000000000000000000000000abc01000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041a0415f9db5aa98034a9a34c25eb648f098289cf150f4b5bb9ab9079a88edae277c8b9004b19c74428309c4bc11e5b51d6290c276ce68fc0d8beb3a7f29cc96681b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: the same call against the real signer is refused with the bad-signature error
  for:
  - what
- id: ecdsa65
  bytecode: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  has: '604183839050146'
  says: the recovery refuses any signature that is not 65 bytes
  for:
  - evidence-1
  - what
- id: signer-cmp
  bytecode: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  has: 60015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16611cdf868484611dd9565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must equal the signer stored in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  fn: owner()(address)
  is: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  says: the owner at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  min: 35
  says: the owner has sent transactions
  for:
  - notes
- id: setsigner-owner
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x6c19e7830000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23'
  from: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  is: 0x
  says: the owner can replace the signer with setSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setsigner-other
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x6c19e7830000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: anyone else is refused
  for:
  - action
  - evidence-3
  - justification
- id: ownermint
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x3b269cea0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5'
  is: '0x000000000000000000000000000000000000000000000000000000000000088a'
  says: the owner can mint a token to any address without a signature
  for:
  - what
- id: ownermint-other
  call: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  data: '0x3b269cea0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: anyone else is refused
  for:
  - what
- id: mint-tx
  tx: '0xc63ee0611f457b8123426b7e2b1d8c0aabebdf5c82e743492a2851d9a1b75bd5'
  to: '0x978889a2fafb15e935cd8e07106be92353a4aa25'
  ok: true
  says: a signed mint call that succeeded
  for:
  - evidence-2
  - whose
- id: mint-log
  logs: '0x79121e9ffa0390c617da70cad6d11610856a7d18'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26287547
  to: 26287547
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000c824ece98fa0fb5df5240dcb92a1cd2bf552174e'
  - '0x0000000000000000000000000000000000000000000000000000000000000889'
  count: 1
  says: that transaction minted token 2185 to its sender
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-978889a2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Nonco Genesis minter: mints to anyone bringing a 65-byte ECDSA signature from the signer
    in slot 1, with no ERC-1271 path; the same check guards the exchange function 0x946e7c87. Candidate INFORMATIONAL
    PQ-17 from bytecode, live: both flags set; only the owner, a live account, can change them or the signer with
    setSigner. whose users. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint-sim with a test signer mints at the block (flags set, slot 1), nosig/ecdsa65/signer-cmp/no1271 show only the stored EOA key passes; setSigner is owner-only"
  claims: "cbb3a97cb640e33d85e3af5f4d5a5dce861c85c3ede5eca87ac68f461c152ef3"
related: []
---

## What happens

This contract mints Nonco Genesis NFTs to callers who bring a signature from one stored signer key. Signed minting is open at the block; the owner can close or reopen it. If the signer's account takes real code, signed mints stop until the owner replaces the key; the owner can also mint directly.

## Evidence

- The [contract's code](https://etherscan.io/address/0x978889a2fafb15e935cd8e07106be92353a4aa25#code) accepts only a 65-byte signature that recovers to the stored signer, with no ERC-1271 check.
- A [signed mint](https://etherscan.io/tx/0xc63ee0611f457b8123426b7e2b1d8c0aabebdf5c82e743492a2851d9a1b75bd5) on 2026-10-28 minted token 2185 to its sender.
- Only the [owner](https://etherscan.io/address/0xb617ddff236a1bafcd6901c4ae279b3d9d2cccb5) can call setSigner to replace the key.

## Reviewer notes

### Mechanism

Function 0x40455cfd (bytes32 nonce, uint256 deadline, bytes sig) needs the flag in byte 21 of slot 1 (set at the block), builds an EIP-712 digest of (caller, nonce, deadline), and calls the check at 0x1c0d: deadline not passed, nonce unused, then the recovery at 0x1dd9 (65 bytes only, low s, v 27 or 28, ecrecover precompile with all gas) must equal the signer in slot 1. It then calls the NFT 0x79121e9f... (selector 0xce1a02a8) to mint to the caller and requires the new id above slot 2 (2122). The same check guards a second signed function, 0x946e7c87, which exchanges tokens of three older collections and needs the flag in byte 20 of slot 1 (set at the block). Both flags are set by owner-only functions (0x61c87439, 0x5884a255); 0x85cae98d, owner-only, closes the exchange. setSigner (owner-only) replaces the key; 0x3b269cea lets the owner mint to any address without a signature. The owner is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the recovery rejects any signature that is not 65 bytes.
- Ruled out: a fixed gas amount: the precompile is called with all remaining gas (GAS before STATICCALL).
- Ruled out: a closed path: with the signer slot replaced by a test key, a signed mint from a fresh address succeeds at the block and returns token 2186; the NFT's own limits do not stop it.
- Ruled out: a key that is already a contract: the signer has no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
