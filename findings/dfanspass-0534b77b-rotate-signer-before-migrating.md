---
id: dfanspass-0534b77b-rotate-signer-before-migrating
format: 2
title: Public mints stop if its only signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  name: DfansPass
  code: verified
  code_url: https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code
  proxy_of: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  copies: 11
  family: 6f0ad5c51a7d8470db715121a1df9672
  upgradeable: 'no'
  admin: '0x8aa8f881fcd634f58f194bccc4697801f9b5eb23'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner before the owner's account, the only signer, moves to real code.
evidence_level: source
checks:
- id: clone-code
  code: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  is: contract
  bytes: 45
  says: this address runs a 45-byte minimal proxy, not the pass code itself
  for:
  - notes
- id: clone-impl
  bytecode: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  has: 44ae27fbab10fe76ab0347be524feb522ad50f91
  says: the proxy's runtime code holds the DfansPass address it delegates to
  for:
  - notes
- id: mint-sig
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 140
  - 147
  has: if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers, signaturePayload(to, nonce, price,
    _collectionId, 1), sig, usedMessages );
  says: publicMint checks a voucher while the fixed price is 0
  for:
  - what
- id: mint-sig-random
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 198
  - 205
  has: if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers, signaturePayload(to, nonce, price,
    _collectionId, n), sig, usedMessages );
  says: publicRandomMint checks the same voucher
  for:
  - what
- id: voucher
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/utils/SignatureChecker.sol
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: a voucher counts only when ECDSA recovers a key in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-op
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the check uses the ecrecover opcode, with no fixed gas and no ERC-1271
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that returns no address makes the call revert
  for:
  - what
- id: no-1271
  selector: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: owner-added
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 276
  - 279
  has: signers.add(newOwner);
  says: every owner is added to the signer set
  for:
  - notes
- id: add-signer
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 283
  - 285
  has: function addSigner(address signer) external onlyOwner { signers.add(signer); }
  says: addSigner adds a key and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: owner()(address)
  is: '0x8aa8f881fcd634f58f194bccc4697801f9b5eb23'
  says: the owner that can add signers is 0x8aa8f881
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x8aa8f881fcd634f58f194bccc4697801f9b5eb23'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signers-len
  storage: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000f'
  is: 1
  says: the signer set holds one address
  for:
  - what
- id: signers-index
  storage: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  slot: '0xc77e9513e2c76b1d4ca49c7fca695d60a93c4384065d7ad2f8d74464c7881daf'
  is: 1
  says: the set's index maps the owner to position 1, so it is that one address
  for:
  - what
- id: fixed-price
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: fixedPrice()(uint256)
  is: 0
  says: the fixed price is 0, so the voucher is required
  for:
  - notes
- id: paused
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-3
- id: published
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: totalPublished()(uint256)
  is: 10
  says: ten passes are published
  for:
  - evidence-3
  - what
- id: mint-0
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '0'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 0 has not been minted
  for:
  - evidence-3
  - what
- id: mint-1
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 1 has not been minted
  for:
  - evidence-3
  - what
- id: mint-2
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '2'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 2 has not been minted
  for:
  - evidence-3
  - what
- id: mint-3
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '3'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 3 has not been minted
  for:
  - evidence-3
  - what
- id: mint-4
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '4'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 4 has not been minted
  for:
  - evidence-3
  - what
- id: mint-5
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '5'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 5 has not been minted
  for:
  - evidence-3
  - what
- id: mint-6
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '6'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 6 has not been minted
  for:
  - evidence-3
  - what
- id: mint-7
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '7'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 7 has not been minted
  for:
  - evidence-3
  - what
- id: mint-8
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '8'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 8 has not been minted
  for:
  - evidence-3
  - what
- id: mint-9
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: ownerOf(uint256)(address)
  args:
  - '9'
  reverts_with: 'ERC721: invalid token ID'
  says: pass 9 has not been minted
  for:
  - evidence-3
  - what
- id: voucher-required
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: publicMint(address,uint256,uint256,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '0'
  - x
  - '0xd609e6e7c720db71c044bdbd7d1ad85f37fa91dcc413518a22cfd01fc6a25814305fb603a83166612b88ca556a33e447e6bb851df962e7f2c59411f0e5e0b2d11b'
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  reverts_with: 'SignatureChecker: Invalid signature'
  says: a mint with a key outside the set reverts at the voucher check
  for:
  - notes
- id: voucher-mints
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: publicMint(address,uint256,uint256,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '0'
  - x
  - '0xd609e6e7c720db71c044bdbd7d1ad85f37fa91dcc413518a22cfd01fc6a25814305fb603a83166612b88ca556a33e447e6bb851df962e7f2c59411f0e5e0b2d11b'
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: 0x
  override:
    '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b':
      stateDiff:
        '0x2cd7ab622c5ae236a5cbd920ceb85aabba14b6137bb96f3c19ca57f14bd9408c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a test key in the set, its voucher mints pass 0
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
- id: safe-mint
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 100
  - 104
  has: function safeMint(address to, uint256 tokenId) public onlyOwner {
  says: the owner can mint without a voucher
  for:
  - notes
- id: safe-batch-mint
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 106
  - 115
  has: function safeBatchMint(address to, uint256[] calldata tokenIds) public onlyOwner {
  says: the owner can batch-mint without a voucher
  for:
  - notes
- id: set-fixed-price
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 267
  - 269
  has: function setFixedPrice(uint256 newPrice) external onlyOwner {
  says: the owner can set a fixed price that skips the voucher
  for:
  - notes
- id: safe-publish
  source: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  file: contracts/DfansPass.sol
  lines:
  - 248
  - 253
  has: function safePublish(uint256 quantity, uint256 price) public whenNotPaused onlyOwner {
  says: the owner can publish more passes while the contract is unpaused
  for:
  - notes
- id: impl-owner
  call: '0x44ae27fbab10fe76ab0347be524feb522ad50f91'
  fn: owner()(address)
  is: '0x2d6a93269be4e2b499630efa65044f0e751938dd'
  says: the implementation is a contract of its own with a different owner
  for:
  - notes
- id: dormant
  call: '0x0534b77b1de94dba1737ed6097e529ce9f44bb9b'
  fn: totalPublished()(uint256)
  is: 10
  at: 18000000
  says: ten passes were already published at block 18,000,000
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0534b77b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DfansPass is a 45-byte EIP-1167 clone of 0x44ae27fbab10fe76ab0347be524feb522ad50f91 at the block;
    its public mints take a voucher signed by the stored signer set, which holds one key, the owner''s own account
    0x8aa8f881... (an EOA, nonce 15). INFORMATIONAL, PQ-17: nothing fails unless that account takes real code, and
    the owner can add a signer first; an EIP-7702 delegation still recovers. The owner can still mint without a
    voucher (safeMint, safeBatchMint) and set a fixed price, so only the buyer-facing voucher sale stops. The refuter
    checked the array read that differs by block number and by block hash at this block, showed the set is append-only
    with length 1 and index 1, and concluded the zero element by number is a node artifact; the card rests on the
    length and index, which agree under both reads. No correction needed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source recovers each mint voucher with ECDSA and accepts only a key in the signer set, which holds one key, the owner's codeless account; addSigner is owner-only. Ten passes are published and none minted. PQ-17 and INFORMATIONAL fit: nothing breaks unless that account takes real code, and a signer can be added first."
  claims: "f4b17d87c25fe65e8f7ffc51a55943138d18995e65d420796a9a9cf608f469a6"
related: []
---

## What happens

Ten passes are published and none minted; the public mint takes a voucher signed by a key in the signer set, which holds one key, the owner's account. If that account takes real code, its vouchers are refused and public mints revert; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code) recovers each mint voucher with ECDSA and accepts it only from a key in the signer set.
- [addSigner](https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code) adds a key and only the owner can call it; the owner is 0x8aa8f881fcd634f58f194bccc4697801f9b5eb23, an account with no code.
- [The pass](https://etherscan.io/address/0x0534b77b1de94dba1737ed6097e529ce9f44bb9b) has published ten tokens and minted none, is not paused, and holds no ETH.

## Reviewer notes

### Mechanism

The clone at 0x0534b77b delegatecalls DfansPass at 0x44ae27fb; its 45-byte runtime code holds that address. initialize() (line 70) calls _transferOwnership(owner) (DfansPass.sol, lines 276-279), which adds the owner to the signers set (line 278; array at slot 15, index mapping at slot 16). publicMint (lines 120-160) and publicRandomMint (lines 162-225) call SignatureChecker.requireValidSignature(signers, payload, sig, usedMessages) while fixedPrice is 0 (lines 140-147, 198-205). The payload is the Ethereum-signed message of (to, nonce, price, collection id, count) (lines 290-300), and validSignature accepts it when signers.contains(ECDSA.recover(message, signature)) (SignatureChecker.sol, line 78). ECDSA.recover calls the ecrecover opcode (ECDSA.sol, line 152) and reverts when it returns the zero address (lines 153-154). Under EIP-8151 the opcode returns nothing for an account with real code, so such a signer's vouchers are refused; an EIP-7702 delegation still recovers. addSigner (lines 283-285, onlyOwner) adds a key; the owner is the set's only entry and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: An ERC-1271 or code-size branch for a signer with code: validSignature only recovers with ECDSA (SignatureChecker.sol, line 78), and the runtime code holds neither isValidSignature selector.
- Ruled out: A fixed gas amount that fails with nobody migrating: the library forwards all gas to the ecrecover opcode (ECDSA.sol, line 152), and the dossier lists no replay for this code.
- Ruled out: A closed path: not paused, fixedPrice 0, ten passes published and none minted; a mint with a key outside the set reverts at the voucher check, and one with a test key added by storage override mints pass 0.
- Ruled out: A signature another party already relied on and the contract checks later: the voucher is checked in the same call that mints, so a signer's migration voids nothing already acted on.
- Ruled out: A direct path for a buyer: both public mint functions check the voucher while fixedPrice is 0; safeMint, safeBatchMint and setFixedPrice are the owner's own ways round it.
- Ruled out: An address not in use: the clone is initialized (owner, name, ten published passes) and nothing is paused or renounced.
- Ruled out: Other copies: 11 addresses run this code; this card is this address's own state, and each copy is its own row.
- Ruled out: The implementation 0x44ae27fb is a contract of its own with owner 0x2d6a9326; this card reads the clone's state through the clone.
- Ruled out: The signer set's array element reads zero by block number at the pinned block and the owner by block hash; the length (1) and the owner's index (1) agree under both, so the owner is that one entry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
