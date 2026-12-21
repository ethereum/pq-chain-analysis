---
id: minterverify-8d0b0f8c-rotate-signer-before-migrating
format: 2
title: Signed NFT mints stop if the mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  name: MinterVerify
  code: verified
  code_url: https://etherscan.io/address/0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605#code
  copies: 3
  family: da299a4fb9468f939f36498c6bba455a
  upgradeable: 'no'
  admin: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before its account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: mintfn
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  line: 72
  has: function mint(uint _quantity, uint _nonce, bytes calldata _signature) public requiresSignature(_signature,
    _quantity, _nonce)
  says: mint runs only through the requiresSignature check
  for:
  - what
- id: ecdsa
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  line: 41
  has: address recoveredAddress = ECDSA.recover(digest, signature);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  line: 42
  has: require(signerAddress == recoveredAddress, "Invalid Signature");
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - action
  - what
- id: pay
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  lines:
  - 73
  - 74
  has: stableToken.safeTransferFrom(msg.sender, feeCollectorAddress, price * _quantity);
  says: a mint takes the price from the buyer and then calls the NFT's mint
  for:
  - what
- id: usdc
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  fn: stableToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the payment token this minter charges
  for:
  - what
- id: token
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the payment token's symbol is USDC
  for:
  - what
- id: setter
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  lines:
  - 62
  - 64
  has: function setSignerAddress(address _newSigner) public onlyOwner {
  says: setSignerAddress lets the owner store a new signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  fn: owner()(address)
  is: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  says: the owner of this minter at the block
  for:
  - evidence-1
  - what
- id: owner-live
  nonce: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: set-owner
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  data: '0x046dc166000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  is: 0x
  says: setSignerAddress called from the owner succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-other
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  data: '0x046dc166000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSignerAddress called from another account reverts
  for:
  - notes
- id: signer
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  fn: signerAddress()(address)
  is: '0xa3041d0c4c99349ae2f5f8c7b2bc4744966e69b5'
  says: the stored mint signer at the block
  for:
  - notes
- id: signer-code
  code: '0xa3041d0c4c99349ae2f5f8c7b2bc4744966e69b5'
  is: empty
  says: the stored signer has no code at the block
  for:
  - notes
- id: nft
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  fn: erc721()(address)
  is: '0xdb7422b18dc60f569d25bafafe6099072dbced98'
  says: the NFT contract this minter calls
  for:
  - evidence-2
  - what
- id: minter-mod
  source: '0xdb7422b18dc60f569d25bafafe6099072dbced98'
  file: contracts/ERC721Claimable.sol
  lines:
  - 26
  - 28
  has: require(hasRole(MINTER_ROLE, msg.sender), "Must have minter role.");
  says: the NFT's mint requires the caller to hold its minter role
  for:
  - evidence-2
  - what
- id: role
  call: '0xdb7422b18dc60f569d25bafafe6099072dbced98'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  is: false
  says: this minter does not hold the NFT's minter role at the block
  for:
  - evidence-2
  - what
- id: nft-refuses
  call: '0xdb7422b18dc60f569d25bafafe6099072dbced98'
  fn: mint(address,uint256)()
  args:
  - '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  - 1
  from: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  reverts_with: Must have minter role.
  says: the NFT's mint called from this minter reverts
  for:
  - evidence-2
  - what
- id: admin-role
  call: '0xdb7422b18dc60f569d25bafafe6099072dbced98'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  is: true
  says: the minter's owner address holds the NFT's admin role
  for:
  - what
- id: grant-ok
  call: '0xdb7422b18dc60f569d25bafafe6099072dbced98'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000008d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  from: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  is: 0x
  says: granting this minter the NFT's minter role succeeds from that admin
  for:
  - what
- id: setnft-ok
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  data: '0xf56e9c66000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  is: 0x
  says: setNFT called from the owner succeeds
  for:
  - what
- id: public-off
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  fn: publicMint()(bool)
  is: false
  says: the unsigned public mint is switched off at the block
  for:
  - notes
- id: public-ok
  call: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  data: '0x0e2d56cf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  is: 0x
  says: setPublicMint called from the owner succeeds
  for:
  - notes
- id: nodeadline
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  line: 33
  has: bytes32 structHash = keccak256(abi.encode(MINTER_TYPEHASH, msg.sender, quantity, nonce));
  says: the signed mint binds buyer, quantity and nonce, with no deadline
  for:
  - notes
- id: no1271
  selector: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: used
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  lines:
  - 35
  - 36
  has: require(!signatureUsed[digest], "signature used");
  says: a digest already used is refused, then marked used
  for:
  - notes
- id: public-path
  source: '0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605'
  file: contracts/MinterVerify.sol
  lines:
  - 66
  - 69
  has: require(publicMint, "Public mint is not active");
  says: mintPublic needs publicMint, takes the price and calls the same NFT mint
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
- who: r-8d0b0f8c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: it names only the NFT admin''s grant as a reopening route; it should also say the owner
    can point the minter at another NFT with setNFT, and that the NFT''s admin is the same key as this minter''s
    owner (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objection applied: both reopening routes named (the owner, who is also the NFT''s admin,
    can grant the minter role or point setNFT elsewhere). Dormant, ECDSA-only, owner can replace the signer; PQ-17
    INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs ECDSA to recover the stored signer (MinterVerify.sol:41-42), owner can replace it (set-owner call ok); dormant as stated: NFT minter role false, admin grant succeeds"
  claims: "05a46212887a4a6acd820d254b43ebe5e42164dc3f1fc4aa9bf7d1d8fde53a71"
related: []
---

## What happens

Buyers mint NFTs by paying USDC with a signature that ECDSA must recover to the stored signer. Dormant: the NFT has not given it the minter role. Its owner, also the NFT's admin, can grant it or repoint setNFT. A signer whose account takes real code stops counting; the owner can replace it.

## Evidence

- [mint](https://etherscan.io/address/0x8d0b0f8c1598e8a8cd4dc091b3d855fb90157605#code) needs ECDSA to recover the stored signerAddress, which the owner replaces with setSignerAddress.
- [The NFT](https://etherscan.io/address/0xdb7422b18dc60f569d25bafafe6099072dbced98#code) refuses mint to callers without its minter role, which this contract lacks at the block.

## Reviewer notes

### Mechanism

mint (lines 72-75) runs requiresSignature: it hashes Mint(msg.sender, quantity, nonce) as EIP-712, marks the digest used, recovers it with OpenZeppelin ECDSA.recover (a plain ecrecover) and requires the result to equal signerAddress (lines 33-42). It then takes price x quantity in USDC from the buyer to feeCollectorAddress and calls erc721.mint. The NFT's mint requires MINTER_ROLE, which this contract lacks at the block, so the call reverts. Reopening takes the NFT's admin granting that role (the owner address holds the admin role, and the grant succeeds from it), or the owner pointing setNFT at an NFT that lets it mint. The signed struct has no deadline (line 33), and only a digest already used is refused (lines 35-36). setSignerAddress (lines 62-64) is onlyOwner; the owner is an account with transactions at the block. The signer address has no code at the block. mintPublic is the unsigned path for the same act: it needs publicMint, false at the block and set by setPublicMint (owner), and it calls the same NFT mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the check is OpenZeppelin ECDSA.recover only, and the runtime code holds no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the ecrecover is plain Solidity (ECDSA line 169), which forwards the gas it has.
- Ruled out: a closed path: the owner can call setNFT and setPublicMint, and the NFT's admin can grant the minter role; each call succeeds from that address.
- Ruled out: a stranger replacing the signer: setSignerAddress from another account reverts with the Ownable message.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
