---
id: contract-9a009f7a-rotate-signer-before-migrating
format: 2
title: A dormant escrow's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace that key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  code: bytecode
  code_url: https://etherscan.io/address/0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: gate
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x73c357350000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000b300000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cdb507102fd763414db472e9f2dff68746860d4710be64e4063df44168c16f7e24c2a78d2ee294988640b90b295c8784b305b90c4f4fb4c7a6b158e68a15d550b00000000000000000000000000000000000000000000000000000000000000c3'
  from: '0x00000000000000000000000000000000000000ee'
  reverts_with: Must be gateway contract
  says: createEscrow accepts calls from the gateway contract only
  for:
  - notes
- id: open-bad
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x73c357350000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000b300000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cdb507102fd763414db472e9f2dff68746860d4710be64e4063df44168c16f7e24c2a78d2ee294988640b90b295c8784b305b90c4f4fb4c7a6b158e68a15d550b00000000000000000000000000000000000000000000000000000000000000c3'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  reverts_with: Must be signer
  says: a trade whose signature does not recover to the stored signer is refused
  for:
  - evidence-1
  - what
  - whose
- id: open-ok
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x73c357350000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000b300000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cdb507102fd763414db472e9f2dff68746860d4710be64e4063df44168c16f7e24c2a78d2ee294988640b90b295c8784b305b90c4f4fb4c7a6b158e68a15d550b00000000000000000000000000000000000000000000000000000000000000c3'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  override:
    '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000001c20f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: Must be dexc2c
  says: with slot 6 set to the signing key, the trade passes the signature check and stops at the data store
  for:
  - evidence-1
  - what
- id: cancel-bad
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0xb51075490000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000b300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bc199a77f3eab23b9dbb7fce0a87ed8a5248b73f3e51b749c73261775518bbb157dfad6da4ae45e64173ded58737689d17cbdba0a249a22de42dbd34bd6be40dc00000000000000000000000000000000000000000000000000000000000000b3'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  reverts_with: Must be signer
  says: a seller's cancel (the last argument is the seller) is refused without the stored signer's signature
  for:
  - evidence-1
  - what
  - whose
- id: cancel-ok
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0xb51075490000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000b300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bc199a77f3eab23b9dbb7fce0a87ed8a5248b73f3e51b749c73261775518bbb157dfad6da4ae45e64173ded58737689d17cbdba0a249a22de42dbd34bd6be40dc00000000000000000000000000000000000000000000000000000000000000b3'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  override:
    '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000001c20f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: Escrow does not exists
  says: with the stored signer set to the key that signed, the seller's cancel passes the signature check and reaches
    the escrow lookup
  for:
  - what
- id: slot
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: signer()(address)
  override:
    '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000001c20f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: signer() reads the slot the override replaces, slot 6
  for:
  - what
- id: signer
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: signer()(address)
  is: '0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7'
  says: the stored signer at the block
  for:
  - notes
- id: signer-code
  code: '0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x8e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - notes
- id: ecdsa
  bytecode: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  has: 6000865af1
  says: the recovery calls the precompile at address 1 with all remaining gas
  for:
  - justification
  - what
- id: no1271
  selector: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271-old
  selector: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 function selector
  for:
  - evidence-1
  - what
- id: rotate
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000d1'
  from: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  is: ''
  says: setSigner succeeds when the owner calls it
  for:
  - action
  - justification
- id: rotate-auth
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000d1'
  from: '0x00000000000000000000000000000000000000ee'
  reverts_with: ds-auth-unauthorized
  says: setSigner refuses any other caller
  for:
  - justification
- id: rotate-store
  bytecode: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  has: 80600660006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: the one write of an address into slot 6, the body of setSigner
  for:
  - action
  - justification
- id: authority
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: authority()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no authority contract is set, so the owner alone passes the auth check
  for:
  - notes
- id: owner
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: owner()(address)
  is: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-code
  code: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  min: 32
  says: the owner has sent transactions
  for:
  - what
- id: gw
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: gateway()(address)
  is: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  says: the gateway this contract accepts
  for:
  - notes
- id: gw-points
  storage: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  slot: 2
  is: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  says: the gateway's stored target is this contract
  for:
  - notes
- id: store
  storage: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  slot: 2
  is: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  says: this contract's data store
  for:
  - evidence-2
- id: dexc2c
  call: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  fn: dexc2c()(address)
  is: '0x98454073c701744186c54eebe0877b6d8f6da4c5'
  says: the data store serves another contract
  for:
  - evidence-2
  - what
- id: store-refuses
  call: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  data: '0x9831e8f50000000000000000000000000000000000000000000000000000000000001234'
  from: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  reverts_with: Must be dexc2c
  says: the data store refuses this contract's writes
  for:
  - evidence-2
  - what
- id: store-owner
  call: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  fn: owner()(address)
  is: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  says: the data store has the same owner
  for:
  - notes
- id: reopen
  call: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  data: '0xdf4292610000000000000000000000009a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  from: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  is: '0000000000000000000000000000000000000000000000000000000000000001'
  says: setDexC2C succeeds when the owner calls it
  for:
  - what
- id: reopen-auth
  call: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  data: '0xdf4292610000000000000000000000009a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  from: '0x00000000000000000000000000000000000000ee'
  reverts_with: ds-auth-unauthorized
  says: nobody else can
  for:
  - notes
- id: reopen-here
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x50272cd200000000000000000000000000000000000000000000000000000000000000d1'
  from: '0x3ac540649f7dbbb8de29f91713f46ea6342fb801'
  is: '0000000000000000000000000000000000000000000000000000000000000000'
  says: setEscrowData does not revert when the owner calls it
  for:
  - what
- id: enabled
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: enabled()(bool)
  is: true
  says: the contract is enabled
  for:
  - notes
- id: eth-listed
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  fn: listTokens(address)(bool)
  args:
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: true
  says: ETH is an allowed trade asset
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: relay-party
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x848204bd0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000b300000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000b3'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  reverts_with: Unrecognised party
  says: relay compares its recovered address with the trade's buyer and seller, not the stored signer
  for:
  - notes
- id: resolve-party
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x14d8aa6f0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000b300000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000011000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000320000000000000000000000008e7d2ecd5f0c96e40cef74c9bb366f73f30dfea7'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  reverts_with: Must be buyer or seller
  says: resolveDispute, sent for the arbitrator, requires a buyer's or seller's signature, not the stored signer's
  for:
  - notes
- id: reopen-store
  bytecode: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  has: 600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: the data store's one write of an address into slot 2, the body of setDexC2C
  for:
  - what
- id: reopen-slot
  call: '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae'
  data: '0x9831e8f50000000000000000000000000000000000000000000000000000000000001234'
  from: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  override:
    '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000009a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  reverts_with: Escrow not exists
  says: with slot 2 of the data store set to this contract, its write passes the caller check
  for:
  - what
- id: reopen-here-store
  bytecode: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  has: 600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: this contract's one write of an address into slot 2, the body of setEscrowData
  for:
  - what
- id: relay-cancel
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x848204bd0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b2000000000000000000000000283acb40cc56f11e8765a7b084cac4f27507da5200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000001ccdc652bc6fc905df8eb04588c0762a1445b98283cc14c98bedab92e08f9f6bf661e5d044f00c25232ef80b3e35defff606c39bdd8bf82cddc73c72f7bac5349f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000283acb40cc56f11e8765a7b084cac4f27507da52'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  override:
    '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000009a009f7ab7f3245cacf6c953d865a23ca1afceaf'
        '0xc4f2d1b2098feba11d4ff7e3f5c995d3f35f9fe449cdfde9ef05f7690a15a296': '0x0000000000000000000000000000000000000000000000000000000000000201'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: relay, instruction 2, signed only by the seller 0x283acb40cc56f11e8765a7b084cac4f27507da52 (caller = seller),
    cancels an existing ...
  for:
  - what
- id: relay-cancel-relayer
  call: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  data: '0x848204bd0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000b2000000000000000000000000283acb40cc56f11e8765a7b084cac4f27507da5200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000001ccdc652bc6fc905df8eb04588c0762a1445b98283cc14c98bedab92e08f9f6bf661e5d044f00c25232ef80b3e35defff606c39bdd8bf82cddc73c72f7bac5349f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000034b8d04dcc7d61c824352ff1986d70d50eb74493'
  from: '0xf2d48b82f2f90a0d589ea144579c6f8c5a10f652'
  override:
    '0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000009a009f7ab7f3245cacf6c953d865a23ca1afceaf'
        '0xc4f2d1b2098feba11d4ff7e3f5c995d3f35f9fe449cdfde9ef05f7690a15a296': '0x0000000000000000000000000000000000000000000000000000000000000201'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same seller-signed cancel, submitted with the relayer as caller, also completes without the stored signer
  for:
  - notes
- id: cancel-to-51de
  bytecode: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  has: 61316f8e8e8e8e8e8e8a60006151de56
  says: after the signer check, sellerCancel jumps into the cancel body at 0x51de
  for:
  - what
- id: relay-to-51de
  bytecode: '0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf'
  has: 600260ff168560ff1614156128845761287d8f8f8f8f8f8f8a886151de56
  says: relay sends instruction 2 from a recovered seller into the same cancel body at 0x51de
  for:
  - what
- id: seller-eoa
  code: '0x283acb40cc56f11e8765a7b084cac4f27507da52'
  is: empty
  says: the test seller is a plain account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9a009f7a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''both stop'' is wrong: a seller can still cancel through relay (instruction 2) with
    only their own signature, into the same cancel body as sellerCancel; the card should say only opening trades
    stops, and cancelling stays open through relay (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified escrow contract (bytecode, so a candidate): createEscrow and sellerCancel need an
    ECDSA signature from the one signer key in slot 6, and only the owner (a live account, no code) can replace
    it with setSigner. Dormant: its data store 0xde10 serves another contract (0x9845) and refuses this one, and
    the owner can switch it back. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected that sellers keep a
    cancel path; the reader agreed and corrected what-2: opening stops, and sellers still cancel through relay with
    their own signature (refuter checks relay-cancel, relay-cancel-relayer, cancel-to-51de, relay-to-51de and seller-eoa
    added; the mechanism extended; What happens shortened). Lead for the lane task: successor 0x9845 runs different
    code with the same signer key.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: brief.md confirms the stored ECDSA signer gates opening, owner setters can reopen the dormant path and rotate the key, and seller-signed relay cancellation survives; no duplicate exists."
  claims: "d8e3b07a28d8e8dbc88dfd3ad7168b7965af3fe068a14d2e27a3eb7fe3a55d09"
related: []
---

## What happens

It opens a trade, or lets a seller cancel one, on an ECDSA signature of one stored signer key. If that key's account moves to real code, opening stops; sellers still cancel through relay with their own signature. It is dormant: its data store serves another contract; the live owner can switch it.

## Evidence

- [The code](https://etherscan.io/address/0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf#code) reverts with "Must be signer" unless the recovered address is the stored signer; it has no ERC-1271 check.
- [Its data store](https://etherscan.io/address/0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae#code) serves another contract and refuses this one with "Must be dexc2c".

## Reviewer notes

### Mechanism

The gateway contract, whose stored target is this address, forwards createEscrow and sellerCancel; this contract accepts them only from that gateway. createEscrow hashes the trade terms, adds the payment window and expiry, prefixes the Ethereum signed-message header and recovers the signer through the precompile with all remaining gas; it reverts with "Must be signer" unless the result equals the address in slot 6, which signer() returns. sellerCancel does the same over the trade hash, an instruction byte and a time. No ERC-1271 selector is in the code. setSigner, behind the DSAuth check (owner, no authority set), is the one write of an address into slot 6. At the block the signer is an account with no code that has sent no transaction, the owner is a live account without code, the contract is enabled and ETH is an allowed asset, and it holds no ETH. Both signed paths are dormant: the data store at slot 2 serves another contract and refuses this one with "Must be dexc2c"; the owner can reopen them by pointing the data store back here (setDexC2C) or by giving this contract a new store (setEscrowData). A call with slot 6 replaced by the signing key passes the signature check on both paths. A seller's cancel does not depend on the signer key: relay with instruction 2 and the seller's own signature enters the same cancel body (0x51de) that sellerCancel reaches after its signer check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas.
- Ruled out: relay and resolveDispute: they compare the recovered address with the trade's buyer or seller, not the stored signer; they are other signed paths, outside this notice.
- Ruled out: the contract the data store now serves, 0x98454073c701744186c54eebe0877b6d8f6da4c5, runs other code with the same signer; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
