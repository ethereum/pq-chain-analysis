---
id: tccbuyer3-e3d6e749-rotate-signer-before-migrating
format: 2
title: NFT airdrop claims stop if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the owner's account takes real code; the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  name: TccBuyer3
  code: verified
  code_url: https://etherscan.io/address/0xe3d6e749ec3504c478080d2878452fae06b77dc0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f83eb96b5e7195a44f208ce804624c9ab675ebc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that signs airdrop claims, or close the airdrop, before moving the owner account
  to real code.
evidence_level: source
checks:
- id: claim
  source: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  file: TccBuyer3.sol
  line: 801
  has: require(verifySignature(quantity, signature) == owner(), "caller not authorized to get airdrop");
  says: claimAirdrop's modifier requires the recovered signer to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  file: TccBuyer3.sol
  lines:
  - 894
  - 897
  has: .recover(signature);
  says: the claim signature over this address, the caller and the quantity is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  file: TccBuyer3.sol
  lines:
  - 90
  - 92
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the claim signer role, to a new key
  for:
  - action
  - evidence-2
  - justification
- id: close
  source: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  file: TccBuyer3.sol
  line: 820
  has: function deactivateSale() public onlyOwner {
  says: the owner can switch the sale, and with it claimAirdrop, off
  for:
  - action
- id: direct
  source: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  file: TccBuyer3.sol
  line: 860
  has: function mintByOwner(uint256 quantity, address recipient) external onlyOwner {
  says: the owner can mint to any recipient by a direct call
  for:
  - what
- id: saleon
  call: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  fn: saleOn()(bool)
  is: 'true'
  says: the sale, which gates claimAirdrop, is on at the block
  for:
  - what
- id: count
  call: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  fn: airdropCount()(uint256)
  is: '6'
  says: 6 airdropped NFTs have been claimed
  for:
  - what
- id: max
  call: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  fn: maxAirdrop()(uint256)
  is: '60'
  says: the airdrop cap is 60
  for:
  - what
- id: owner
  call: '0xe3d6e749ec3504c478080d2878452fae06b77dc0'
  fn: owner()(address)
  is: '0x7f83eb96b5e7195a44f208ce804624c9ab675ebc'
  says: the owner, who signs claims, at the block
  for:
  - evidence-2
- id: ownercode
  code: '0x7f83eb96b5e7195a44f208ce804624c9ab675ebc'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x7f83eb96b5e7195a44f208ce804624c9ab675ebc'
  is: 106
  says: the owner has sent 106 transactions, so the key is live
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e3d6e749, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TCCBuyer3: claimAirdrop pays only on an ECDSA signature recovered to owner(), no ERC-1271 path.
    PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the owner''s account takes real code,
    and the owner (live, no code) can hand the role over with transferOwnership first. Live at the block: sale on,
    6 of 60 airdrops claimed. The owner can also mint directly with mintByOwner, which the card says. The refuter
    agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAirdrop requires the ECDSA-recovered signer to equal owner() (TccBuyer3.sol:801, 894-897); saleOn true, 6 of 60 claimed, owner a live EOA that can transferOwnership (line 90)"
  claims: "eca3718c8cdb8791bfc63a99e15b7441cf778bc132eae8f99a87bf753f1f75c6"
related: []
---

## What happens

This NFT sale lets a wallet claim an airdrop with a message signed by the contract's owner. If the owner's account takes real code, every claim is refused; an EIP-7702 delegation keeps working. The sale is on, 6 of 60 airdrops are claimed, and the owner can still mint to a wallet directly.

## Evidence

- [claimAirdrop](https://etherscan.io/address/0xe3d6e749ec3504c478080d2878452fae06b77dc0#code) requires that the recovered signer equals owner().
- The [owner](https://etherscan.io/address/0x7f83eb96b5e7195a44f208ce804624c9ab675ebc) is a plain account with 106 transactions sent and can transfer ownership.

## Reviewer notes

### Mechanism

claimAirdrop (line 866) runs only while saleOn is true and under the isClaimedAuthorized modifier (lines 800-801), which hashes this address, msg.sender and the quantity (lines 894-897), recovers the signer with OpenZeppelin ECDSA (ecrecover at line 579) and requires it to equal owner(). There is no ERC-1271 path. The owner is an Ownable key replaced by transferOwnership (line 90), an onlyOwner call that checks msg.sender, so the owner can rotate even after its account takes real code. mintByOwner (line 860) lets the owner mint to any recipient without a signature, though it does not record the airdrop. deactivateSale (line 820) and setAirdropSupply close the airdrop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: verifySignature (lines 894-897) only recovers with ECDSA and the modifier compares with owner().
- Ruled out: a closed path: saleOn() is true, airdropCount() is 6 of maxAirdrop() 60 at the block, and an eth_call of buyToken(1) with 0.05 ETH from 0x...dEaD succeeds at the block, so minting into the NFT contracts still works.
- Ruled out: a voucher another party relies on (signature-rechecked): a claimer pays nothing for the signature, and the owner can already void all unclaimed signatures without migrating (deactivateSale, setAirdropSupply, transferOwnership).
- Ruled out: an unused implementation: not a proxy, and the owner is set (owner() returns a live EOA with nonce 106 and no code).
- Ruled out: a gas fault: the recovery is the Solidity ecrecover call, which forwards all gas; no fixed gas amount.
- Ruled out: holdings: 0 ETH at the block; ERC-20 or NFT balances were not read, so the card says nothing about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
