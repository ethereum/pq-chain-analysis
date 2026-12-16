---
id: animuseggclaim-94340765-rotate-signer-before-migrating
format: 2
title: Egg claims refuse the signer key once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  name: AnimusEggClaim
  code: verified
  code_url: https://etherscan.io/address/0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: claim
  source: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  file: AnimusEggClaim.sol
  lines:
  - 45
  - 54
  has: eggs.safeTransferFrom(address(this), msg.sender, nextTokenId);
  says: claim checks the signature and then sends the next Egg to the caller
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  file: AnimusEggClaim.sol
  line: 83
  has: return digest.toEthSignedMessageHash().recover(signature) == signer;
  says: the signature counts only when ECDSA recovers it to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: nodeadline
  source: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  file: AnimusEggClaim.sol
  lines:
  - 86
  - 91
  has: nonces[msg.sender]
  says: the signed hash covers only the caller and its nonce, with no deadline
  for:
  - notes
- id: setter
  source: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  file: AnimusEggClaim.sol
  lines:
  - 41
  - 43
  has: function setSigner(address _signer) public onlyOwner {
  says: setSigner replaces the stored signer and is owner-only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  fn: signer()(address)
  is: '0x361e04c20185747138d78e12a8cd4ca8a6562127'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x361e04c20185747138d78e12a8cd4ca8a6562127'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x361e04c20185747138d78e12a8cd4ca8a6562127'
  is: 0
  says: the signer account has sent no transaction by the block
  for:
  - notes
- id: owner
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  fn: owner()(address)
  is: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-sets
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000c1a17'
  is: 0x
  says: the owner's setSigner call succeeds at the block
  for:
  - action
  - justification
  - what
- id: not-owner
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  from: '0x361e04c20185747138d78e12a8cd4ca8a6562127'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000c1a17'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'setSigner from the signer account reverts: it is not the owner'
  for:
  - evidence-1
- id: held
  call: '0x6c410cf0b8c113dc6a7641b431390b11d5515082'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  is: 0
  says: the contract holds no Eggs at the block
  for:
  - what
- id: eggs
  storage: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  slot: 5
  is: '0x6c410cf0b8c113dc6a7641b431390b11d5515082'
  says: the Egg contract claims send from
  for:
  - notes
- id: next
  storage: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  slot: 6
  is: 19908
  says: nextTokenId, the Egg the next claim sends, is 19,908
  for:
  - what
- id: alloc
  storage: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  slot: 7
  is: 2
  says: 'allowedAllocation: each account can claim twice'
  for:
  - notes
- id: no-egg
  call: '0x6c410cf0b8c113dc6a7641b431390b11d5515082'
  fn: ownerOf(uint256)(address)
  args:
  - 19908
  reverts_with: '0xdf2d9b42'
  says: Egg 19,908 does not exist at the block (OwnerQueryForNonexistentToken)
  for:
  - what
- id: dormant
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  from: '0x00000000000000000000000000000000000c1a17'
  data: '0xc63ff8dd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041d9433d15c9876c371411a1e9cdec10630569dc6123d32070395fb35bb13838357b2a2cd0dc26d114102777ce8ad5681352e2af636a54ac1259f7fecb53dad2411c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xdf2d9b42'
  says: 'a claim with a valid test signature reverts at the transfer: Egg 19,908 does not exist'
  for:
  - what
- id: badsig
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  from: '0x00000000000000000000000000000000000c1a17'
  data: '0xc63ff8dd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041d9433d15c9876c371411a1e9cdec10630569dc6123d32070395fb35bb13838357b2a2cd0dc26d114102777ce8ad5681352e2af636a54ac1259f7fecb53dad2411c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same claim against the real signer reverts with InvalidSignature
  for:
  - notes
- id: reopen
  source: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  file: AnimusEggClaim.sol
  lines:
  - 66
  - 76
  has: function resetNextTokenId(uint256 tokenId) public onlyOwner {
  says: the owner can change the Egg contract, the next token id and the allocation
  for:
  - evidence-2
  - what
- id: owner-reset
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  data: '0x59d871830000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner's resetNextTokenId call succeeds at the block
  for:
  - evidence-2
  - what
- id: airdrop
  source: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  file: AnimusEggClaim.sol
  lines:
  - 56
  - 64
  has: function airdrop(address[] calldata recipients, uint256[] calldata tokenIds) public isAuthorizedMinter {
  says: authorized minters send the contract's Eggs with no signature; the owner names them
  for:
  - what
- id: owner-minter
  call: '0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  data: '0xed58bad8000000000000000000000000623fc4f577926c0aadaef11a243754c546c1f98c0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner's setAuthorizedMinter call succeeds at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-94340765, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: dormant (holds no Eggs, the next id is burned); anyone can send Eggs back but claims
    also need the owner''s resetNextTokenId or setEggContract; ECDSA-only, the owner can replace the signer. PQ-17
    INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs ECDSA recover == stored signer (AnimusEggClaim.sol:83), owner setSigner succeeds; dormant state read: 0 Eggs held, Egg 19,908 absent, test claim reverts"
  claims: "4e85da7a901cb8f2c1bca0857b5f796529c989af90886721fc636275fe995d22"
related: []
---

## What happens

It sends an Egg NFT to callers with an ECDSA signature from its stored signer; if that account takes real code, claims fail until the owner sets a new one. Dormant: it holds no Eggs and its next Egg id does not exist. The owner can repoint it; minters the owner names can airdrop without a signature.

## Evidence

- [claim](https://etherscan.io/address/0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8#code) accepts a signature only when ECDSA recovers it to the stored signer; setSigner is owner-only.
- [resetNextTokenId and setEggContract](https://etherscan.io/address/0x9434076565e0e7cf0259ff2acbbb2d0e0ac96bf8#code) let the owner point claims at Eggs the contract holds again.

## Reviewer notes

### Mechanism

claim (lines 45-54) checks claims[msg.sender] against allowedAllocation (2 at the block, slot 7, owner setter setAllowedAllocation), then requires ECDSA.recover of the eth-signed hash of (msg.sender, nonce) to equal signer (line 83), then transfers Egg nextTokenId from the contract. The hash has no deadline (lines 86-91), so an unused signature for an account's current nonce stays valid. signer is 0x361e04c2...2127, an account with no code and nonce 0; setSigner (lines 41-43) is onlyOwner, and the owner 0x623fc4f5...f98c has no code. At the block the contract holds 0 Eggs and nextTokenId is 19,908, which Egg's ownerOf rejects; a claim simulated with the signer slot replaced by a test key passes the signature check and reverts at the transfer. The owner can call resetNextTokenId, setEggContract and setAuthorizedMinter; airdrop (lines 56-60) lets authorized minters send the contract's Eggs with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _isValidSignature only compares ECDSA.recover with signer (line 83).
- Ruled out: PQ-19: the signer is not the owner (slot 4 against owner()), and the signer has no direct call for the same act.
- Ruled out: a claim today with a wrong signature: it reverts with InvalidSignature, so the stored signer is the one checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
