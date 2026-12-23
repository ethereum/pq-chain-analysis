---
id: s54basicerc1155-894f99e7-fixed-signer
format: 2
title: Gallery's fixed moderator key blocks buyers once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the moderator's move to real code breaks it; buyers' signed vouchers then fail and no function
  replaces the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  name: s54basicERC1155
  code: verified
  code_url: https://etherscan.io/address/0x894f99e775e350a6a5ac0714d98c18f1826d9f83#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the moderator's account free of real code (an EOA or an EIP-7702 delegation) while buyers rely on its
  signed vouchers.
evidence_level: source
checks:
- id: ecr
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/verifySignature.sol
  line: 111
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/verifySignature.sol
  line: 98
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: a signature counts only when it recovers to the signer argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: siglen
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/verifySignature.sol
  line: 123
  has: require(sig.length == 65, "invalid signature length");
  says: the signature must be 65 bytes
  for:
  - evidence-1
  - what
- id: buy-key
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  line: 177
  has: if(verifyTransac(nft[0].creator, from, to, tokenId, amount, nounce, msg.value, data) == false){
  says: the ten-argument buy checks the signature against nft[0].creator
  for:
  - evidence-1
  - what
- id: buy-fallback
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  lines:
  - 177
  - 179
  has: o_s_m_check(tokenId);
  says: when the signature fails, the ten-argument buy calls o_s_m_check
  for:
  - what
- id: osm
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/openzeppelin/ERC1155.sol
  lines:
  - 581
  - 586
  has: if(nft[tokenId].outsideSell == true){ require(msg.sender == nft[0].creator, "Only Modertor function"); }
  says: the buy fallback refuses non-moderators for an outsideSell token
  for:
  - what
- id: buy0-key
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  line: 210
  has: require(verifyTransac(nft[0].creator, from, to, tokenId, amount, nounce, msg.value, data) || nft[0].creator
    == msg.sender, "Not approved");
  says: the ten-argument buy for token 0 needs the signature or the creator as caller
  for:
  - evidence-1
  - evidence-3
  - what
- id: transfer-key
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  line: 261
  has: require(verifyTransac(nft[0].creator, from, to, tokenId, amount, nonce, msg.value, data) == true, "Not approved");
  says: TransferFrom requires the signature to recover to nft[0].creator
  for:
  - evidence-1
  - evidence-3
  - what
- id: ctor
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  line: 36
  has: nft[0] = NFTs(0, "", 0, 0, msg.sender, 0, true);
  says: the constructor stores the deployer as token 0's creator
  for:
  - action
  - justification
  - what
- id: new-id1
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  lines:
  - 122
  - 124
  has: nftCount += 1; nft[nftCount] = NFTs(nftCount, ipfs, 0, maxSupply, creator, royalties, outsideSell);
  says: buyCreateToken writes nft at an incremented id, not id 0
  for:
  - action
  - justification
  - what
- id: new-id2
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  lines:
  - 147
  - 149
  has: nftCount += 1; nft[nftCount] = NFTs(nftCount, ipfs, 0, maxSupply, creator, royalties, outsideSell);
  says: createTokenFor writes nft at an incremented id, not id 0
  for:
  - action
  - justification
  - what
- id: royalties
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/s54basicERC1155.sol
  lines:
  - 53
  - 55
  has: require(nft[tokenId].creator == msg.sender, "Only creator function"); nft[tokenId].creRoyalties = royalties;
  says: the other nft write changes only creRoyalties, not the creator
  for:
  - action
  - justification
  - what
- id: creator0
  call: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  fn: tokenCreator(uint256)(address)
  args:
  - '0'
  is: '0x355e175199064947ca73118f5969703d395c6d06'
  says: token 0's creator at the block is 0x355e…6d06
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: slot-creator
  storage: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb9'
  is: '0x000000000000000000000000355e175199064947ca73118f5969703d395c6d06'
  says: the nft[0].creator storage slot holds 0x355e…6d06
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x355e175199064947ca73118f5969703d395c6d06'
  is: empty
  says: the moderator account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x355e175199064947ca73118f5969703d395c6d06'
  is: 96
  says: the moderator account has sent 96 transactions
  for:
  - evidence-2
- id: nftcount
  call: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  fn: nftCount()(uint256)
  is: 1
  says: nftCount is 1 at the block
  for:
  - evidence-2
- id: nftminted
  call: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  fn: nftsMinted()(uint256)
  is: 1
  says: nftsMinted is 1 at the block
  for:
  - evidence-2
- id: supply1
  call: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  fn: totalSupply(uint256)(uint256)
  args:
  - '1'
  is: 1
  says: token 1 has supply 1
  for:
  - evidence-2
- id: outside1
  storage: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  slot: '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e83'
  is: 1
  says: token 1 is marked outsideSell
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: transfer-revert
  call: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  from: '0x00000000000000000000000000000000000000aa'
  fn: TransferFrom(address,address,uint256,uint256,uint256,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '1'
  - '123456789'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not approved
  says: a transfer from another address with a dummy signature reverts Not approved
  for:
  - evidence-3
  - justification
  - what
- id: buy-revert
  call: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  from: '0x00000000000000000000000000000000000000aa'
  fn: buy(address,address,uint256,uint256,int256,uint256,string,bool,uint256,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '0'
  - '1'
  - '1'
  - '0'
  - ''
  - false
  - '123456789'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not approved
  says: a ten-argument buy from another address with a dummy signature reverts Not approved
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no-1271-legacy
  selector: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: direct
  source: '0x894f99e775e350a6a5ac0714d98c18f1826d9f83'
  file: contracts/v2/openzeppelin/ERC1155.sol
  line: 214
  has: from == msg.sender || isApprovedForAll(from, msg.sender) || msg.sender == nft[0].creator ,
  says: safeTransferFrom lets the moderator move tokens by a direct call
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-894f99e7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: s54basicERC1155 is a PQ-17 migration notice (INFORMATIONAL, liveness): TransferFrom and buy compare
    a 65-byte ECDSA signature with the moderator (token 0''s creator), which no function replaces; buyers submit
    and cannot make it vouch, so unfixed third-party. Token holders keep a direct safeTransferFrom path. Refuter
    agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TransferFrom and buy compare an ECDSA signature with the moderator, token 0's creator; buyers cannot make it vouch, so unfixed third-party; all checks pass at block 26,438,999."
  claims: "9ca4b9823ade1b6ee7b725509e6d459c3f33b9ea3f7abddfb0081ef6ea412c3d"
related: []
---

## What happens

Its TransferFrom and buy functions accept a 65-byte ECDSA signature only when it recovers to the moderator, token 0's creator, which no function replaces. If the moderator's account takes real code, its signatures recover nothing, so buyers holding its vouchers cannot redeem them or make it vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x894f99e775e350a6a5ac0714d98c18f1826d9f83#code) recovers each signature with ecrecover and requires it to equal the creator stored for token 0.
- The gallery has minted one token; [the moderator](https://etherscan.io/address/0x355e175199064947Ca73118f5969703D395c6d06) has no code at the block and has sent 96 transactions.
- A [transfer call](https://etherscan.io/address/0x894f99e775e350a6a5ac0714d98c18f1826d9f83#code) sent from another address with a dummy signature reverts "Not approved", so a buyer sends the check and cannot make the moderator's account vouch.

## Reviewer notes

### Mechanism

The contract inherits VerifySignature. verifyTransac (verifySignature.sol lines 84-102) refuses a used nonce, hashes the transfer fields with the EIP-191 prefix, marks it used, and returns recoverSigner(hash, signature) == _signer; recoverSigner splits a 65-byte signature and calls ecrecover (lines 104-112). s54basicERC1155 passes nft[0].creator as _signer: buy checks it for tokenId > 0 (line 177) and on false calls o_s_m_check, which requires msg.sender == nft[0].creator when nft[tokenId].outsideSell is true (ERC1155.sol lines 581-586); for tokenId == 0 buy requires the signature or nft[0].creator as caller (line 210); TransferFrom requires it (line 261). The constructor sets nft[0] = NFTs(0, "", 0, 0, msg.sender, 0, true) (line 36); other nft writes use an incremented nftCount (lines 122-124, 147-149) and creRoyalties (line 55), so nothing rewrites nft[0].creator; it is not a proxy. At the block tokenCreator(0) is 0x355e…6d06, an EOA with no code and nonce 96; nftCount and nftsMinted are 1, token 1 has supply 1 and outsideSell true, ETH is 0. Once the moderator's account has real code, ecrecover returns zero and verifyTransac is false: TransferFrom and buy revert unless the moderator calls (token 1 at o_s_m_check). Buyers holding the moderator's vouchers send those calls and cannot make it vouch: the amended text does not cover it (third-party). The moderator keeps direct calls (safeTransferFrom line 214, mint, withdraw).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the moderator: neither isValidSignature selector is in the runtime code.
- Ruled out: a function that replaces the key: only the constructor writes nft[0]; other nft writes use a new nftCount id or creRoyalties; it is not a proxy.
- Ruled out: a fixed gas amount: ecrecover is called directly with all remaining gas (verifySignature.sol line 111).
- Ruled out: a signature another party acted on before the check: it is checked in the same buy or TransferFrom call that uses it.
- Ruled out: a closed path: TransferFrom and buy are public, the moderator is a live EOA, and token 1 is minted with outsideSell true.
- Ruled out: an empty recovery read as a match: recoverSigner returns ecrecover's zero address, which does not equal the stored creator.
- Ruled out: the signer's own loss: the moderator keeps direct calls (safeTransferFrom line 214, mint, withdraw); the buyers who submit its vouchers lose.
- Ruled out: another address or copy: not a proxy, one copy, one token minted; the card is about this address alone.
- Ruled out: a value claim: the contract holds no ETH at the block; the card does not say it holds no other asset.
- Ruled out: the five-argument buy overload calls itself and never reaches the check; the card's buy is the ten-argument one.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
