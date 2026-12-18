---
id: gifts-82a69fcf-rotate-signer-before-migrating
format: 2
title: NFT gift claims stop if the gift signer moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Claims stop once the signer's account takes real code; the owner can replace the signer by a call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82a69fcf960299dda3d6b1deb5d7ecd42b0782a0'
  name: Gifts
  code: verified
  code_url: https://etherscan.io/address/0x6d8afe31054b632b016fbc490d5d61a3bad594ad#code
  proxy_of: '0x6d8afe31054b632b016fbc490d5d61a3bad594ad'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc9d48171ba640b5db25d8ef03da9a9835be9aaeb'
value:
  usd: 397
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Call setGiftSigner with a new key before moving the gift signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6d8afe31054b632b016fbc490d5d61a3bad594ad'
  file: contracts/Gifts.sol
  line: 228
  has: address recovered_signer = ecrecover(hash, sigV, sigR, sigS);
  says: claimNFT recovers the claim signature with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x6d8afe31054b632b016fbc490d5d61a3bad594ad'
  file: contracts/Gifts.sol
  line: 230
  has: require(recovered_signer == giftSigner(), "Must be signed by GiftSigner");
  says: the recovered address must equal the stored gift signer, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6d8afe31054b632b016fbc490d5d61a3bad594ad'
  file: contracts/Gifts.sol
  lines:
  - 108
  - 110
  has: function setGiftSigner(address newSigner) onlyOwner external {
  says: the owner can replace the gift signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x82a69fcf960299dda3d6b1deb5d7ecd42b0782a0'
  fn: giftSigner()(address)
  is: '0xA4b610B3a273826C5F368a779744312b0C87014F'
  says: the stored gift signer at the block
  for:
  - what
- id: signer-code
  code: '0xa4b610b3a273826c5f368a779744312b0c87014f'
  is: empty
  says: the gift signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x82a69fcf960299dda3d6b1deb5d7ecd42b0782a0'
  fn: owner()(address)
  is: '0xcaeD90613cb3311E2753A56CB64141ca13c6939e'
  says: the owner who can call setGiftSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xcaed90613cb3311e2753a56cb64141ca13c6939e'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xcaed90613cb3311e2753a56cb64141ca13c6939e'
  min: 23
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0x82a69fcf960299dda3d6b1deb5d7ecd42b0782a0'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused at the block
  for:
  - notes
- id: withdraw
  source: '0x6d8afe31054b632b016fbc490d5d61a3bad594ad'
  file: contracts/Gifts.sol
  line: 265
  has: require(gifts[giftId].sender == msg.sender, "Caller must be original sender");
  says: a gift's sender takes back an unclaimed NFT by a direct call
  for:
  - whose
- id: relay
  source: '0x6d8afe31054b632b016fbc490d5d61a3bad594ad'
  file: contracts/Gifts.sol
  line: 314
  has: payable(signer).transfer(amountOfGasToSendToRelay);
  says: giftNFT pays the signer with a 2,300-gas transfer
  for:
  - notes
- id: fees
  source: '0x6d8afe31054b632b016fbc490d5d61a3bad594ad'
  file: contracts/Gifts.sol
  lines:
  - 189
  - 192
  has: function withdrawFees(address payable to) public payable onlyOwner {
  says: the ETH held is fees the owner withdraws
  for:
  - whose
- id: held-16
  call: '0x96869b396beb048b97a73544ca08b77640502b9e'
  fn: ownerOf(uint256)(address)
  args:
  - '2'
  is: '0x82A69fCF960299Dda3D6B1deB5D7ecd42b0782A0'
  says: the contract holds the NFT of unclaimed gift 16
  for:
  - whose
- id: held-30
  call: '0xd4307e0acd12cf46fd6cf93bc264f5d5d1598792'
  fn: ownerOf(uint256)(address)
  args:
  - '402189'
  is: '0x82A69fCF960299Dda3D6B1deB5D7ecd42b0782A0'
  says: the contract holds the NFT of unclaimed gift 30
  for:
  - whose
- id: claimed-16
  call: '0x82a69fcf960299dda3d6b1deb5d7ecd42b0782a0'
  fn: isGiftClaimed(uint256)(bool)
  args:
  - '16'
  is: 'false'
  says: gift 16 is not claimed
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82a69fcf960299dda3d6b1deb5d7ecd42b0782a0'
  is: '220000000000000000'
  says: the contract holds 0.22 ETH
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
- who: r-82a69fcf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gifts proxy (implementation 0x6d8afe31): claimNFT needs an ECDSA signature from the stored gift
    signer, replaceable by the live owner with setGiftSigner; not paused. PQ-17, INFORMATIONAL (re-rated from LOW);
    mixed funds (senders'' unclaimed NFTs, owner''s fees). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimNFT requires ecrecover == giftSigner (Gifts.sol:228-230), no ERC-1271 path; owner-only setGiftSigner (108-110); signer and owner codeless, not paused at block"
  claims: "fd2b9c85612b333d9a0e1c1c3f770836ac290fbc550152a907b21c0529329a19"
related: []
---

## What happens

This gift contract hands a held NFT to its recipient only when the stored gift signer signs the claim with ECDSA. If the signer's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claimNFT](https://etherscan.io/address/0x6d8afe31054b632b016fbc490d5d61a3bad594ad#code) recovers the claim signature with ecrecover and requires it to equal the stored gift signer.
- [setGiftSigner](https://etherscan.io/address/0x6d8afe31054b632b016fbc490d5d61a3bad594ad#code) lets the contract's owner, an account without code, replace the gift signer.

## Reviewer notes

### Mechanism

claimNFT (Gifts.sol, lines 195-258) rebuilds the EIP-712 GiftClaim hash, recovers the signer with the ecrecover builtin (line 228), which forwards all gas, and requires it to equal _giftSigner (line 230); it then sends the gift NFT to the named recipient. _giftSigner is set by setGiftSigner, onlyOwner (lines 108-110). At the block the signer is 0xa4b610b3a273826c5f368a779744312b0c87014f, an account without code, the owner 0xcaed90613cb3311e2753a56cb64141ca13c6939e, an account without code that has sent transactions, and the contract is not paused. giftNFT also pays the relay share to the signer with a 2,300-gas transfer (line 314), so new code at the signer that rejects such a transfer would also stop new gifts. A gift's sender can take back an unclaimed NFT with withdrawNFT, a direct call with no signature (line 265). The contract holds unclaimed gift NFTs (for example gifts 16 and 30) and 0.22 ETH of fees that only the owner withdraws (lines 189-192).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claimNFT has none (lines 195-258).
- Ruled out: a break with nobody migrating: the recovery uses the Solidity builtin, which forwards all gas, so the higher price alone breaks nothing.
- Ruled out: a closed path: paused() is false at the block and the owner is an account without code that can call setGiftSigner.
- Ruled out: a direct path for recipients: only the gift's sender can act without the signer (withdrawNFT, line 265); a recipient has no claim without the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
