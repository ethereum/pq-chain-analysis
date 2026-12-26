---
id: keevomain-eea1ffc1-own-signature-only-exit
format: 2
title: Keevo test cards cannot be burned once the holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A minter sends the burn and earns nothing, so a holder whose account has real code cannot vouch in it.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  name: KeevoMain
  project: keevo
  code: verified
  code_url: https://etherscan.io/address/0x11825a0137ca827f22268003540736a86a1670ab#code
  proxy_of: '0x11825a0137ca827f22268003540736a86a1670ab'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa373869061be87bf62da8c8b18908ae00c81d4b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Upgrade the contract so holders can burn their own card by a direct call, before their accounts take real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000011825a0137ca827f22268003540736a86a1670ab'
  says: the proxy runs the KeevoMain implementation at the block
  for:
  - evidence-1
  - what
- id: name
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: name()(string)
  is: Keevo Card Test
  says: the contract calls itself Keevo Card Test
  for:
  - what
- id: gate
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: function burn(BurnTokenApproval memory approval, uint8 v, bytes32 r, bytes32 s) external onlyMinter
  says: burn carries the onlyMinter guard
  lines:
  - 395
  - 398
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter-guard
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoRoleUpgradeable.sol
  has: 'require(isMinter(_msgSender()), "Ownable: caller is not the minter");'
  says: onlyMinter refuses a sender without the minter role
  line: 44
  for:
  - evidence-2
  - what
- id: recover
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == approval.owner, "Signature incorrect");
    _burn(tokenId);
  says: burn requires the recovered signer to be the card's owner named in the approval
  lines:
  - 413
  - 416
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: owner-of-card
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: uint256 tokenId = _clientTokens[approval.owner]; require(tokenId != 0, "User has no token");
  says: the approval's owner must be the account that holds the card
  lines:
  - 399
  - 400
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the library recovers with the ecrecover precompile and rejects an empty answer
  lines:
  - 139
  - 140
  for:
  - evidence-1
  - justification
  - what
- id: no-transfer
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: (from == address(0) || to == address(0)), "Token is not transferable!"
  says: a card can be minted or burned, not moved between accounts
  lines:
  - 323
  - 326
  for:
  - what
- id: one-card
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: require(_clientTokens[_beneficiary] == 0, "User already has token");
  says: an address that has a card cannot get another
  line: 258
  for:
  - notes
- id: disable
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: function toggleTokenActive(uint256 _id) external onlyMinter {
  says: a minter can mark a card disabled without a signature; the card is not burned
  line: 336
  for:
  - notes
- id: upgrade
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner() {}
  says: the contract's owner authorises an upgrade
  lines:
  - 222
  - 223
  for:
  - action
- id: add-minter
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoRoleUpgradeable.sol
  has: function addMinter(address _account) public onlyAdmin {
  says: an admin adds minters by a direct call
  line: 67
  for:
  - notes
- id: author
  source: '0x11825a0137ca827f22268003540736a86a1670ab'
  file: contracts/KeevoMain.sol
  has: '@author Keevo'
  says: the verified source names Keevo as the author
  line: 18
  for:
  - project
- id: is-minter
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xbd48eb52bdac994ec1daa92c0aace3043a4a63ce'
  is: 'true'
  says: this account holds the minter role at the block
  for:
  - what
- id: minter-eoa
  code: '0xbd48eb52bdac994ec1daa92c0aace3043a4a63ce'
  is: empty
  says: the minter is an account without code
  for:
  - notes
- id: open
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  data: '0x4943a3d9000000000000000000000000d53c638742f194b3449a1f4c50209ba91d876131000000000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0xbd48eb52bdac994ec1daa92c0aace3043a4a63ce'
  reverts_with: Signature incorrect
  says: 'burning is open: a burn of card 13 sent by the minter passes the other checks and stops only at a wrong
    signature'
  for:
  - what
- id: holder-refused
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  data: '0x4943a3d9000000000000000000000000d53c638742f194b3449a1f4c50209ba91d876131000000000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd53c638742f194b3449a1f4c50209ba91d876131'
  reverts_with: 'Ownable: caller is not the minter'
  says: the same burn sent by the holder of card 13 is refused because the holder is not a minter
  for:
  - evidence-2
  - justification
  - what
- id: transfer-refused
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: transferFrom(address,address,uint256)
  args:
  - '0xd53c638742f194b3449a1f4c50209ba91d876131'
  - '0x000000000000000000000000000000000000dead'
  - 13
  from: '0xd53c638742f194b3449a1f4c50209ba91d876131'
  reverts_with: Token is not transferable!
  says: the holder of card 13 cannot transfer it by a direct call
  for:
  - what
- id: burn-tx
  tx: '0xafb4c647613b7b55d3f7850ff07e295fbdd35c97d79ffd3c7ae9f0727f257510'
  to: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  ok: true
  says: a burn of card 10 with its holder's signature succeeded
  for:
  - evidence-3
  - what
- id: impl-then
  storage: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  at: 26255962
  is: '0x00000000000000000000000011825a0137ca827f22268003540736a86a1670ab'
  says: the proxy ran the same implementation one block before that burn
  for:
  - evidence-3
- id: card10-before
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 10
  at: 26255962
  is: '0xd53c638742f194b3449a1f4c50209ba91d876131'
  says: one block before that burn, the account named in it held card 10
  for:
  - evidence-3
- id: card10-gone
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 10
  reverts_with: 'ERC721: invalid token ID'
  says: card 10 no longer exists
  for:
  - evidence-2
  - evidence-3
  - what
- id: real-by-holder
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  data: '0x4943a3d9000000000000000000000000d53c638742f194b3449a1f4c50209ba91d876131000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000006adc5fb3000000000000000000000000000000000000000000000000000000000000001c695625fc2751a9d803b41e5347057d0414c2a15d2f7af5b625419b6e133bab042d374814c323a99b0cd565e37eb66626999866e30ec3b2ab9a7165e8398cee82'
  at: 26255962
  from: '0xd53c638742f194b3449a1f4c50209ba91d876131'
  reverts_with: 'Ownable: caller is not the minter'
  says: the same call data with the same valid signature, sent by the holder one block earlier, is refused
  for:
  - justification
  - what
- id: last
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: getLastTokenId()(uint256)
  is: '13'
  says: the last card id is 13
  for:
  - evidence-2
  - what
- id: gone1
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts_with: 'ERC721: invalid token ID'
  says: card 1 does not exist at the block
  for:
  - evidence-2
  - what
- id: card2
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0xcd2c4c039fcc080056d48183d14ade46841993b9'
  says: card 2 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder2
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xcd2c4c039fcc080056d48183d14ade46841993b9'
  is: 'false'
  says: the holder of card 2 is not a minter
  for:
  - evidence-2
  - what
- id: plain2
  code: '0xcd2c4c039fcc080056d48183d14ade46841993b9'
  is: empty
  says: the holder of card 2 has no code
  for:
  - notes
- id: gone3
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 3
  reverts_with: 'ERC721: invalid token ID'
  says: card 3 does not exist at the block
  for:
  - evidence-2
  - what
- id: gone4
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 4
  reverts_with: 'ERC721: invalid token ID'
  says: card 4 does not exist at the block
  for:
  - evidence-2
  - what
- id: gone5
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 5
  reverts_with: 'ERC721: invalid token ID'
  says: card 5 does not exist at the block
  for:
  - evidence-2
  - what
- id: gone6
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 6
  reverts_with: 'ERC721: invalid token ID'
  says: card 6 does not exist at the block
  for:
  - evidence-2
  - what
- id: gone7
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 7
  reverts_with: 'ERC721: invalid token ID'
  says: card 7 does not exist at the block
  for:
  - evidence-2
  - what
- id: gone8
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 8
  reverts_with: 'ERC721: invalid token ID'
  says: card 8 does not exist at the block
  for:
  - evidence-2
  - what
- id: card9
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 9
  is: '0xa98fdd04df9488c16597bb7129efe1fbe92c8c6a'
  says: card 9 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder9
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa98fdd04df9488c16597bb7129efe1fbe92c8c6a'
  is: 'false'
  says: the holder of card 9 is not a minter
  for:
  - evidence-2
  - what
- id: plain9
  code: '0xa98fdd04df9488c16597bb7129efe1fbe92c8c6a'
  is: empty
  says: the holder of card 9 has no code
  for:
  - notes
- id: card11
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 11
  is: '0x9602d67ffaf4c891e710b76b5b343a978d17f4db'
  says: card 11 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder11
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9602d67ffaf4c891e710b76b5b343a978d17f4db'
  is: 'false'
  says: the holder of card 11 is not a minter
  for:
  - evidence-2
  - what
- id: plain11
  code: '0x9602d67ffaf4c891e710b76b5b343a978d17f4db'
  is: empty
  says: the holder of card 11 has no code
  for:
  - notes
- id: card12
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 12
  is: '0x2ad38cd72eb25c43c77b68a08afe9a8db3322035'
  says: card 12 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder12
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x2ad38cd72eb25c43c77b68a08afe9a8db3322035'
  is: 'false'
  says: the holder of card 12 is not a minter
  for:
  - evidence-2
  - what
- id: plain12
  code: '0x2ad38cd72eb25c43c77b68a08afe9a8db3322035'
  is: empty
  says: the holder of card 12 has no code
  for:
  - notes
- id: card13
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: ownerOf(uint256)(address)
  args:
  - 13
  is: '0xd53c638742f194b3449a1f4c50209ba91d876131'
  says: card 13 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder13
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd53c638742f194b3449a1f4c50209ba91d876131'
  is: 'false'
  says: the holder of card 13 is not a minter
  for:
  - evidence-2
  - what
- id: plain13
  code: '0xd53c638742f194b3449a1f4c50209ba91d876131'
  is: empty
  says: the holder of card 13 has no code
  for:
  - notes
- id: owner
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: owner()(address)
  is: '0xa373869061be87bf62da8c8b18908ae00c81d4b2'
  says: this account owns the contract
  for:
  - action
- id: safe
  call: '0xa373869061be87bf62da8c8b18908ae00c81d4b2'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig that needs two signers
  for:
  - action
- id: owner-admin
  call: '0xeea1ffc1d939cbfb2a09672039aa081e71a957be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa373869061be87bf62da8c8b18908ae00c81d4b2'
  is: 'true'
  says: the multisig is also an admin that can add minters
  for:
  - notes
- id: no-burn-id
  selector: '0x11825a0137ca827f22268003540736a86a1670ab'
  fn: burn(uint256)
  absent: true
  says: there is no burn by token id for a holder to call
  for:
  - what
- id: no1271
  selector: '0x11825a0137ca827f22268003540736a86a1670ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x11825a0137ca827f22268003540736a86a1670ab'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eea1ffc1, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Keevo Card Test, a row the lead asked for: the holder signs the burn, only a minter sends it, and
    no unsigned call burns a card: PQ-16, INFORMATIONAL, liveness, no-vouch. The card cites a real signed burn,
    which reverts when its holder sends it. The way out is an upgrade by the 2-of-3 Safe. The refuter agreed; nothing
    changed.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Keevo Card Test, a row the lead asked for: the holder signs the burn, only a minter sends it, and no unsigned call burns a card: PQ-16, INFORMATIONAL,"
  claims: "d9ed5c8595c3f6489c2b9beadc59939fed3f92980d3aa021abd692e4ee3eee26"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A minter sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "c4d6eb9a13ab36d0fc395c1b6080331e735f361ccc3c3bd454e61998102f70f6"
related: []
---

## What happens

Keevo Card Test cards cannot be transferred. To burn one, a minter submits its holder's ECDSA signature and is paid nothing. A holder whose account takes real code cannot vouch in that call, so the card stays. Burning is open, and five cards exist.

## Evidence

- [burn](https://etherscan.io/address/0x11825a0137ca827f22268003540736a86a1670ab#code) requires the recovered signer to be the card's holder.
- [onlyMinter](https://etherscan.io/address/0x11825a0137ca827f22268003540736a86a1670ab#code) refuses a burn sent by an account without the minter role; none of the five holders has it.
- [A burn of card 10](https://etherscan.io/tx/0xafb4c647613b7b55d3f7850ff07e295fbdd35c97d79ffd3c7ae9f0727f257510) succeeded with its holder's signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy named Keevo Card Test that runs KeevoMain, a non-transferable ERC-721. burn (KeevoMain, lines 395-419, selector 0x4943a3d9) is onlyMinter. It looks up the card of approval.owner, checks the token id and the expiry, recovers the signer of an EIP-712 approval with ECDSAUpgradeable.recover and requires it to equal approval.owner, then burns. It is the one place in the contract that recovers a signature. Under EIP-8151 the recovery returns nothing for a holder with real code, and the library reverts. An EIP-7702 delegation keeps recovering. Only a minter can send burn, which deletes the card and pays nobody, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The holder loses the ability to have the card removed; mint refuses a second card to an address that has one (line 258), so it cannot be replaced there either. No funds are involved in burn. A minter can still mark the card disabled without a signature (line 336), which hides its metadata but does not burn it. The owner, a Safe that needs two signatures, can upgrade the contract, and as admin can add minters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call for the same act: the contract has no burn a holder can call, transfers revert, and approvals are disabled.
- Ruled out: a holder sending the burn itself: none of the five holders has the minter role at the block, and the call data of the real burn, sent by the holder one block earlier, is refused. An admin could give a holder the role; that holder could then send the call and vouch in it.
- Ruled out: other signed functions: mint and changeTokenMetadata take no signature and need the minter role.
- Ruled out: an ERC-1271 path: both isValidSignature selectors are absent from the implementation.
- Ruled out: a closed path: a burn simulated from the minter passes every guard and stops only at the deliberately wrong signature; card 10 was burned in a real transaction.
- Ruled out: an address not in use: it is a test deployment by its name, but it has its own state, five cards, a live minter and a real burn.
- Ruled out: a fixed gas amount: the library uses the plain ecrecover built-in, which sets none.
- Ruled out: a signature relied on earlier and checked later: the approval is checked in the call that burns, and nothing shows a party acting on it before.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: a minter sends the call and earns nothing, so it stays no-vouch.
