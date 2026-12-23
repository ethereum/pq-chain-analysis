---
id: catpocalypse-9a8bec5b-fixed-signer
format: 2
title: Catpocalypse whitelist mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only if the fixed signer moves to real code; no function replaces it, and minters cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  name: Catpocalypse
  code: verified
  code_url: https://etherscan.io/address/0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9024c97f88e81db422ec24490828713c86b37ea3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeploy with a replaceable signer before the signer's account takes real code, or raise the cap and switch
  to public minting.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  line: 2056
  has: using ECDSA for bytes32;
  says: the contract recovers signatures with the ECDSA library
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  lines:
  - 2108
  - 2109
  has: keccak256(abi.encodePacked(msg.sender)) )).recover(signature) == signer);
  says: whitelistMint hashes msg.sender, recovers the voucher with ECDSA and requires the recovered address to equal
    signer
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: signer-decl
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  line: 2074
  has: address public signer = 0x96b79c2fb368b741bF32d118a0d858Ff46923639;
  says: signer is set in its declaration to 0x96b79c2fb368b741bF32d118a0d858Ff46923639
  for:
  - evidence-1
  - what
- id: no-setter
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  lines:
  - 2055
  - 2154
  has: 'contract Catpocalypse is ERC721AQueryable, Ownable { using ECDSA for bytes32; using Strings for uint256;
    enum SaleState { NOT_LIVE, WHITELIST_SALE, PUBLIC_SALE } struct Slot { uint8 maxPerWallet; uint16 maxSupply;
    uint112 price; } SaleState public saleState; Slot public tokenInfo; address public signer = 0x96b79c2fb368b741bF32d118a0d858Ff46923639;
    string private _baseTokenURI; mapping(bytes => bool) public claimedSig; bytes4 private constant _INTERFACE_ID_ERC2981
    = 0x2a55205a; address private _royaltyAddress; uint256 private _royaltyPercentage; constructor(uint8 maxPerWallet,
    uint16 maxSupply, uint112 price, address royaltyAddress, uint256 royaltyPercentage, string memory baseURI) ERC721A("Catpocalypse",
    "CATS") { tokenInfo = Slot(maxPerWallet, maxSupply, price); _royaltyAddress = royaltyAddress; _royaltyPercentage
    = royaltyPercentage; _baseTokenURI = baseURI; } function mint(uint256 quantity) external payable { require(saleState
    == SaleState.PUBLIC_SALE, "NOT_LIVE"); Slot memory token = tokenInfo; require(totalSupply() + quantity <= token.maxSupply,
    "MAX_SUPPLY"); require(quantity <= token.maxPerWallet, "MAX_PER_WALLET"); uint256 cost = token.price * quantity;
    require(msg.value >= cost, "INSUFFICENT_ETH"); _mint(msg.sender, quantity); } function whitelistMint(bytes calldata
    signature) external { require(saleState == SaleState.WHITELIST_SALE, "NOT_LIVE"); Slot memory token = tokenInfo;
    require(totalSupply() + 1 <= token.maxSupply, "MAX_SUPPLY"); require(!claimedSig[signature], "ALREADY_CLAIMED");
    require(keccak256( abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(abi.encodePacked(msg.sender))
    )).recover(signature) == signer); claimedSig[signature] = true; _mint(msg.sender, 1); } function withdraw()
    external onlyOwner { (bool sent, ) = payable(msg.sender).call{value: address(this).balance }(""); require(sent,
    "FAILED"); } function editPrice(uint112 newPrice) external onlyOwner { tokenInfo.price = newPrice; } function
    editSupply(uint16 newSupply) external onlyOwner { tokenInfo.maxSupply = newSupply; } function editState(SaleState
    newState) external onlyOwner { saleState = newState; } function editURI(string memory newURI) external onlyOwner
    { _baseTokenURI = newURI; } function _baseURI() internal view virtual override returns (string memory) { return
    _baseTokenURI; } function tokenURI(uint256 tokenId) public view override(ERC721A, IERC721A) returns (string
    memory) { require(_exists(tokenId),"ERC721Metadata: URI query for nonexistent token"); string memory currentBaseURI
    = _baseURI(); return string(abi.encodePacked(currentBaseURI, tokenId.toString(), ".json")); } function royaltyInfo(uint256,
    uint256 value) external view returns (address, uint256) { return (_royaltyAddress, value * _royaltyPercentage
    / 10000); } function _startTokenId() internal view virtual override returns (uint256) { return 1; } }'
  says: 'the whole Catpocalypse contract source: none of its functions assigns signer'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-gates
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  lines:
  - 2101
  - 2105
  has: function whitelistMint(bytes calldata signature) external { require(saleState == SaleState.WHITELIST_SALE,
    "NOT_LIVE"); Slot memory token = tokenInfo; require(totalSupply() + 1 <= token.maxSupply, "MAX_SUPPLY"); require(!claimedSig[signature],
    "ALREADY_CLAIMED");
  says: whitelistMint requires the whitelist sale state, room under maxSupply and an unused signature
  for:
  - notes
- id: mint-to-sender
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  line: 2111
  has: _mint(msg.sender, 1);
  says: a passing voucher mints one token to msg.sender
  for:
  - evidence-3
  - what
- id: public-mint
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  line: 2092
  has: require(saleState == SaleState.PUBLIC_SALE, "NOT_LIVE");
  says: mint requires the public sale state
  for:
  - notes
- id: edit-supply
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  lines:
  - 2124
  - 2126
  has: function editSupply(uint16 newSupply) external onlyOwner { tokenInfo.maxSupply = newSupply; }
  says: the owner can set maxSupply with editSupply
  for:
  - action
  - evidence-2
  - what
- id: edit-state
  source: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  file: Catpocalypse.sol
  lines:
  - 2128
  - 2130
  has: function editState(SaleState newState) external onlyOwner { saleState = newState; }
  says: the owner can set saleState with editState
  for:
  - action
- id: signer-call
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: signer()(address)
  is: '0x96b79c2fb368b741bf32d118a0d858ff46923639'
  says: signer() is 0x96b79c2fb368b741bf32d118a0d858ff46923639 at the block
  for:
  - notes
- id: owner-call
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: owner()(address)
  is: '0x9024c97f88e81db422ec24490828713c86b37ea3'
  says: owner() is 0x9024c97f88e81db422ec24490828713c86b37ea3 at the block
  for:
  - action
  - evidence-2
  - what
- id: sale-state
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: saleState()(uint8)
  is: 1
  says: saleState is 1 (WHITELIST_SALE) at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: totalSupply()(uint256)
  is: 1666
  says: totalSupply is 1,666 at the block
  for:
  - evidence-2
  - what
- id: token-info
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  data: '0x6addb663'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000006820000000000000000000000000000000000000000000000000000000000000000'
  says: tokenInfo is maxPerWallet 1, maxSupply 1666, price 0 at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x96b79c2fb368b741bf32d118a0d858ff46923639'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x9024c97f88e81db422ec24490828713c86b37ea3'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x9024c97f88e81db422ec24490828713c86b37ea3'
  is: 13
  says: the owner has sent 13 transactions, so it is a live account
  for:
  - what
- id: cap-revert
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: whitelistMint(bytes)()
  args:
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: MAX_SUPPLY
  says: whitelistMint reverts MAX_SUPPLY at the block
  for:
  - notes
- id: public-revert
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: mint(uint256)()
  args:
  - 1
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: NOT_LIVE
  says: mint reverts NOT_LIVE at the block
  for:
  - notes
- id: bound-pass
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: whitelistMint(bytes)()
  args:
  - '0x058072e791036ff14df5afd4b91f66bb47a6fbd9a2b9d9878d131793043329915d0d32ae4320ece33b824f2b8f230ae885f84c7bee811f6fcb6f1321c44da3e11c'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x000000000000000000000000000000000000000000000000000000000007d001'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the cap raised and signer set to a test key (storage override), its signature over the sender-bound
    hash passes
  for:
  - what
- id: bound-revert
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: whitelistMint(bytes)()
  args:
  - '0xc163d0e9a5b11b5a094d8997451e821d049313cf8c396f7e4e3d8a1e5e53392f33e0e988f72d88b380c16d3e14654fb77d70bf5bcd401915cc9d862f4a9ea5271c'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x000000000000000000000000000000000000000000000000000000000007d001'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: true
  says: with the same override, another key's signature for the same sender fails the signer comparison
  for:
  - what
- id: bound-other-sender
  call: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  fn: whitelistMint(bytes)()
  args:
  - '0x058072e791036ff14df5afd4b91f66bb47a6fbd9a2b9d9878d131793043329915d0d32ae4320ece33b824f2b8f230ae885f84c7bee811f6fcb6f1321c44da3e11c'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x000000000000000000000000000000000000000000000000000000000007d001'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: true
  says: with the same override, the same voucher sent from another address fails, because the hash names msg.sender
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is not in the code
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812'
  is: 0
  says: the contract's ETH balance is 0 at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9a8bec5b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Catpocalypse''s whitelistMint mints a free NFT when ECDSA recovers msg.sender''s voucher to the fixed
    signer set at declaration (line 2074). Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed third-party:
    minters submit the voucher and lose the mint if the signer''s account takes real code; the signer loses nothing
    and cannot vouch in the minter''s call. No function replaces the signer and the code has no ERC-1271 selectors.
    At the block saleState is WHITELIST_SALE and the 1,666 cap is full; the owner (EOA nonce 13) can raise it with
    editSupply or switch state. The refuter agreed; no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint recovers a msg.sender-bound voucher with ECDSA and requires the fixed signer set at declaration; no setter or ERC-1271 exists, so once the signer takes real code minters lose the mint while the signer loses nothing (unfixed third-party); the cap is full at the block but the live owner can raise it."
  claims: "837b6a7abfdc9185e4da37de207ac3d6319b58959657a8fdac27d004fcd97962"
related: []
---

## What happens

Catpocalypse's whitelist sale mints a free NFT per voucher signed by a fixed key; its 1,666 cap is full, but the owner can raise it. If the signer's account takes real code, vouchers fail and minters lose the mint; they send the call and cannot make it vouch. Warming it changes gas, not the result.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812#code) recovers the voucher with ECDSA and requires the recovered address to equal the signer fixed at deployment.
- The [collection](https://etherscan.io/address/0x9a8bec5b52b1b423010de6cca3a65fd5ec27b812#code) has minted all 1,666 tokens; the whitelist sale is selected and the owner can raise the cap.
- The [signer](https://etherscan.io/address/0x96b79c2fb368b741bf32d118a0d858ff46923639) is an account without code; an EIP-7702 delegation still works, and the voucher hashes its minter, who sends the call.

## Reviewer notes

### Mechanism

Catpocalypse is a verified ERC721A contract with no proxy. whitelistMint (Catpocalypse.sol lines 2101-2112) requires saleState == WHITELIST_SALE, totalSupply() + 1 <= tokenInfo.maxSupply and an unused signature, then hashes msg.sender with a fixed text prefix and recovers the signature with ECDSA.recover, requiring the result to equal the public state variable signer (line 2074, 0x96b79c2fb368b741bf32d118a0d858ff46923639). signer is assigned only in its declaration; no function writes it. On success the signature is marked claimed and one token is minted to msg.sender. Because the voucher hashes msg.sender and mints to msg.sender, the minter sends the call, and whitelistMint makes no call to the signer's address. At block 26,438,999 saleState is 1 (WHITELIST_SALE), tokenInfo is (1, 1666, 0) and totalSupply is 1666, so the cap is full; the owner (0x9024c97f88e81db422ec24490828713c86b37ea3, an EOA with nonce 13) can raise maxSupply with editSupply or change saleState with editState. The code has no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code check for the signer: whitelistMint calls ECDSA.recover only (lines 2108-2109), and neither isValidSignature selector is in the bytecode.
- Ruled out: a setter or upgrade for signer: the verified source of the contract (lines 2055-2154) assigns signer only at its declaration (line 2074); the contract is not a proxy and has no delegatecall.
- Ruled out: a mint without a voucher: mint requires saleState == PUBLIC_SALE (line 2092) and reverts NOT_LIVE at the block; the owner can switch to public sale with editState, which is a different sale, not the voucher path.
- Ruled out: the path closed for good: the whitelist sale is selected and the owner, a live EOA, can raise the 1,666 cap with editSupply.
- Ruled out: a signature another party already acted on (a rated issue): the voucher is checked in the same call that mints one token to the sender; nothing shows a party relying on a signed voucher before the check.
- Ruled out: an EIP-8151 effect with nobody migrating: ECDSA.recover is called with all remaining gas, so no fixed-gas failure starts at activation, and the dossier lists no replay for this address.
- Ruled out: other addresses running this code: the dossier lists one copy, this address alone.
- Ruled out: funds at stake: the contract's ETH balance is 0 at the block, and whitelistMint takes no payment, so nothing is locked.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
