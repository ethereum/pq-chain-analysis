---
id: afterpatmosclaimer-b0bf4982-signed-shortcut-lost
format: 2
title: AfterPatmosClaimer's signer loses signed claims if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed claims stop if the signer's account takes real code; the signer still makes the same claim
  by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  name: AfterPatmosClaimer
  code: verified
  code_url: https://etherscan.io/address/0xb0bf498288dff665e3129f63e1d010f9297205f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x764d2f2e65153a08c5509235334b08be2ae02915'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signer's account takes real code, relay claims with relayClaimNFT, or set another key with setSigner.
evidence_level: source
checks:
- id: recover
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  line: 105
  has: address recoveredSigner = ethSignedHash.recover(signature);
  says: claimNFT recovers the signer of the approval with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  line: 107
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: the recovered address must be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claim-transfer
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 109
  - 121
  has: nftContract.safeTransferFrom(address(this), msg.sender, tokenId);
  says: on a match the claim is recorded and the NFT goes to the caller
  for:
  - what
- id: relay
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 300
  - 312
  has: nftContract.safeTransferFrom(address(this), recipient, tokenId);
  says: relayClaimNFT records the same claim and sends the NFT to the recipient, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-gate
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  line: 285
  has: require(msg.sender == signer, "Only signer can relay");
  says: relayClaimNFT is open to the signer's own account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 223
  - 226
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-1
- id: deposit
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 232
  - 238
  has: function depositNFTs(uint256[] calldata tokenIds) external onlyOwner {
  says: the owner deposits NFTs and lists them for claiming
  for:
  - what
- id: held
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  line: 96
  has: if (tokenClaimed[tokenId] || nftContract.ownerOf(tokenId) != address(this)) {
  says: claimNFT requires the claimer to own the token
  for:
  - notes
- id: receive
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 364
  - 378
  has: if (!tokenClaimed[tokenId] && msg.sender == address(nftContract) && !isInArray[tokenId]) {
  says: onERC721Received lists unclaimed After Patmos NFTs that any holder sends by safe transfer
  for:
  - notes
- id: zero
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: OpenZeppelin's ECDSA treats a zero recovery as an invalid signature
  for:
  - justification
  - what
- id: zero-revert
  source: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: signer
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  fn: signer()(address)
  is: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  says: the stored signer is 0x764d...2915
  for:
  - evidence-2
- id: owner
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  fn: owner()(address)
  is: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  says: the owner is the same key, 0x764d...2915
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: signer-code
  code: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: delegation
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: signer-nonce
  nonce: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 1718
  says: the signer account has sent 1,718 transactions
  for:
  - notes
- id: nft
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  fn: nftContract()(address)
  is: '0x83e2654994264333e6fdfe2e43eb862866746041'
  says: the claimer hands out NFTs of 0x83e2...6041
  for:
  - what
- id: nft-name
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: name()(string)
  is: Ikonberg - After Patmos
  says: that NFT is After Patmos
  for:
  - notes
- id: nft-bal
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  is: 0
  says: the claimer holds no After Patmos NFTs
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  is: 0
  says: the claimer holds no ETH
  for:
  - notes
- id: avail
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  fn: availableCount()(uint256)
  is: 0
  says: no token is listed for claiming
  for:
  - what
- id: owner-nft
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: balanceOf(address)(uint256)
  args:
  - '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 2
  says: the owner holds two After Patmos NFTs
  for:
  - what
- id: claimed-2
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  fn: tokenClaimed(uint256)(bool)
  args:
  - '2'
  is: true
  says: token 2 is marked claimed
  for:
  - notes
- id: claimed-3
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  fn: tokenClaimed(uint256)(bool)
  args:
  - '3'
  is: true
  says: token 3 is marked claimed
  for:
  - notes
- id: sim-signed
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  data: '0xc845cb81000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000047365656e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041435335be1d1df03c5b55d5fed76292b36c5e6da8610ea691d7107861eda9339762a0474af8988a0244e5b4b04ed89a0acb7e04357ee3310cf97dd28df08ca9d01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x83e2654994264333e6fdfe2e43eb862866746041':
      code: '0x73b0bf498288dff665e3129f63e1d010f9297205f160005260206000f3'
    '0xb0bf498288dff665e3129f63e1d010f9297205f1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with a stub NFT and a planted signer key in slot 1, a claim signed by that key succeeds
  for:
  - what
- id: sim-zero
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  data: '0xc845cb81000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000047365656e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x83e2654994264333e6fdfe2e43eb862866746041':
      code: '0x73b0bf498288dff665e3129f63e1d010f9297205f160005260206000f3'
  reverts_with: '0xf645eedf'
  says: with a stub NFT, a signature that recovers zero reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: sim-direct
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  data: '0x71c06d110000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000047365656e00000000000000000000000000000000000000000000000000000000'
  from: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  override:
    '0x83e2654994264333e6fdfe2e43eb862866746041':
      code: '0x73b0bf498288dff665e3129f63e1d010f9297205f160005260206000f3'
  is: 0x
  says: with a stub NFT, relayClaimNFT from 0x764d...2915 succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sim-other
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  data: '0x71c06d110000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000047365656e00000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x83e2654994264333e6fdfe2e43eb862866746041':
      code: '0x73b0bf498288dff665e3129f63e1d010f9297205f160005260206000f3'
  reverts_with: Only signer can relay
  says: relayClaimNFT from another account reverts
  for:
  - evidence-2
- id: sim-rotate
  call: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  from: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 0x
  says: setSigner called by 0x764d...2915 succeeds at the block
  data: '0x6c19e7830000000000000000000000004444444444444444444444444444444444444444'
  for:
  - action
- id: no-1271
  bytecode: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the runtime code
  for:
  - what
- id: gas
  bytecode: '0xb0bf498288dff665e3129f63e1d010f9297205f1'
  has: 602081039080840390855afa
  says: the recovery's STATICCALL is given all remaining gas (GAS before STATICCALL)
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
- who: r-b0bf4982, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AfterPatmosClaimer 0xb0bf4982 (verified, not upgradeable). claimNFT and claimRandomNFT recover an
    EIP-191 approval with OZ ECDSA.recover and require the stored signer. A zero recovery reverts with ECDSAInvalidSignature().
    There is no ERC-1271 path. relayClaimNFT makes the same claim with no signature when the caller is the signer.
    setSigner (onlyOwner) replaces the key. At block 26438999 the owner and the signer are the same key, 0x764d...2915,
    which has an EIP-7702 delegation and nonce 1718. The contract is dormant: it holds 0 After Patmos NFTs and 0
    ETH, and availableCount is 0. The owner holds 2 NFTs and can restart it with depositNFTs. Tokens 2 and 3 are
    marked claimed. Rated INFORMATIONAL as PQ-19 signed-shortcut-lost, moved from the PQ-17 row, because the signer
    still has the direct relay path. Overridden-state simulations back the signed, zero, relay and rotate paths.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only claims, a surviving signer relay, and a dormant path replenishable with NFTs; no duplicate covers this issue."
  claims: "1519ebf204eac1b3ed3b2d5a0ea54c0cb304737a55737b0a5a0e6196243793c8"
related: []
---

## What happens

This claimer gives After Patmos NFTs to callers with the stored signer's ECDSA approval; it holds none now and its owner can deposit more. If the signer's account takes real code, signed claims revert; the signer still relays them directly, and an EIP-7702 delegation keeps signing.

## Evidence

- [claimNFT](https://etherscan.io/address/0xb0bf498288dff665e3129f63e1d010f9297205f1#code) recovers the approval with ECDSA and requires the stored signer, which the owner replaces with setSigner.
- [relayClaimNFT](https://etherscan.io/address/0xb0bf498288dff665e3129f63e1d010f9297205f1#code) lets the signer, 0x764d...2915, also the owner, make the same claim with no signature.

## Reviewer notes

### Mechanism

claimNFT (lines 82-124) and claimRandomNFT (lines 132-176) recover the signer of an EIP-191 hash with OpenZeppelin ECDSA.recover and require the stored signer (lines 107, 159), then mark the claim and transfer the NFT to the caller. relayClaimNFT (lines 279-315) does the same for any recipient with no signature when the caller is the signer (line 285). Under EIP-8151 a signer with real code recovers zero, and recover reverts with ECDSAInvalidSignature(), so signed claims stop while the signer's relay still works. setSigner (lines 223-226), onlyOwner, replaces the key. At the block 0x764d...2915 is owner and signer, holds an EIP-7702 delegation and has sent 1,718 transactions. The claimer holds no After Patmos NFTs and no ETH, and availableCount is 0. Every claim transfers the token out of the claimer (claimNFT checks ownership, line 96), so none succeeds until NFTs reach it: by the owner's depositNFTs (lines 232-245), or any holder's safe transfer, listed by onERC721Received (lines 364-378). The owner holds two. Tokens 2 and 3 are marked claimed. Simulated with a stub NFT: a claim signed by a planted signer key succeeds, a zero recovery reverts with ECDSAInvalidSignature(), relayClaimNFT succeeds from 0x764d...2915 and reverts from another account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a signature another party relies on later: the approval is checked in the same call that transfers the NFT.
- Ruled out: a break with nobody migrating: the recovery's call to the precompile forwards all remaining gas (GAS before STATICCALL), no fixed amount.
- Ruled out: a stored-key notice: the signer's own account makes the same claim by relayClaimNFT, simulated at the block.
- Ruled out: a path closed for good: the owner key is live and can deposit NFTs with depositNFTs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
