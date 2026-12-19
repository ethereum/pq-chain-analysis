---
id: token-00354821-signed-shortcut-lost
format: 2
title: gm nouns token holders who take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation stops for a holder whose account takes real code; the direct delegate() call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63#code
  proxy_of: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  copies: 83
  family: 7cac92c87dd23e1057bcd6e8cd20b43a
  upgradeable: 'yes'
  admin: '0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set their delegate with a direct delegate() call, not a signature, once their account takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  says: the proxy's EIP-1967 implementation slot holds 0xaed75d1e, whose source the card cites
  for:
  - evidence-3
- id: dao-token
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/token/Token.sol
  line: 20
  has: /// @notice A DAO's ERC-721 governance token
  says: the verified source calls the contract a DAO's ERC-721 governance token
  for:
  - what
- id: name
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: name()(string)
  is: gm nouns
  says: the token at this address is named gm nouns
  for:
  - what
- id: symbol
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: symbol()(string)
  is: gmnouns
  says: the token's symbol at this address is gmnouns
  for:
  - notes
- id: supply
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at this address at the block
  for:
  - evidence-3
  - what
- id: bysig-fn
  selector: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  fn: delegateBySig(address,address,uint256,uint8,bytes32,bytes32)
  says: the compiled implementation has delegateBySig (0xb20d7fa9)
  for:
  - what
- id: delegate-fn
  selector: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  fn: delegate(address)
  says: the compiled implementation has the direct delegate(address) (0x5c19a95c)
  for:
  - what
- id: bysig-head
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 144
  - 151
  has: function delegateBySig( address _from, address _to, uint256 _deadline, uint8 _v, bytes32 _r, bytes32 _s )
    external {
  says: delegateBySig is external and takes the holder, the delegate, a deadline and a signature
  for:
  - what
- id: deadline
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 153
  has: if (block.timestamp > _deadline) revert EXPIRED_SIGNATURE();
  says: the first check on the signed path is the caller's deadline
  for:
  - notes
- id: nonce-used
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 162
  has: abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR(), keccak256(abi.encode(DELEGATION_TYPEHASH, _from, _to, nonces[_from]++,
    _deadline)))
  says: the digest is EIP-712 over the holder's own nonce, which the call uses up
  for:
  - notes
- id: recover
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 167
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 170
  has: if (recoveredAddress == address(0) || recoveredAddress != _from) revert INVALID_SIGNATURE();
  says: the recovered address must be the holder named in the call, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: acts
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 173
  has: _delegate(_from, _to);
  says: after the signature check the holder's delegate is set; nothing else stands between
  for:
  - notes
- id: direct
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 133
  - 135
  has: function delegate(address _to) external { _delegate(msg.sender, _to); }
  says: delegate() sets the caller's own delegate by a direct call, through the same _delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: moves
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 192
  has: _moveDelegateVotes(prevDelegate, _to, balanceOf(_from));
  says: a delegation moves the holder's own voting weight to the new delegate
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  has: 0b135d3f
  absent: true
  says: the code holds no ERC-1271 selector in the shifted form newer compilers emit
  for:
  - notes
- id: no-permit
  selector: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  fn: permit(address,address,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the implementation has no permit function
  for:
  - notes
- id: no-pause
  selector: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  fn: paused()
  absent: true
  says: the implementation has no paused() function, so the token has no pause
  for:
  - notes
- id: nonce-from
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: nonce(address)(uint256)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0'
  says: the signer of that delegation signature has nonce 0 at the block
  for:
  - notes
- id: domain
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4436fd42157e1567ce89ae3ea79446ccc767a01af172ffc652b40d140a9e86d7'
  says: the EIP-712 domain separator answers at the block, so a signature over it can be built
  for:
  - notes
- id: sig-accepted
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: delegateBySig(address,address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x0000000000000000000000000000000000000001'
  - '2000000000'
  - '28'
  - '0x16fb6f6ec9930ef56f4aca843a245e52220ef5b45373b25de1a47566bb38fb5a'
  - '0x5cdbd416f5e27d9617f2f3eeb31762dc8f6b5ef61429ed6d4003ec07d0fb9f73'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: a delegation signature for the holder's current nonce is accepted at the block
  for:
  - notes
- id: direct-call
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: delegate() succeeds for an account without code
  for:
  - action
- id: token-code
  code: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  is: contract
  bytes: 525
  says: the token's own address holds contract code
  for:
  - notes
- id: direct-from-code
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  is: 0x
  says: delegate() also returns normally when the caller is an account with code
  for:
  - notes
- id: owner
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: owner()(address)
  is: '0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019'
  says: the token's owner is 0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019
  for:
  - what
- id: owner-eoa
  code: '0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019'
  is: empty
  says: the owner holds no code at the block
  for:
  - notes
- id: auction
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: auction()(address)
  is: '0x6dfa18db5ff14966dc019ae3c933a600100fde3f'
  says: the token's auction house is 0x6dfa18db5ff14966dc019ae3c933a600100fde3f
  for:
  - notes
- id: auction-paused
  call: '0x6dfa18db5ff14966dc019ae3c933a600100fde3f'
  fn: paused()(bool)
  is: true
  says: the auction house is paused at the block
  for:
  - what
- id: auction-owner
  call: '0x6dfa18db5ff14966dc019ae3c933a600100fde3f'
  fn: owner()(address)
  is: '0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019'
  says: the auction house's owner is the same account as the token's owner
  for:
  - notes
- id: auction-unpause
  source: '0x785708d09b89c470ad7b5b3f8ac804ce72b6b282'
  file: src/auction/Auction.sol
  line: 263
  has: function unpause() external onlyOwner {
  says: unpause is onlyOwner on the auction, so only its owner can lift the pause
  for:
  - what
- id: auction-mint
  source: '0x785708d09b89c470ad7b5b3f8ac804ce72b6b282'
  file: src/auction/Auction.sol
  lines:
  - 222
  - 224
  has: try token.mint() returns (uint256 tokenId) {
  says: creating the first auction calls token.mint(), so unpausing mints a token
  for:
  - notes
- id: auction-catch
  source: '0x785708d09b89c470ad7b5b3f8ac804ce72b6b282'
  file: src/auction/Auction.sol
  lines:
  - 251
  - 255
  has: '} catch { // Pause the contract if token minting failed _pause(); return false; }'
  says: a failed mint makes the auction create return false
  for:
  - notes
- id: auction-revert
  source: '0x785708d09b89c470ad7b5b3f8ac804ce72b6b282'
  file: src/auction/Auction.sol
  lines:
  - 278
  - 281
  has: if (!_createAuction()) { // In cause of failure, revert. revert AUCTION_CREATE_FAILED_TO_LAUNCH(); }
  says: the first unpause reverts when that auction creation fails
  for:
  - notes
- id: unpause-reverts
  call: '0x6dfa18db5ff14966dc019ae3c933a600100fde3f'
  fn: unpause()()
  from: '0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019'
  reverts_with: '0xc4dffaed'
  says: unpause, called by the owner, reverts with AUCTION_CREATE_FAILED_TO_LAUNCH at the block
  for:
  - what
- id: mint-reverts
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: mint()()
  from: '0x6dfa18db5ff14966dc019ae3c933a600100fde3f'
  reverts_with: '0x110e7d78'
  says: mint, called by the auction, reverts with NO_METADATA_GENERATED at the block
  for:
  - what
- id: mint-role
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/token/Token.sol
  line: 35
  has: if (msg.sender != settings.auction && !minter[msg.sender]) {
  says: only the auction or a minter can mint tokens
  for:
  - notes
- id: onfirst
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/token/Token.sol
  line: 101
  has: _transferOwnership(IAuction(settings.auction).treasury());
  says: when the first auction starts the token's ownership moves to the treasury
  for:
  - notes
- id: upgrade-owner
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/token/Token.sol
  line: 466
  has: if (msg.sender != owner()) revert ONLY_OWNER();
  says: an upgrade of the token needs the token's owner
  for:
  - notes
- id: upgrade-registered
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/token/Token.sol
  line: 469
  has: if (!manager.isRegisteredUpgrade(_getImplementation(), _newImpl)) revert INVALID_UPGRADE(_newImpl);
  says: an upgrade is limited to an implementation the manager has registered
  for:
  - notes
- id: renderer
  call: '0x00354821039b8fcbdc905c8999e29fc89a331d6a'
  fn: metadataRenderer()(address)
  is: '0xcc57497da81e68dce2cfab786da3ebbb38e1aec8'
  says: the token's metadata renderer is 0xcc57497da81e68dce2cfab786da3ebbb38e1aec8
  for:
  - what
- id: renderer-owner
  call: '0xcc57497da81e68dce2cfab786da3ebbb38e1aec8'
  fn: owner()(address)
  is: '0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019'
  says: the renderer's owner is the same account as the token's owner
  for:
  - notes
- id: renderer-props
  call: '0xcc57497da81e68dce2cfab786da3ebbb38e1aec8'
  fn: propertiesCount()(uint256)
  is: '0'
  says: the renderer holds no properties at the block
  for:
  - what
- id: renderer-onminted
  source: '0x5a28eef0ed8cce44cda9d7097ecce041bb51b9d4'
  file: src/token/metadata/MetadataRenderer.sol
  lines:
  - 253
  - 257
  has: uint256 numProperties = properties.length; if (numProperties == 0) { return false; }
  says: the renderer answers false to onMinted while it has no properties
  for:
  - notes
- id: renderer-addprops
  source: '0x5a28eef0ed8cce44cda9d7097ecce041bb51b9d4'
  file: src/token/metadata/MetadataRenderer.sol
  lines:
  - 129
  - 133
  has: function addProperties( string[] calldata _names, ItemParam[] calldata _items, IPFSGroup calldata _ipfsGroup
    ) external onlyOwner {
  says: addProperties is onlyOwner, so the renderer's owner can add the properties onMinted needs
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00354821-3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified source behind the proxy: delegateBySig recovers an ECDSA signature and compares it with
    the holder, with no ERC-1271 path, while delegate does the same act by a direct call, so an account that takes
    real code loses only the signed way. No tokens exist at the block: totalSupply is 0, the auction is paused and
    the renderer holds no properties; the owner (a codeless EOA) can reopen both through the renderer''s addProperties
    and the auction''s unpause, both onlyOwner, and unpause reverts AUCTION_CREATE_FAILED_TO_LAUNCH until the properties
    exist. Two refuters objected that the card called the renderer unset and named no reopener; the text now says
    the renderer is set but empty and names both setters, and a third refuter agreed with no objection. Card checked
    with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified delegateBySig recovers ECDSA only and delegate does the same directly; the card says no tokens exist and names the renderer addProperties and auction unpause as the owner-only reopeners."
  claims: "dfe57ffcb0079d2f394ce88b6deb6ecb5ff2c862de8ca334d902539dd56aaa00"
related: []
---

## What happens

This gm nouns DAO token delegates votes by ECDSA signature or a direct call. An account with real code loses the signed way; an EIP-7702 delegation keeps it. No tokens exist: the auction is paused and the renderer holds no properties; the owner can reopen both with addProperties and unpause.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63#code) recovers the signer with ecrecover and requires it to be the delegating holder.
- [delegate](https://etherscan.io/address/0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63#code) sets the caller's own delegate with no signature.
- [This address](https://etherscan.io/address/0x00354821039b8fcbdc905c8999e29fc89a331d6a) is the proxy that runs this code, and its total supply is zero at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to 0xaed75d1e (Token). delegateBySig (ERC721Votes.sol, lines 144-174) checks the deadline (153), builds an EIP-712 digest over _from, _to, nonces[_from]++ and the deadline (162), recovers it with ecrecover (167), reverts unless the result is non-zero and equals _from (170), then sets the delegate and moves the holder's votes (173, 192). No pause, flag or window is on it, so it is live: a signature for the holder's current nonce is accepted at the block. delegate(address) (133-135) does the same for msg.sender, which also returns normally for a caller with code. The code has no isValidSignature, so under EIP-8151 an account with real code cannot sign here; an EIP-7702 delegation still recovers. No token exists at the block: totalSupply() is 0. The auction is paused and cannot start: unpause reverts with AUCTION_CREATE_FAILED_TO_LAUNCH because mint reverts with NO_METADATA_GENERATED, the renderer having no properties (propertiesCount() is 0; onMinted returns false). The token, auction and renderer are all owned by 0xdf6e59c6df1e9500fd35a76ff4c62f9901e90019, an account without code. It can add properties (MetadataRenderer.sol line 133, onlyOwner) and then unpause (Auction.sol line 263, onlyOwner), which mints the first token and moves the token's ownership to the treasury (Token.sol line 101). It can upgrade the token only to an implementation its manager registered (Token.sol 464-470).

### Checks

- Header facts: this address alone, at block 26,438,999; 83 addresses run this code.
- Ruled out: an ERC-1271 path: delegateBySig calls ecrecover alone and the code holds none of the three isValidSignature selectors.
- Ruled out: a second signed function: ecrecover appears once (ERC721Votes.sol line 167) and the permit selector is absent.
- Ruled out: a pause, window, cap or flag: lines 152-173 check only the deadline, the nonce and the signature, and there is no paused() selector.
- Ruled out: a fixed gas amount: the ecrecover builtin forwards the available gas, and the dossier lists no replay of this code.
- Ruled out: an unused implementation: this address is the proxy users call, set up with a name, an owner and an auction; the card states it has no supply.
- Ruled out: a token that can be minted today: mint reverts with NO_METADATA_GENERATED and unpause, even by the owner, with AUCTION_CREATE_FAILED_TO_LAUNCH.
- Ruled out: a supply path closed for good: the owner can add the missing properties and then unpause, which mints the first token.
- Ruled out: a signature another party holds later: it is checked and used in the same call, so this is a notice, not a rated re-check.
- Ruled out: the 82 other addresses that run this code: each has its own state and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
