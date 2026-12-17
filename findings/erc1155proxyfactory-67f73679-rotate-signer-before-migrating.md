---
id: erc1155proxyfactory-67f73679-rotate-signer-before-migrating
format: 2
title: Rotate the factory's signer before that signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the key with setSignerAddress
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  name: ERC1155ProxyFactory
  project: nft-studios
  code: verified
  code_url: https://etherscan.io/address/0x67f736793b5c39a1146e417f8a06b9e3e27f44d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d9cbf5f3cbe8dee8a3c257537d248014d2806e9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer with setSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: create-sig
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: contracts/factories/ERC1155ProxyFactory.sol
  lines:
  - 100
  - 110
  has: validateSignature(
  says: create checks the caller's signature before it clones the token and minter
  for:
  - evidence-1
  - what
- id: clones
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: contracts/factories/ERC1155ProxyFactory.sol
  lines:
  - 114
  - 126
  has: Clones.clone(erc1155Address)
  says: create clones the ERC-1155 token contract and its minter
  for:
  - evidence-1
  - what
- id: validate
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 23
  - 32
  has: ECDSA.recover(generateHash(packedParams), signature) == signerAddress
  says: validateSignature requires the recovered address to equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: contracts/libraries/SignatureProtected.sol
  line: 11
  has: address public signerAddress;
  says: the trusted signer is kept in the contract's storage
  for:
  - evidence-1
  - what
- id: setter
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 19
  - 21
  has: function setSignerAddress(address _signerAddress) external onlyOwner {
  says: the owner can replace the stored signer with setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrec
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 145
  has: if (signer == address(0)) {
  says: an empty recovery is returned as the InvalidSignature error
  for:
  - what
- id: zerorev
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on that error
  for:
  - what
- id: owner
  call: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  fn: owner()(address)
  is: '0x6d9cbf5f3cbe8dee8a3c257537d248014d2806e9'
  says: the owner at the block is 0x6d9c...06e9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x6d9cbf5f3cbe8dee8a3c257537d248014d2806e9'
  is: empty
  says: the owner account holds no code
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x6d9cbf5f3cbe8dee8a3c257537d248014d2806e9'
  is: 86
  says: the owner account has sent 86 transactions and is live
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  fn: signerAddress()(address)
  is: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  says: the stored signer at the block is 0xe16c...e2a2
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  bytes: 23
  says: the signer account holds an EIP-7702 delegation to 0x8a67...408a
  for:
  - evidence-2
  - what
- id: gas
  bytecode: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  has: 90855afa
  says: the precompile staticcall is preceded by GAS, forwarding all remaining gas
  for:
  - notes
- id: factory-nonce
  nonce: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  is: 7
  says: the factory has created six clones through create
  for:
  - notes
- id: team
  source: '0x67f736793b5c39a1146e417f8a06b9e3e27f44d6'
  file: contracts/factories/ERC1155ProxyFactory.sol
  line: 2
  has: '// @author: NFT Studios'
  says: the verified source names NFT Studios as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-67f73679, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC1155ProxyFactory 0x67f73679 (project nft-studios): create checks the caller''s ECDSA signature
    against stored signer 0xe16C1623c1AA7D919cd2241d8b36d9E79C1Be2A2 (holds an EIP-7702 delegation at the block),
    replaceable by setSignerAddress (onlyOwner; owner 0x6d9cbf5f3cbe8dee8a3c257537d248014d2806e9 is a live EOA,
    nonce 86). INFORMATIONAL PQ-17 migration notice. Refuter agreed; no corrections.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create validates the stored signer's ECDSA signature (SignatureProtected.sol:23-32) before cloning; setSignerAddress is onlyOwner, owner is a live EOA, signer holds a 7702 delegation."
  claims: "e895840290bfd00d100b942bbb711b1ea887ff4586fb70102bca56754308f102"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create validates the stored signer's ECDSA signature (SignatureProtected.sol:23-32) before cloning; setSignerAddress is onlyOwner, owner is a live EOA, signer holds a 7702 delegation."
  claims: "e895840290bfd00d100b942bbb711b1ea887ff4586fb70102bca56754308f102"
related: []
---

## What happens

The factory creates ERC-1155 tokens and minters when a stored signer signs the request with ECDSA. If the signer's account takes real code, its signatures stop recovering and creation fails until the owner sets a new signer. The signer holds an EIP-7702 delegation at the block and still recovers.

## Evidence

- The [verified source](https://etherscan.io/address/0x67f736793b5c39a1146e417f8a06b9e3e27f44d6#code) checks the caller's ECDSA signature against the stored signer before it clones the token and minter.
- The [owner](https://etherscan.io/address/0x6d9cbf5f3cbe8dee8a3c257537d248014d2806e9) can replace the signer with setSignerAddress; the [signer](https://etherscan.io/address/0xe16C1623c1AA7D919cd2241d8b36d9E79C1Be2A2) holds an EIP-7702 delegation at the block.

## Reviewer notes

### Mechanism

ERC1155ProxyFactory.create (contracts/factories/ERC1155ProxyFactory.sol, lines 100-110) calls validateSignature over the uuid, paymentAmount and extras before it clones the ERC-1155 token and the minter (lines 114-126). SignatureProtected.validateSignature (contracts/libraries/SignatureProtected.sol, lines 23-32) requires ECDSA.recover(generateHash(packedParams), signature) == signerAddress, a public storage variable (line 11) set in the constructor (ERC1155ProxyFactory.sol line 71) and written by setSignerAddress, which is onlyOwner (SignatureProtected.sol lines 19-21). OpenZeppelin ECDSA.tryRecover calls ecrecover (ECDSA.sol line 142), returns InvalidSignature when it gives address(0) (lines 143-145) and recover reverts with ECDSAInvalidSignature (line 167). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so once the signer's account takes real code create reverts; an EIP-7702 delegation still recovers. The owner at the block is 0x6d9cbf5f3cbe8dee8a3c257537d248014d2806e9, an EOA with nonce 86; the stored signer is 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2, which holds a 7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas on the recovery: the runtime code has one STATICCALL, preceded by GAS (bytecode 90855afa), so it forwards all remaining gas; nothing fails on activation day (not a gas finding).
- Ruled out: The signature is checked in the same call that uses it, not after another party relied on it, so this is a migration notice, not a later re-check.
- Ruled out: No ERC-1271 path: validateSignature calls ECDSA.recover only, so a signer with real code cannot authorise creation by another scheme.
- Ruled out: No direct unsigned path: create always calls validateSignature, and the other external functions are owner-only setters that only change addresses.
- Ruled out: The signer is set and is a 7702 delegation, not real code, so the path works today; the owner is an EOA with nonce 86, so the owner-only setter is live.
- Ruled out: This address is not a proxy or an unused implementation: it holds its own owner and signer state, and its nonce is 7, so it has created six clones (three create calls, each cloning the token and minter).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
