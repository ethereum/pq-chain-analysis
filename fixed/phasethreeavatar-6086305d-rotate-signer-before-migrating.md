---
id: phasethreeavatar-6086305d-rotate-signer-before-migrating
format: 2
title: PhaseThreeAvatar holder mints fail if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key, and the mint
  is not open.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  name: PhaseThreeAvatar
  code: verified
  code_url: https://etherscan.io/address/0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a#code
  copies: 6
  family: 5dfb94919c85fabebb523197ed4166e5
  upgradeable: 'no'
  admin: '0xbaa3c34296b6aee83f50698bd22a27b8b3bb8c50'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before that account takes real code or the soulbound mint opens.
evidence_level: source
checks:
- id: mint
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  line: 200
  has: if (!verify(_tokenId, signer, _signature)) revert InvalidSignature();
  says: mintBySoulboundHolder reverts unless the pass verifies against the stored signer
  for:
  - evidence-1
  - what
- id: gate
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  line: 183
  has: return _signer == ECDSA.recover(hash, _signature);
  says: the recovered address must equal the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  line: 182
  has: bytes32 hash = ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(msg.sender, _tokenId)));
  says: the pass covers the caller and the soulbound token id
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: '@openzeppelin/contracts@4.9.6/utils/cryptography/ECDSA.sol'
  line: 88
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {
  says: the library's recover function
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: '@openzeppelin/contracts@4.9.6/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: '@openzeppelin/contracts@4.9.6/utils/cryptography/ECDSA.sol'
  line: 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature
  for:
  - what
- id: revert
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: '@openzeppelin/contracts@4.9.6/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts
  for:
  - what
- id: signer
  call: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  fn: signer()(address)
  is: '0xbaa3c34296b6aee83f50698bd22a27b8b3bb8c50'
  says: the stored signer key at the block
  for:
  - what
- id: setter
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  lines:
  - 287
  - 289
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner, onlyOwner, replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  fn: owner()(address)
  is: '0xbaa3c34296b6aee83f50698bd22a27b8b3bb8c50'
  says: the owner at the block, the same address as the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0xbaa3c34296b6aee83f50698bd22a27b8b3bb8c50'
  is: empty
  says: the owner and signer has no code at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xbaa3c34296b6aee83f50698bd22a27b8b3bb8c50'
  is: 18
  says: the owner is an account that has sent 18 transactions
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: '@chainlink/contracts@0.8.0/src/v0.8/shared/access/ConfirmedOwnerWithProposal.sol'
  line: 69
  has: require(msg.sender == s_owner, "Only callable by owner");
  says: owner functions compare the caller, not a signature
  for:
  - notes
- id: window
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  lines:
  - 197
  - 199
  has: if (block.timestamp < soulboundStartMintTime || block.timestamp > soulboundEndMintTime) {
  says: a soulbound mint outside its window reverts
  for:
  - justification
  - what
- id: start
  call: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  fn: soulboundStartMintTime()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the soulbound window start is type(uint256).max, never reached
  for:
  - justification
  - what
- id: end
  call: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  fn: soulboundEndMintTime()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the soulbound window end is type(uint256).max
  for:
  - justification
  - what
- id: price
  call: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  fn: mintPrice()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the mint price is type(uint256).max
  for:
  - notes
- id: supply
  call: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is minted
  for:
  - what
- id: settime
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  lines:
  - 309
  - 310
  has: function setSoulboundStartMintTime(uint256 _mintStartTime) external onlyOwner {
  says: the owner can set the soulbound window start
  for:
  - what
- id: setprice
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  lines:
  - 349
  - 350
  has: function setMintPrice(uint256 _mintPrice) external onlyOwner {
  says: the owner can set the mint price
  for:
  - notes
- id: mintrole
  call: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  fn: mintRole()(address)
  is: '0xbaa3c34296b6aee83f50698bd22a27b8b3bb8c50'
  says: the same address holds the giveaway mint role
  for:
  - notes
- id: giveaway
  source: '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  file: contracts/rog/PhaseThreeAvatar.sol
  line: 238
  has: function mintGiveawayTokens(address _to, uint256 _quantity) external onlyMintRole {
  says: the mint role mints giveaways by a direct call, without pairing or price
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a'
  is: '0'
  says: the contract holds no ETH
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
- who: r-6086305d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PhaseThreeAvatar 0x6086305d (verified, not a proxy). mintBySoulboundHolder recovers a pass over
    (caller, tokenId) with OZ 4.9.6 ECDSA.recover. The pass must match the stored signer 0xbaa3...8c50. A zero recovery
    reverts ''ECDSA: invalid signature'', and there is no ERC-1271 path. setSigner (onlyOwner) replaces the key.
    The owner is the same address 0xbaa3, which has no code and nonce 18 at block 26438999. Dormant at block 26438999:
    the soulbound start and end times and mintPrice are all type(uint256).max, totalSupply is 0 and the contract
    holds 0 ETH. The owner can open the mint. Rated INFORMATIONAL PQ-17 rotate-signer-before-migrating, impact liveness,
    whose null. The giveaway mint by mintRole (also 0xbaa3) is a different act: it has no soulbound pairing and
    no price. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm the dormant soulbound mint requires the replaceable signer's ECDSA pass; owner setters can reopen it, and no duplicate is filed."
  claims: "e11630843c3eb7c04a81bf885b2d0fe8fee9b35bc7c7fcdf5292224f066e345d"
related: []
---

## What happens

PhaseThreeAvatar lets a soulbound holder mint only with a pass signed by one stored key, which the owner can replace. The soulbound mint window is unset and nothing is minted; the owner can open it. If the signer's account takes real code, every pass fails; an EIP-7702 delegation keeps working.

## Evidence

- [mintBySoulboundHolder](https://etherscan.io/address/0x6086305d70b8de3ff4a6cfe303a48c5da5e3f13a#code) mints only if ECDSA recovers the stored signer; the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

mintBySoulboundHolder (PhaseThreeAvatar.sol 193-209) requires msg.value equal to mintPrice, the block time inside the soulbound window, and verify(_tokenId, signer, _signature) (177-184): the hash of (msg.sender, tokenId) as an eth-signed message is recovered with OpenZeppelin 4.9.6 ECDSA.recover, which calls ecrecover (line 139) and reverts 'ECDSA: invalid signature' when it returns zero (141, 27). The recovered address must equal the stored signer, 0xbaa3...8c50 at the block. Under EIP-8151 a signer with real code recovers to zero, so every soulbound mint reverts. setSigner (287-292, onlyOwner) replaces the key. The owner is the same address 0xbaa3...8c50, an account without code that has sent 18 transactions; owner checks compare msg.sender, so it keeps that power after taking code. At the block soulboundStartMintTime, soulboundEndMintTime and mintPrice are type(uint256).max and totalSupply is 0, so the soulbound mint is not open; the owner can set the times and price (309-353).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify recovers with ECDSA only (PhaseThreeAvatar.sol 182-183).
- Ruled out: path closed for good: the window and price are unset, but the owner, an account without code that has sent transactions, can set them, so the path is dormant, not closed.
- Ruled out: a direct path for the signer: the same address holds mintRole and can mint free giveaways with mintGiveawayTokens, but that mints without the soulbound pairing or price, so it is a different act.
- Ruled out: an unused implementation: the address is not a proxy and has its own owner, signer and supply settings set in its constructor.
- Ruled out: breaks by itself: recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names 5 more addresses running this code, but the dossier lists no copies; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
