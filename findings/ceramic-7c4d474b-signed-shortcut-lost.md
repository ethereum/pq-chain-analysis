---
id: ceramic-7c4d474b-signed-shortcut-lost
format: 2
title: Private-sale vouchers stop if the owner takes real code; direct mint stays
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed private-sale vouchers are lost; the same owner can still mint the same tokens
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  name: Ceramic
  code: verified
  code_url: https://etherscan.io/address/0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x019dcf8781f46cb0880e3ee68e1aad165827fa04'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 52
impact: liveness
action: Mint with reserveCeramics directly instead of signing private-sale vouchers once the owner account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: address signatory = ecrecover(digest, v, r, s);
  says: the private-sale mint recovers the voucher's signer with ecrecover
  line: 139
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: require(signatory == owner(), "Invalid signatory");
  says: and accepts only the stored owner
  line: 141
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: require(privateSaleIsActive, "Privte sale is not active.");
  says: the private sale must be switched on
  line: 129
  for:
  - what
- id: cap
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: require(totalSupply().add(num) <= MAX_CERAMIC_SUPPLY
  says: the private-sale mint is capped by the supply
  line: 133
  for:
  - notes
- id: mint-id
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: _safeMint(msg.sender, totalSupply());
  says: the private-sale mint uses totalSupply as the token id
  line: 144
  for:
  - what
- id: reserve
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: function reserveCeramics(address _to, uint256 _numberOfTokens) external onlyOwner {
  says: reserveCeramics mints to any recipient on the owner's own call
  line: 88
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reserve-id
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: _safeMint(_to, totalSupply());
  says: and uses totalSupply as the token id, like the voucher mint
  line: 92
  for:
  - evidence-2
  - what
- id: public
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: function mintCeramics(uint256 _numberOfTokens) external payable {
  says: the public sale mint needs no signature
  line: 114
  for:
  - notes
- id: public-id
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ceramic.sol
  has: _safeMint(msg.sender, totalSupply());
  says: and uses totalSupply as the token id too
  line: 121
  for:
  - notes
- id: onlyowner
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ownable.sol
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller with the stored owner
  line: 43
  for:
  - action
  - evidence-2
- id: transfer
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/Ownable.sol
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the key to a new account
  lines:
  - 63
  - 67
  for:
  - action
  - evidence-3
- id: burn
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/ERC721Burnable.sol
  has: 'require(_msgSender() == owner() || _isApprovedOrOwner(_msgSender(), tokenId), "ERC721Burnable: caller is
    not owner nor approved");'
  says: a token's owner or the contract owner can burn a token
  line: 22
  for:
  - what
- id: exists
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/ERC721.sol
  has: 'require(!_exists(tokenId), "ERC721: token already minted");'
  says: a mint reverts when its token id already exists
  line: 335
  for:
  - what
- id: total-fn
  source: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  file: contracts/ERC721.sol
  has: return _tokenOwners.length();
  says: totalSupply is the number of tokens in the map
  line: 174
  for:
  - notes
- id: owner
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: owner()(address)
  is: '0x019dcf8781f46cb0880e3ee68e1aad165827fa04'
  says: the key a voucher must match is 0x019d... at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0x019dcf8781f46cb0880e3ee68e1aad165827fa04'
  is: empty
  says: the owner account has no code, so its signatures recover today
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x019dcf8781f46cb0880e3ee68e1aad165827fa04'
  is: 127
  says: the owner is a live account that has sent transactions
  for:
  - evidence-3
- id: owner-slot
  storage: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000019dcf8781f46cb0880e3ee68e1aad165827fa04'
  says: the owner key lives in storage slot 0 of the contract
  for:
  - notes
- id: sale-off
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: privateSaleIsActive()(bool)
  is: false
  says: the private sale is off at the block
  for:
  - what
- id: sale-on
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: saleIsActive()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - notes
- id: supply
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: totalSupply()(uint256)
  is: 4999
  says: 4,999 tokens exist at the block
  for:
  - what
- id: max-supply
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: MAX_CERAMIC_SUPPLY()(uint256)
  is: 5000
  says: the cap is 5,000 and the code has no setter for it
  for:
  - notes
- id: token-exists
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: ownerOf(uint256)(address)
  args:
  - 4999
  is: '0x909bc6d673c597e0485c15ca7ab99b678052a9b7'
  says: token 4,999 exists, the id the next mint targets
  for:
  - what
- id: reserve-reverts
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: reserveCeramics(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x019dcf8781f46cb0880e3ee68e1aad165827fa04'
  reverts_with: 'ERC721: token already minted'
  says: the owner's direct mint reverts on the existing token id at the block
  for:
  - evidence-2
  - what
- id: burn-ok
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: burn(uint256)()
  args:
  - 4998
  from: '0x019dcf8781f46cb0880e3ee68e1aad165827fa04'
  is: []
  says: the contract owner can burn a token, which lowers the supply
  for:
  - what
- id: voucher-refused
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: mintCeramicsInPrivateSale(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - 1
  - 2000000000
  - 27
  - '0xa05083d7d3359dac1b0adbe673708be89e044e9347acabcd35385cf1eb6e254e'
  - '0x662961d56638a800ee3d66ebaeaf781a627b0a82cbf110f29c7c3a81a690dc68'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000000101'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signatory
  says: with the private sale on, a voucher from another key is refused as the wrong signer
  for:
  - evidence-1
- id: voucher-blocked
  call: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: mintCeramicsInPrivateSale(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - 1
  - 2000000000
  - 27
  - '0xa05083d7d3359dac1b0adbe673708be89e044e9347acabcd35385cf1eb6e254e'
  - '0x662961d56638a800ee3d66ebaeaf781a627b0a82cbf110f29c7c3a81a690dc68'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000000101'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'ERC721: token already minted'
  says: with the owner slot set to the signer the voucher passes and the mint reverts on the token id
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code either
  for:
  - notes
- id: gas
  bytecode: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call is given all gas, not a fixed amount
  for:
  - notes
- id: no-proxy
  storage: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no upgrade replaces the code
  for:
  - notes
- id: holds
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: past-mint
  tx: '0x5e79e9752b14d9c8a89679ceb0a48b64e8fbdcd68a542567cf317975ae9ee406'
  to: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  ok: true
  says: a 2022 private-sale mint of this contract succeeded with the owner's signature
  for:
  - notes
- id: sel-private
  selector: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: mintCeramicsInPrivateSale(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the private-sale mint
  for:
  - notes
- id: sel-reserve
  selector: '0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f'
  fn: reserveCeramics(address,uint256)
  says: the running code has the owner's direct mint
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c4d474b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Ceramic (verified, 12,450 bytes): the only recovery is mintCeramicsInPrivateSale, compared with
    owner(), a code-less account (nonce 127) that transferOwnership replaces; but the owner''s signed act has a
    direct twin it can call once its account has real code (reserveCeramics, onlyOwner, mints the same way) and
    users keep a paid signature-free mint, so the row moves from PQ-17 to PQ-19, INFORMATIONAL, impact liveness.
    At the block every mint reverts because supply is 4,999 of 5,000 and one id was burned; the path is dormant,
    not closed: the owner can reopen the private sale with setPrivateSaleState and burn a token to free an id. Fix:
    tell the owner to mint with reserveCeramics directly after migrating. The refuter agreed and showed the burn
    that frees the next id.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the source lines for the voucher recovery and the owner comparison, the onlyOwner reserveCeramics direct twin and the signature-free public mint, the owner and its empty code, the sale flags, the supply and the burned id, the mint reverts and the state-override probe that shows a burn frees the next id, both ERC-1271 selectors absent and the all-gas recovery. PQ-19 INFORMATIONAL follows: the voucher is lost by the owner's own migration and the direct mint stays."
  claims: "7e2bad9ad1d3b2be2739dd9e15e42df6425a090eda4cb6ed1d3146ccf462e1d7"
related: []
---

## What happens

A private-sale mint needs the owner's ECDSA voucher. If that account takes real code, vouchers stop; an EIP-7702 delegation still works. The private sale is off, and the mint behind both the voucher and reserveCeramics reverts on a token id that already exists until a burn frees it.

## Evidence

- [mintCeramicsInPrivateSale](https://etherscan.io/address/0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f#code) recovers the voucher's signer with ecrecover and accepts only the stored owner.
- [reserveCeramics](https://etherscan.io/address/0x7c4d474bb7c274dde68c0e6e82bdfd81a2f8fa9f#code) mints the same tokens to any recipient on the owner's own call, with no signature; at the block it reverts on the same token id.
- The [owner](https://etherscan.io/address/0x019dcf8781f46cb0880e3ee68e1aad165827fa04) has no code at the block, has sent 127 transactions, and can hand the key over with transferOwnership.

## Reviewer notes

### Mechanism

mintCeramicsInPrivateSale (Ceramic.sol 128-150) requires the private sale on (129), builds an EIP-712 digest over (user, num, deadline) (136-138), recovers the signer with ecrecover (139), requires it to equal owner() (141) and mints num tokens to the caller (143-145). owner() is _owner in storage slot 0 (Ownable.sol 19, 35-37), written by transferOwnership (63-67); at the block it is 0x019d... with no code and nonce 127. reserveCeramics (88-94) mints to any recipient on an onlyOwner call, and mintCeramics (114-123) mints to any caller with no signature; onlyOwner is Ownable.sol 43. All three mint functions use _safeMint(to, totalSupply()) as the token id (92, 121, 144); totalSupply() is _tokenOwners.length() (ERC721.sol 174) and _mint refuses an existing id (335). At the block totalSupply() is 4,999 and token 4,999 exists, so reserveCeramics from the owner reverts "ERC721: token already minted"; with the sale on and the owner slot set to the signing key, a valid voucher passes the signatory check and reverts at the same mint. The path is not closed for good: burn (ERC721Burnable.sol 20-22) lets a token's owner or the contract owner destroy a token, lowering totalSupply so the next mint targets a freed id.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner whose account has real code: neither isValidSignature selector is in the runtime code, and the check is ecrecover(...) == owner().
- Ruled out: PQ-17 instead of PQ-19: the owner keeps the mint by a direct call (reserveCeramics, onlyOwner) and users keep a paid mint with no signature (mintCeramics).
- Ruled out: the owner unset or already an account with real code: owner() is 0x019d... at the block, its code is empty and its nonce 127.
- Ruled out: the path closed for good: every mint reverts on the existing token id, but burn is open to a token's owner and the contract owner, and a burn lowers totalSupply so the next mint targets a freed id.
- Ruled out: a direct mint that works at the block: reserveCeramics reverts on the same token id, so the card states the dormancy.
- Ruled out: the supply cap as the reason no mint works: the supply is 4,999 against a cap of 5,000, so the block is the token-id collision, not the cap.
- Ruled out: a fixed gas amount: the inline ecrecover is given GAS (6020604051602081039080840390855afa), so this is not a gas finding.
- Ruled out: another party's signature re-checked later: the voucher is checked in the call that uses it.
- Ruled out: an upgrade: the EIP-1967 implementation slot is empty and the contract runs its own code.
- Ruled out: a replay: the dossier's scan lists no replay for this address; the 2022 private-sale mint 0x5e79... is past use only.
- Ruled out: value: the contract holds no ETH at the block, so no user's funds are at risk.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
