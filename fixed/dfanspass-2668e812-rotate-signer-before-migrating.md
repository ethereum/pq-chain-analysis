---
id: dfanspass-2668e812-rotate-signer-before-migrating
format: 2
title: DfansPass mint signatures stop if a signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; the owner can add a new signer with addSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  name: DfansPass
  project: dfans
  code: verified
  code_url: https://etherscan.io/address/0xf3833f8e7c7727ab1f5bf346669503c87bc3aace#code
  proxy_of: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  copies: 11
  family: eb06b97bf874b1a82fef3871e9e08b53
  upgradeable: 'no'
  admin: '0xdd757413ea20fce7b11348b2ad262f0248e6abd5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner before moving a signer's account to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  has: '0x363d3d373d3d3d363d73f3833f8e7c7727ab1f5bf346669503c87bc3aace5af43d82803e903d91602b57fd5bf3'
  says: this address is a 45-byte EIP-1167 clone delegating to 0xf3833f8e7c7727ab1f5bf346669503c87bc3aace
  for:
  - what
- id: contract-kind
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  line: 16
  has: contract DfansPass is ERC721
  says: the code is an ERC-721 pass collection
  for:
  - what
- id: mint
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  lines:
  - 131
  - 136
  has: SignatureChecker.requireValidSignature(
  says: publicMint checks the mint signature against the stored signer set
  for:
  - evidence-1
  - what
- id: mint2
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  lines:
  - 182
  - 187
  has: SignatureChecker.requireValidSignature(
  says: publicRandomMint checks the mint signature against the stored signer set
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered through the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/utils/SignatureChecker.sol
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the recovered address must be in the stored signer set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: revert
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when recovery returns no address
  for:
  - what
- id: signers
  storage: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  slot: '0xf'
  is: 3
  says: the clone's signer set holds three addresses
  for:
  - evidence-2
  - justification
  - what
- id: signer0
  storage: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac802'
  is: '0x906c4469a14dba18bf7457d84f74e8729438d1fb'
  says: the first stored signer is 0x906c4469a14dba18bf7457d84f74e8729438d1fb
  for:
  - evidence-3
- id: signer1
  storage: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac803'
  is: '0x2d6a93269be4e2b499630efa65044f0e751938dd'
  says: the second stored signer is 0x2d6a93269be4e2b499630efa65044f0e751938dd
  for:
  - evidence-3
- id: signer2
  storage: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac804'
  is: '0xdd757413ea20fce7b11348b2ad262f0248e6abd5'
  says: the third stored signer is the clone's owner 0xdd757413ea20fce7b11348b2ad262f0248e6abd5
  for:
  - evidence-3
- id: owner
  call: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  fn: owner()(address)
  is: '0xdd757413ea20fce7b11348b2ad262f0248e6abd5'
  says: the owner at the block, the only account that can call addSigner
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0xdd757413ea20fce7b11348b2ad262f0248e6abd5'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0xdd757413ea20fce7b11348b2ad262f0248e6abd5'
  is: 1
  says: the owner account has sent a transaction
  for:
  - notes
- id: signer1-eoa
  code: '0x2d6a93269be4e2b499630efa65044f0e751938dd'
  is: empty
  says: the second signer account has no code at the block
  for:
  - evidence-3
- id: signer1-nonce
  nonce: '0x2d6a93269be4e2b499630efa65044f0e751938dd'
  is: 111
  says: the second signer account has sent many transactions
  for:
  - notes
- id: signer0-code
  code: '0x906c4469a14dba18bf7457d84f74e8729438d1fb'
  is: contract
  bytes: 1810
  says: the first signer is a contract with code at the block
  for:
  - evidence-3
- id: rotate
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  lines:
  - 255
  - 257
  has: function addSigner(address signer) external onlyOwner
  says: only the owner can add a signer to the stored set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-added
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  lines:
  - 248
  - 251
  has: signers.add(newOwner);
  says: every new owner is also added to the signer set
  for:
  - notes
- id: no1271
  selector: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation bytecode holds no ERC-1271 selector
  for:
  - notes
- id: paused
  call: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  fn: paused()(bool)
  is: false
  says: the collection is not paused at the block
  for:
  - evidence-2
- id: published
  call: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  fn: totalPublished()(uint256)
  is: 20
  says: 20 passes are published at the block
  for:
  - evidence-2
- id: minted0
  call: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xbb31bfee8815da9e25172382b7cff8583412c5c6'
  says: token 0 is minted at the block
  for:
  - evidence-2
- id: minted1
  call: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x4a451e82704e015fa93b4403c0e4ace4ecc04f2c'
  says: token 1 is minted at the block
  for:
  - evidence-2
- id: minted2
  call: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x9b3ad4d8a92cb0451220542ea5fffd88e02ae4d4'
  says: token 2 is minted at the block
  for:
  - evidence-2
- id: unminted
  call: '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  fn: ownerOf(uint256)(address)
  args:
  - 3
  reverts_with: 'ERC721: invalid token ID'
  says: token 3 is not minted at the block
  for:
  - evidence-2
- id: pay
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  lines:
  - 146
  - 148
  has: _transfer(beneficiary, msg.value);
  says: a mint forwards the payment to the beneficiary
  for:
  - notes
- id: safe-mint
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  lines:
  - 94
  - 98
  has: function safeMint(address to, uint256 tokenId) public onlyOwner
  says: the owner can mint without a signature
  for:
  - notes
- id: project
  source: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  file: contracts/DfansPass.sol
  lines:
  - 67
  - 69
  has: https://dfans.xyz/api/nft/commodity/v1/query/
  says: the contract's own metadata points at the dfans.xyz API
  for:
  - project
- id: impl-owner
  call: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  fn: owner()(address)
  is: '0x906c4469a14dba18bf7457d84f74e8729438d1fb'
  says: the implementation has its own owner, not the clone's
  for:
  - notes
- id: impl-published
  call: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  fn: totalPublished()(uint256)
  is: 0
  says: the implementation has no published passes of its own
  for:
  - notes
- id: factory-impl
  call: '0x906c4469a14dba18bf7457d84f74e8729438d1fb'
  fn: implementation()(address)
  is: '0xf3833f8e7c7727ab1f5bf346669503c87bc3aace'
  says: the factory contract holds the DfansPass implementation
  for:
  - notes
- id: factory-owner
  call: '0x906c4469a14dba18bf7457d84f74e8729438d1fb'
  fn: owner()(address)
  is: '0x2d6a93269be4e2b499630efa65044f0e751938dd'
  says: the factory's owner is the second stored signer
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab'
  is: 0
  says: the clone's ETH balance at the block is 0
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
- who: r-2668e812, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This initialized EIP-1167 clone of DfansPass accepts public mints signed by a key in its stored
    signer set, and its owner can add a signer before a signer moves its account to real code. The study filed the
    row LOW; a notice is INFORMATIONAL under PQ-17, and the refuter agreed on every part, including that one of
    the three stored signers is a contract that cannot sign with ECDSA and that the implementation is a separate
    address. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the clone accepts mint signatures from a stored signer set recovered with ECDSA, and the owner can add a signer with addSigner."
  claims: "51a27452e5af64b7e74a9337e54dfd683060637273e05218b20cb8307ca656bd"
related: []
---

## What happens

This pass collection accepts public mints with an ECDSA signature from any address in a stored signer set. Its owner can add a signer with addSigner. If a signer's account takes real code, its mint signatures stop working; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xf3833f8e7c7727ab1f5bf346669503c87bc3aace#code) recovers each mint signature with ECDSA and accepts it only from the stored signer set; the [owner](https://etherscan.io/address/0xdd757413ea20fce7b11348b2ad262f0248e6abd5) can add a signer with addSigner.
- At block 26,438,999 [this clone](https://etherscan.io/address/0x2668e812b4c5291cf9b87d1001e0ce41b4a7e5ab) is unpaused with 20 passes published, tokens 0-2 minted and token 3 unminted; its signer set holds 3 addresses.
- The stored signers are two accounts without code, the owner 0xdd757413ea20fce7b11348b2ad262f0248e6abd5 and 0x2d6a93269be4e2b499630efa65044f0e751938dd, and a [contract](https://etherscan.io/address/0x906c4469a14dba18bf7457d84f74e8729438d1fb).

## Reviewer notes

### Mechanism

EIP-1167 clone: the 45-byte runtime code holds 0xf3833f8e7c7727ab1f5bf346669503c87bc3aace and delegatecalls it; the code is DfansPass.sol and the state is the clone's own. publicMint (DfansPass.sol) and publicRandomMint call SignatureChecker.requireValidSignature(signers, payload, sig, usedMessages) (lines 131-136, 182-187). validSignature (SignatureChecker.sol line 78) returns signers.contains(ECDSA.recover(...)); ECDSA.tryRecover (ECDSA.sol line 152) calls ecrecover and a zero result reverts (line 27). The signer set is at slot 15; addSigner (lines 255-257, onlyOwner) adds a signer, _transferOwnership (lines 248-251) adds each new owner. At block 26,438,999 the clone is initialized (owner 0xdd757413ea20fce7b11348b2ad262f0248e6abd5, EOA, nonce 1), unpaused, totalPublished 20, tokens 0-2 minted, 3-19 unminted; signers are the factory contract 0x906c4469a14dba18bf7457d84f74e8729438d1fb, 0x2d6a93269be4e2b499630efa65044f0e751938dd (EOA, nonce 111) and the owner (EOA). Under EIP-8151 ecrecover returns nothing for an account with real code, so such a signer reverts; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: An ERC-1271 path: validSignature only calls ECDSA.recover and signers.contains (SignatureChecker.sol line 78); the bytecode has no isValidSignature selector.
- Ruled out: A fixed gas amount or sender gas limit: ecrecover builtin with no gas constant (ECDSA.sol line 152); no replay or recovery trace in the dossier.
- Ruled out: A signature checked later after another party relied on it: checked in the same call that mints (lines 131-136, 182-187).
- Ruled out: A signed shortcut or own-signature exit: the recovered address is compared with the stored signer set, not the caller or a named user.
- Ruled out: An unused implementation: the initialized clone users call (own owner, name, 20 published passes, tokens 0-2 minted); implementation 0xf3833f8e7c7727ab1f5bf346669503c87bc3aace has owner 0x906c4469a14dba18bf7457d84f74e8729438d1fb and totalPublished 0.
- Ruled out: The key unset or a contract: set length 3: owner 0xdd757413ea20fce7b11348b2ad262f0248e6abd5 (no code, nonce 1), 0x2d6a93269be4e2b499630efa65044f0e751938dd (no code, nonce 111), factory contract 0x906c4469a14dba18bf7457d84f74e8729438d1fb (code, 1,810 bytes).
- Ruled out: The setter not working: addSigner is onlyOwner (lines 255-257); the owner is a live EOA with no code.
- Ruled out: A closed path: not paused, 20 passes published, token 3 unminted; safeMint lets only the owner mint without a signature.
- Ruled out: Nothing is locked: a mint forwards payment to the beneficiary (lines 146-148); the clone's ETH balance is 0.
- Ruled out: Other copies: 11 addresses run this code; this card reads only this address's state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
