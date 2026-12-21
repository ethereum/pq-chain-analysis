---
id: dodofrensnft-5691d95d-rotate-signer-before-migrating
format: 2
title: NFT mints stop if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can hand ownership to a fresh key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  name: DoDoFrensNFT
  code: verified
  code_url: https://etherscan.io/address/0x5691d95d42131742196b1d1ebd02fcfc7edae5c3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 37
  has: return owner() == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered signer must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 36
  has: bytes32 messageHash = keccak256(abi.encodePacked(addr));
  says: the signed message is the minter's address
  for:
  - what
- id: mint-sig
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 48
  has: require(isValidSignature(_msgSender(), signature), 'Invalid signature');
  says: mint requires the owner's signature over the caller (for any caller but the owner)
  for:
  - evidence-1
  - what
- id: mintwl-sig
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 58
  has: require(isValidSignature(_msgSender(), signature), 'Invalid signature');
  says: mintWL requires the owner's signature over the caller
  for:
  - evidence-1
  - what
- id: price
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 23
  has: uint256 public constant __mintPrice = 0;
  says: the mint price is zero
  for:
  - what
- id: cap
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 21
  has: uint256 public constant __maxSupply = 8000;
  says: at most 8,000 tokens exist at once
  for:
  - what
- id: ecrecover
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: rotate
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 69
  - 71
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing key, to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  fn: owner()(address)
  is: '0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e'
  says: the owner whose key signs mints and who can transfer ownership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e'
  is: empty
  says: the owner is an account without code, so it can sign today
  for:
  - action
  - evidence-2
  - justification
- id: public-flag
  call: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  fn: isPublicSaleActive()(bool)
  is: true
  says: the public sale (mint) is open
  for:
  - what
- id: wl-flag
  call: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  fn: isWhitelistSaleActive()(bool)
  is: true
  says: the whitelist sale (mintWL) is open
  for:
  - what
- id: supply
  call: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  fn: totalSupply()(uint256)
  is: 8000
  says: all 8,000 tokens exist, so the supply cap blocks mint and mintWL at the block
  for:
  - what
- id: no1271
  bytecode: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector, so an owner with code is never asked
  for:
  - notes
- id: cap-mint
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 46
  has: require(totalSupply() + 1 <= __maxSupply, 'Cannot exceed total supply');
  says: mint needs room under the 8,000 cap
  for:
  - what
- id: cap-wl
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  line: 61
  has: require(totalSupply() + 1 <= __maxSupply, 'Cannot exceed total supply');
  says: mintWL needs room under the 8,000 cap
  for:
  - what
- id: supply-def
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: erc721a/contracts/ERC721A.sol
  line: 174
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply counts minted minus burned tokens, so a burn frees room
  for:
  - what
- id: burn
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  lines:
  - 71
  - 73
  has: function sacraficeForHonor(uint256 tokenId) public onlyWakumba {
  says: an approved operator (wakumba) can burn any token
  for:
  - what
- id: add-op
  source: '0x5691d95d42131742196b1d1ebd02fcfc7edae5c3'
  file: contracts/DoDoFrensNFT.sol
  lines:
  - 118
  - 119
  has: function addWakumba(address addr) public onlyOwner {
  says: the owner approves operators
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5691d95d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (confirmed): NFT mints stop if the owner''s account
    moves to real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (DoDoFrensNFT.sol:35-38) compares ecrecover with owner(); owner is codeless and can transferOwnership; flags true, totalSupply 8000 at the block, dormant path stated"
  claims: "69bd804e82bd9b364f3967a6cc26b1b6167ab58665c4a590b97c79637f8fba9f"
related: []
---

## What happens

Free mints need the owner key's ECDSA signature over the minter's address. If the owner's account takes real code, they stop until ownership moves to a fresh key; an EIP-7702 delegation keeps working. Both sales are open but all 8,000 tokens exist; mints wait until an approved operator burns one.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x5691d95d42131742196b1d1ebd02fcfc7edae5c3#code) recovers the signer with ECDSA and requires it to be owner(); mint and mintWL both call it.
- The [owner](https://etherscan.io/address/0x6d1eebad7eff9d1dfa600f4fc42f8f74d1f5e91e), an account without code, can replace itself with transferOwnership.

## Reviewer notes

### Mechanism

mint (DoDoFrensNFT.sol 45-55) and mintWL (57-64) call isValidSignature (35-38), which hashes the caller's address, adds the eth-signed prefix, recovers with OpenZeppelin ECDSA.recover and compares with owner(). mint skips the check for the owner itself (47). Guards: totalSupply below 8,000 (46, 61; totalSupply is minted minus burned), the public or whitelist flag (49, 59; set by owner-only startPublicSale and startWhitelistSale, 92-98), one per wallet (50, 60), price 0 (23). owner() is Ownable's _owner, replaced by transferOwnership (Ownable 69-72). At the block both flags are true and totalSupply is 8,000, so the path is dormant: sacraficeForHonor (71-74, operators the owner approves with addWakumba, 118) burns and frees room.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 ask for an owner with code: the runtime code has no 1626ba7e selector, and isValidSignature here is the contract's own (address,bytes) view, not a call to the signer.
- Ruled out: a direct twin for users: the owner can mint to itself (line 47) or name an operator with addWakumba who mints with ritualOfSummon (66-69, 118); that is an owner airdrop, not the user's own mint.
- Ruled out: a signature others already acted on: the mint is free and the signature is checked in the same call that mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
