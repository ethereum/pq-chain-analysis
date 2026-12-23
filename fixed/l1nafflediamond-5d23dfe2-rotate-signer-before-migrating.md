---
id: l1nafflediamond-5d23dfe2-rotate-signer-before-migrating
format: 2
title: Collection whitelist signatures stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the admin can replace it with setSignatureSignerAddress first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5d23dfe21d547cf30ef4da045003577bd1a74f59"
  name: "L1NaffleDiamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d23dfe21d547cf30ef4da045003577bd1a74f59#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x269dcf7ef91d7d30ae037f879b9314953bf03d7f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the collection signer with setSignatureSignerAddress before its account takes real code.
evidence_level: source
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a1ca-bb04-7659-aed1-2c88a40b3dd8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real naffle call gets past the signature and is refused with one digit changed; the admin role replaces the signer with a direct call."
  claims: "03b3161de5fa9dcddc2e2b150dddce71da77be187ee7da22d3ea3704014121eb"
related: []
checks:
- id: owner
  call: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  fn: owner()(address)
  is: '0x269dcf7ef91d7d30ae037f879b9314953bf03d7f'
  says: the diamond owner at the block
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x269dcf7ef91d7d30ae037f879b9314953bf03d7f'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - notes
- id: owner-nonce
  nonce: '0x269dcf7ef91d7d30ae037f879b9314953bf03d7f'
  is: 11
  says: the owner account has sent 11 transactions, a live key
  for:
  - action
  - notes
- id: has-admin-role
  call: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x269dcf7ef91d7d30ae037f879b9314953bf03d7f'
  is: true
  says: the owner holds the DEFAULT_ADMIN_ROLE that can replace the signer
  for:
  - what
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  slot: '0x470a3a09bc7c093da4939d34501d4f187895d1929b6aa0b7092dcd8f223c67c3'
  is: '0x000000000000000000000000269dcf7ef91d7d30ae037f879b9314953bf03d7f'
  says: the stored signatureSigner at the block is the owner account
  for:
  - what
  - evidence-2
  - notes
- id: naffle-count
  storage: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  slot: '0x470a3a09bc7c093da4939d34501d4f187895d1929b6aa0b7092dcd8f223c67be'
  is: '0x0000000000000000000000000000000000000000000000000000000000000016'
  says: 22 naffles have been created at the block
  for:
  - evidence-3
  - notes
- id: founders-key
  call: '0x02eab30603dad3e17d0bda0f14a683f51475cd99'
  fn: totalSupply()(uint256)
  is: '350'
  says: the founders key NFT has 350 tokens, so creators can hold one
  for:
  - what
  - evidence-3
  - notes
- id: founders-key-name
  call: '0x02eab30603dad3e17d0bda0f14a683f51475cd99'
  fn: name()(string)
  is: Naffles Founders Keys
  says: the founders key contract is the Naffles Founders Keys NFT
  for:
  - notes
- id: validate-sig
  source: '0x280c79f6ab671886b04b5af2a9d888a84120b8d4'
  file: contracts/naffle/ethereum/L1NaffleBaseInternal.sol
  lines:
  - 173
  - 209
  has: address signer = ECDSA.recover(digest, _collectionWhitelistParams.signature);
  says: the collection signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: compare
  source: '0x280c79f6ab671886b04b5af2a9d888a84120b8d4'
  file: contracts/naffle/ethereum/L1NaffleBaseInternal.sol
  line: 206
  has: if (signer != _signatureSigner) {
  says: the recovered signer must equal the stored signatureSigner
  for:
  - what
  - evidence-1
  - justification
- id: create
  source: '0x280c79f6ab671886b04b5af2a9d888a84120b8d4'
  file: contracts/naffle/ethereum/L1NaffleBase.sol
  lines:
  - 16
  - 29
  has: function createNaffle(
  says: createNaffle is the external entry point that checks the signature
  for:
  - what
  - evidence-1
- id: pass-signer
  source: '0x280c79f6ab671886b04b5af2a9d888a84120b8d4'
  file: contracts/naffle/ethereum/L1NaffleBaseInternal.sol
  line: 60
  has: layout.signatureSigner,
  says: _createNaffle passes the stored signer to the signature check
  for:
  - what
  - evidence-1
- id: expiry
  source: '0x280c79f6ab671886b04b5af2a9d888a84120b8d4'
  file: contracts/naffle/ethereum/L1NaffleBaseInternal.sol
  lines:
  - 53
  - 55
  has: if (block.timestamp > _collectionWhitelistParams.expiresAt) {
  says: a collection signature must not be expired when it is used
  for:
  - notes
- id: setter
  source: '0x6570f559696b34fa03b6f0eaaa2bce8aa624c63c'
  file: contracts/naffle/ethereum/L1NaffleAdmin.sol
  line: 69
  has: function setSignatureSignerAddress(address _signatureSignerAddress) external onlyRole(_getAdminRole()) {
  says: the admin role replaces the signer on a direct call
  for:
  - action
  - evidence-2
  - justification
- id: set-admin
  source: '0x6570f559696b34fa03b6f0eaaa2bce8aa624c63c'
  file: contracts/naffle/ethereum/L1NaffleAdmin.sol
  line: 55
  has: function setAdmin(address _admin) external onlyOwner {
  says: the owner can grant the admin role to another address
  for:
  - action
  - notes
- id: diamond-constructor
  source: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  file: contracts/naffle/ethereum/L1NaffleDiamond.sol
  line: 31
  has: _setSignatureSignerAddress(msg.sender);
  says: the diamond constructor sets the signer to the deployer
  for:
  - notes
- id: real-naffle
  tx: '0x5ad13e4e1f671c4af679f51ff0415feb05ba4d0f849a4296c1bea3a7e7d2ffea'
  to: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  ok: true
  says: a creator made a naffle with such a signature
  for:
  - what
  - evidence-1
  - notes
- id: real-call
  call: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  data: '0xb1d28492000000000000000000000000a1d4657e0e6507d5a94d06da93e94dc7c8c44b5100000000000000000000000000000000000000000000000000000000000019e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000071afd498d00000000000000000000000000000000000000000000000000000000000065f3cf72000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca5af000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000065cef37b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041fd9d85cee67c269ef9b387342e0f57647e385848074a032f99e1a1a6ca7520932c78bd2fe612cff707ebcc509178536bc3d844a45ed7154981852d92e9cb1a9b1c00000000000000000000000000000000000000000000000000000000000000'
  at: 19238115
  from: '0xbcb3beb571af7d93b938d988e5feb9417b9d11e8'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000026d76000000000000000000000000000000000000000000000000000000000000'
  says: that call without its ETH gets past the signature and stops at the missing fee
  for:
  - what
  - evidence-1
  - notes
- id: changed-call
  call: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  data: '0xb1d28492000000000000000000000000a1d4657e0e6507d5a94d06da93e94dc7c8c44b5100000000000000000000000000000000000000000000000000000000000019e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000071afd498d00000000000000000000000000000000000000000000000000000000000065f3cf72000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca5af000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000065cef37b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041fd9d851ee67c269ef9b387342e0f57647e385848074a032f99e1a1a6ca7520932c78bd2fe612cff707ebcc509178536bc3d844a45ed7154981852d92e9cb1a9b1c00000000000000000000000000000000000000000000000000000000000000'
  at: 19238115
  from: '0xbcb3beb571af7d93b938d988e5feb9417b9d11e8'
  reverts_with: '0x8baa579f'
  says: with one digit of the signature changed it is refused (InvalidSignature)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cut-owner
  call: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x269dcf7ef91d7d30ae037f879b9314953bf03d7f'
  is: 0x
  says: the owner can change the diamond's code
  for:
  - upgradeable
  - notes
- id: cut-other
  call: '0x5d23dfe21d547cf30ef4da045003577bd1a74f59'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: '0x2f7a8ee1'
  says: nobody else can
  for:
  - upgradeable
  - notes
---

## What happens

Creating a naffle calls createNaffle with a collection whitelist signature; the recovered signer must equal the stored signatureSigner. A signer whose account has real code makes the recovery revert, so naffle creation for whitelisted collections stops until the admin sets another signer.

## Evidence

- A [real naffle](https://etherscan.io/tx/0x5ad13e4e1f671c4af679f51ff0415feb05ba4d0f849a4296c1bea3a7e7d2ffea) carried the signer's signature; with one digit of it changed the call is refused with InvalidSignature: [source](https://etherscan.io/address/0x280c79f6ab671886b04b5af2a9d888a84120b8d4#code).
- setSignatureSignerAddress (onlyRole DEFAULT_ADMIN_ROLE) replaces the signer; the owner holds the admin role: [source](https://etherscan.io/address/0x6570f559696b34fa03b6f0eaaa2bce8aa624c63c#code).
- At the block the signer and admin are 0x269dcf7e, the founders key NFT has 350 tokens and 22 naffles exist: [source](https://etherscan.io/address/0x280c79f6ab671886b04b5af2a9d888a84120b8d4#code).

## Reviewer notes

### Mechanism

The L1NaffleDiamond 0x5d23dfe2 uses the L1NaffleBase facet 0x280c79f6ab671886b04b5af2a9d888a84120b8d4 for createNaffle (selector 0xb1d28492) and the L1NaffleAdmin facet 0x6570f559696b34fa03b6f0eaaa2bce8aa624c63c for admin functions. createNaffle (L1NaffleBase.sol line 16) calls _createNaffle (L1NaffleBaseInternal.sol line 42), which checks that the collection signature is not expired (line 53) and calls _validateCollectionSignature (line 57) with layout.signatureSigner (line 60). _validateCollectionSignature (line 173) builds an EIP-712 digest over the collection whitelist typehash, the token address and expiresAt, recovers the signer with ECDSA.recover (line 204), and reverts InvalidSignature if signer != _signatureSigner (line 206). Under EIP-8151 ecrecover returns empty when the signer's account has code, so ECDSA.recover reverts and createNaffle fails for every creator. The creator must hold a founders key NFT (lines 66-70; foundersKeyAddress 0x02eab30603dad3e17d0bda0f14a683f51475cd99 has 350 tokens) and sends createNaffle; the signer is the stored key 0x269dcf7ef91d7d30ae037f879b9314953bf03d7f (same as the owner, EOA nonce 11). The admin role (DEFAULT_ADMIN_ROLE) is held by that same owner (hasRole true; role member count 1) and calls setSignatureSignerAddress (L1NaffleAdmin.sol line 69, onlyRole) on a direct call to replace the signer. The path is live: no pause, 22 naffles created, founders keys exist.

### Checks

- eth_getCode at block 26,660,000: diamond 10,033 bytes; L1NaffleBase facet 11,629 bytes (runtime hash 0x97670d0e1f9a74e8e9d706af62406654ede433d978bb4ad35f0c38f01e35b4bb, deployed once); L1NaffleAdmin facet 6,234 bytes (0xcc3cf193...).
- owner() = 0x269dcf7ef91d7d30ae037f879b9314953bf03d7f (no code, nonce 11); hasRole(0x00, owner) true; role 0 has one member.
- signatureSigner slot 0x470a3a09bc7c093da4939d34501d4f187895d1929b6aa0b7092dcd8f223c67c3 = 0x269dcf7e...; numberOfNaffles slot 0x...be = 22.
- getFoundersKeyAddress() 0x02eab30603dad3e17d0bda0f14a683f51475cd99 (name "Naffles Founders Keys", totalSupply 350).
- L1NaffleBaseInternal.sol lines 53-70, 173-209, L1NaffleBase.sol lines 16-29 and L1NaffleDiamond.sol line 31 from the verified Sourcify source of 0x280c79f6 and 0x5d23dfe2; L1NaffleAdmin.sol lines 55 and 69 from 0x6570f559.

### History

- 2026-12-23: filed from the census tail item fam-9c68ac881388; read L1NaffleBaseInternal.sol, L1NaffleAdmin.sol and the diamond state at block 26,660,000.
- 2026-12-23: #4819: confirmed by another agent; a real naffle run, upgradeable read. The admin replaces the signer by a direct call, so the amended EIP-8151 covers it.
