---
id: arteconftupgradeable1155-d7223a6d-rotate-signer-before-migrating
format: 2
title: ARTECONFT signed mints stop if its mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the mint signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166'
  name: ARTECONFTUPGRADEABLE1155
  code: verified
  code_url: https://etherscan.io/address/0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb#code
  proxy_of: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8214b1a2aed39f9b10822dfe06f89943d4ec3494'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setMintAccount before its account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  file: contracts/ArteconftUpgradeable1155.sol
  lines:
  - 62
  - 63
  has: address recovered = ECDSA.recover(addrHash, signature); require(recovered == mintAccount);
  says: each mint signature is recovered with ECDSA and must equal the stored mint signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166'
  fn: mintAccount()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the mint signer the signature must recover to, read at the block
  for:
  - evidence-3
  - what
- id: setter
  source: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  file: contracts/ArteconftUpgradeable1155.sol
  lines:
  - 69
  - 71
  has: function setMintAccount(address _mintAccount) external onlyOwner{ mintAccount = _mintAccount; }
  says: setMintAccount replaces the mint signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: price-setter
  source: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  file: contracts/ArteconftUpgradeable1155.sol
  lines:
  - 78
  - 79
  has: function initializeNft(uint256 tokenId, uint256 _priceInWei, uint128 _projectId, uint128 _maxAmount, bytes32
    _hash) external onlyOwner { tokenIdToToken[tokenId].priceInWei = _priceInWei;
  says: the owner sets a token's sale price with initializeNft
  for:
  - notes
- id: owner
  call: '0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166'
  fn: owner()(address)
  is: '0xdd84A07Dd1303C5551d19EB6383929eE8D5C233a'
  says: the owner at the block, who can call setMintAccount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xdd84a07dd1303c5551d19eb6383929ee8d5c233a'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xdd84a07dd1303c5551d19eb6383929ee8d5c233a'
  is: 1
  says: the owner account has sent a transaction by the block
  for:
  - notes
- id: token
  call: '0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166'
  fn: tokenIdToToken(uint256)(string,string,uint256,uint128,uint128)
  args:
  - 1
  is:
  - ''
  - ''
  - 0
  - 1
  - 1
  says: token 1 has no sale price, project 1 and a cap of 1
  for:
  - evidence-3
- id: supply
  call: '0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 1
  says: token 1 exists with supply 1
  for:
  - evidence-3
- id: ecrecover
  source: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the signature is recovered with ecrecover and an empty recovery is an invalid signature
  for:
  - evidence-1
  - evidence-3
  - what
- id: revert
  source: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts on an invalid signature instead of returning an address
  for:
  - evidence-1
  - evidence-3
  - what
- id: no-erc1271
  selector: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - notes
- id: mint-owner-only
  source: '0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  file: contracts/ArteconftUpgradeable1155.sol
  lines:
  - 49
  - 52
  has: function mintToAddress(uint256 tokenId, address _address, uint256 amount) external onlyOwner
  says: the other mint function is owner-only, so users have no direct mint path
  for:
  - notes
- id: impl
  storage: '0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb'
  says: the proxy runs implementation 0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb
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
- who: r-d7223a6d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the ARTECONFTUPGRADEABLE1155 proxy 0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166''s
    mintBySignature requires ECDSA.recover to equal the stored mintAccount (ARTECONFTUPGRADEABLE1155.sol 62-63);
    setMintAccount is onlyOwner and the owner 0xdd84…233a (EOA, nonce 1) can call it. The signed path is not active
    at the block and no ERC-1271 path exists. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: mintBySignature compares ECDSA.recover with stored mintAccount (lines 62-63), setMintAccount is onlyOwner, owner EOA can rotate; dormancy read at the block."
  claims: "d9ee798f3f55a7548748bc2974011d908746c314425633b64965859cfa0143fa"
related: []
---

## What happens

mintBySignature mints on an ECDSA signature matching the stored mint signer; setMintAccount lets the owner replace it. If the signer's account takes real code, signed mints fail until a new signer is set. The signed path is not active at the block; the owner can set a signer with setMintAccount.

## Evidence

- The [verified source](https://etherscan.io/address/0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb#code) recovers each mint signature with ECDSA and requires it to equal the stored mint signer; an EIP-7702 delegation still recovers.
- setMintAccount is owner-only; the [owner](https://etherscan.io/address/0xdd84A07Dd1303C5551d19EB6383929eE8D5C233a) at the block can set a new signer.
- At the block the [contract](https://etherscan.io/address/0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166#code)'s signed mint path is not active; token 1 has supply 1 and no sale price.

## Reviewer notes

### Mechanism

mintBySignature (ArteconftUpgradeable1155.sol lines 54-68) checks the token's sale price and supply cap, hashes keccak256(abi.encodePacked(msg.sender)) with ECDSA.toEthSignedMessageHash, recovers the signature with ECDSA.recover (line 62) and requires the result to equal the stored mintAccount (line 63), then splits the payment and mints. mintAccount is written only by setMintAccount (lines 69-71), which is onlyOwner. ECDSA.recover calls ecrecover (ECDSA.sol line 171) and turns an empty result into InvalidSignature (lines 172-174), which reverts (line 27); under EIP-8151 an account with real code yields an empty recovery, so the call reverts, while an EIP-7702 delegation still recovers. At block 26,438,999 the owner is 0xdd84A07Dd1303C5551d19EB6383929eE8D5C233a (an EOA, nonce 1) and the signer check reads mintAccount(); no signature can satisfy line 63 because ECDSA.recover reverts rather than returning address(0). Token 1 exists with supply 1 and no sale price. The owner can call setMintAccount and initializeNft (lines 78-83), so the signed path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector, and mintBySignature only compares ECDSA.recover with mintAccount (lines 62-63).
- Ruled out: Direct path for users: the only other mint function is mintToAddress (lines 49-52), which is onlyOwner.
- Ruled out: Fixed key: mintAccount is a stored variable written by setMintAccount (lines 69-71), and the owner at the block is an EOA with nonce 1 that can call it.
- Ruled out: Closed for good: no; the owner can call setMintAccount and initializeNft (lines 78-83) to set a signer and a sale price again.
- Ruled out: Forged or empty signature: ECDSA.recover reverts when ecrecover returns address(0) (ECDSA.sol lines 171-174 and 27), so no forged signature passes while the stored signer matches no recoverable address.
- Ruled out: Row address: this is the EIP-1967 proxy 0xd7223a6deaf0a19d5223b49b0a4935c2d9b5c166 that runs implementation 0x7cc3ac5c047f5e4489ea252d4b0a64f5a1d96acb (implementation slot read); the implementation is not the row.
- Ruled out: PQ-15: the signature is checked in the same call that uses it (mint), not rechecked later on chain.
- Ruled out: PQ-18: the dossier's scan is empty; no failing transaction or replay is recorded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
