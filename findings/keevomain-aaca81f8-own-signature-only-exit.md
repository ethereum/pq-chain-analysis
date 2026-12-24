---
id: keevomain-aaca81f8-own-signature-only-exit
format: 2
title: Keevo Card holders whose accounts take real code can no longer burn their card
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; the minter sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  name: KeevoMain
  project: keevo
  code: verified
  code_url: https://etherscan.io/address/0xbe5540a8f1b2d4794b22688d211b8fe240750666#code
  proxy_of: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  copies: 1
  upgradeable: 'yes'
  admin: '0x481378e9a19c5ea4bb49936185bf5a19f9056210'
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
  storage: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000be5540a8f1b2d4794b22688d211b8fe240750666'
  says: the proxy runs the KeevoMain implementation at the block
  for:
  - evidence-1
  - what
- id: gate
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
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
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoRoleUpgradeable.sol
  has: 'require(isMinter(_msgSender()), "Ownable: caller is not the minter");'
  says: onlyMinter refuses a sender without the minter role
  line: 44
  for:
  - evidence-2
  - what
- id: recover
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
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
  - justification
  - what
- id: owner-of-card
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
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
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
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
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoMain.sol
  has: (from == address(0) || to == address(0)), "Token is not transferable!"
  says: a card can be minted or burned, not moved between accounts
  lines:
  - 323
  - 326
  for:
  - evidence-3
  - what
- id: one-card
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoMain.sol
  has: require(_clientTokens[_beneficiary] == 0, "User already has token");
  says: an address that has a card cannot get another
  line: 258
  for:
  - notes
- id: disable
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoMain.sol
  has: function toggleTokenActive(uint256 _id) external onlyMinter {
  says: a minter can mark a card disabled without a signature; the card is not burned
  line: 336
  for:
  - notes
- id: upgrade
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoMain.sol
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner() {}
  says: the contract's owner authorises an upgrade
  lines:
  - 222
  - 223
  for:
  - action
- id: add-minter
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoRoleUpgradeable.sol
  has: function addMinter(address _account) public onlyAdmin {
  says: an admin adds minters by a direct call
  line: 67
  for:
  - notes
- id: author
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoMain.sol
  has: '@author Keevo'
  says: the verified source names Keevo as the author
  line: 18
  for:
  - project
- id: is-minter
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xcc414677d48ef79d8fbc72f6191268b398d9f4dd'
  is: 'true'
  says: this account holds the minter role at the block
  for:
  - what
- id: minter-eoa
  code: '0xcc414677d48ef79d8fbc72f6191268b398d9f4dd'
  is: empty
  says: the minter is an account without code
  for:
  - notes
- id: open
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  data: '0x4943a3d90000000000000000000000008d1c6292a7de81418b06820bcb25688ad064c6a1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0xcc414677d48ef79d8fbc72f6191268b398d9f4dd'
  reverts_with: Signature incorrect
  says: a burn sent by the minter passes the role, card and expiry checks and stops only at a wrong signature, so
    the path is open
  for:
  - what
- id: holder-refused
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  data: '0x4943a3d90000000000000000000000008d1c6292a7de81418b06820bcb25688ad064c6a1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8d1c6292a7de81418b06820bcb25688ad064c6a1'
  reverts_with: 'Ownable: caller is not the minter'
  says: the same burn sent by the holder of card 2 is refused because the holder is not a minter
  for:
  - evidence-2
  - justification
  - what
- id: transfer-refused
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: transferFrom(address,address,uint256)
  args:
  - '0x8d1c6292a7de81418b06820bcb25688ad064c6a1'
  - '0x000000000000000000000000000000000000dead'
  - 2
  from: '0x8d1c6292a7de81418b06820bcb25688ad064c6a1'
  reverts_with: Token is not transferable!
  says: the holder of card 2 cannot transfer it by a direct call
  for:
  - evidence-3
  - what
- id: last
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: getLastTokenId()(uint256)
  is: '4'
  says: four cards have been minted
  for:
  - evidence-2
  - what
- id: card1
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xa9e42711f1a4159897c55e17321822937197344f'
  says: card 1 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder1
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa9e42711f1a4159897c55e17321822937197344f'
  is: 'false'
  says: the holder of card 1 is not a minter
  for:
  - evidence-2
  - what
- id: plain1
  code: '0xa9e42711f1a4159897c55e17321822937197344f'
  is: empty
  says: the holder of card 1 has no code
  for:
  - notes
- id: card2
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x8d1c6292a7de81418b06820bcb25688ad064c6a1'
  says: card 2 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder2
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x8d1c6292a7de81418b06820bcb25688ad064c6a1'
  is: 'false'
  says: the holder of card 2 is not a minter
  for:
  - evidence-2
  - what
- id: plain2
  code: '0x8d1c6292a7de81418b06820bcb25688ad064c6a1'
  is: empty
  says: the holder of card 2 has no code
  for:
  - notes
- id: card3
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: ownerOf(uint256)(address)
  args:
  - 3
  is: '0xc8cbcb96e961a647230da232386ab8ddd0bf094a'
  says: card 3 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder3
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xc8cbcb96e961a647230da232386ab8ddd0bf094a'
  is: 'false'
  says: the holder of card 3 is not a minter
  for:
  - evidence-2
  - what
- id: plain3
  code: '0xc8cbcb96e961a647230da232386ab8ddd0bf094a'
  is: empty
  says: the holder of card 3 has no code
  for:
  - notes
- id: card4
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: ownerOf(uint256)(address)
  args:
  - 4
  is: '0x62d849e42bac1ace011344639fa84f528ae7d331'
  says: card 4 exists and this account holds it
  for:
  - evidence-2
  - what
- id: holder4
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x62d849e42bac1ace011344639fa84f528ae7d331'
  is: 'false'
  says: the holder of card 4 is not a minter
  for:
  - evidence-2
  - what
- id: plain4
  code: '0x62d849e42bac1ace011344639fa84f528ae7d331'
  is: empty
  says: the holder of card 4 has no code
  for:
  - notes
- id: owner
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: owner()(address)
  is: '0x481378e9a19c5ea4bb49936185bf5a19f9056210'
  says: this account owns the contract
  for:
  - action
- id: safe
  call: '0x481378e9a19c5ea4bb49936185bf5a19f9056210'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig that needs two signers
  for:
  - action
- id: owner-admin
  call: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x481378e9a19c5ea4bb49936185bf5a19f9056210'
  is: 'true'
  says: the multisig is also an admin that can add minters
  for:
  - notes
- id: no-burn-id
  selector: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  fn: burn(uint256)
  absent: true
  says: there is no burn by token id for a holder to call
  for:
  - what
- id: no1271
  selector: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - what
- id: tx-meta
  tx: '0xff8cd414e52149bda08d85d28a753109db8b1905134db0a873460f381d92701b'
  to: '0xaaca81f86d04bf3fb0aafc2d63cfdd350f908fb4'
  ok: true
  says: the minter's transaction with selector 0xe72c9069, changeTokenMetadata, succeeded
  for:
  - notes
- id: no-fee
  source: '0xbe5540a8f1b2d4794b22688d211b8fe240750666'
  file: contracts/KeevoMain.sol
  lines:
  - 395
  - 420
  has: emit CardBurned(tokenId, approval.owner);
  says: burn only burns the card, clears the holder's entry and emits the event; it pays the minter nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aaca81f8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Keevo Card, a card that cannot be moved: its holder signs the burn, only a minter sends it, and no
    unsigned call burns a card: PQ-16, INFORMATIONAL, liveness, no-vouch. The way out is an upgrade by the 2-of-3
    Safe. The refuter agreed; nothing changed.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Keevo Card, a card that cannot be moved: its holder signs the burn, only a minter sends it, and no unsigned call burns a card: PQ-16, INFORMATIONAL, li"
  claims: "9ead33c7cc5cae5fa3ccfe67258cae846b182b6bf34d3fe9a3e6e8bbab93c141"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if a holder's account takes real code; the minter sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "039283da1bf3913e3731a82de9a48c7f1df5339ffe06ae12197320aa1bcb0e1d"
related: []
---

## What happens

Keevo Cards cannot be transferred. To burn one, a minter submits its holder's ECDSA signature; the minter earns nothing. If the holder's account takes real code, that signature fails and the card stays. The holder is not a minter, so cannot vouch. Burning is open, and four cards exist.

## Evidence

- [burn](https://etherscan.io/address/0xbe5540a8f1b2d4794b22688d211b8fe240750666#code) requires the recovered signer to be the card's holder.
- [onlyMinter](https://etherscan.io/address/0xbe5540a8f1b2d4794b22688d211b8fe240750666#code) refuses a burn sent by an account without the minter role; none of the four holders has it.
- [_beforeTokenTransfer](https://etherscan.io/address/0xbe5540a8f1b2d4794b22688d211b8fe240750666#code) refuses every transfer between two accounts.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy that runs KeevoMain, a non-transferable ERC-721. burn (KeevoMain, lines 395-419, selector 0x4943a3d9) is onlyMinter. It looks up the card of approval.owner, checks the token id and the expiry, recovers the signer of an EIP-712 approval with ECDSAUpgradeable.recover and requires it to equal approval.owner, then burns. It is the one place in the contract that recovers a signature. Under EIP-8151 the recovery returns nothing for a holder with real code, and the library reverts. An EIP-7702 delegation keeps recovering. Under the amended text the holder's code would have to run earlier in the minter's own transaction, which the holder cannot arrange. The holder loses the ability to have the card removed; mint refuses a second card to the same address (line 258), so it cannot be replaced there either. No funds are involved in burn. A minter can still mark the card disabled without a signature (line 336), which hides its metadata but does not burn it. The owner, a 2-of-3 Safe, can upgrade the contract, and as admin can add minters. The minter sends the call and earns nothing: burn only burns the card, clears the holder's entry and emits the event (check no-fee); under the owner's sender ruling the minter is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call for the same act: the contract has no burn a holder can call, transfers revert, and approvals are disabled.
- Ruled out: a holder sending the burn itself: none of the four holders has the minter role at the block. An admin could give one the role; that holder could then send the call and vouch in it.
- Ruled out: other signed functions: selector 0x4943a3d9 is burn itself; 0xd0def521 (mint) and 0xe72c9069 (changeTokenMetadata) take no signature and need the minter role.
- Ruled out: an ERC-1271 path: both isValidSignature selectors are absent from the implementation.
- Ruled out: a closed path: a burn simulated from the minter passes every guard and stops only at the deliberately wrong signature. No burn has happened: ids 1 to 4 all still have an owner.
- Ruled out: a fixed gas amount: the library uses the plain ecrecover built-in, which sets none.
- Ruled out: a signature relied on earlier and checked later: the approval is checked in the call that burns, and nothing shows a party acting on it before.
- Sender ruling: a minter sends burn and earns nothing (check no-fee); none of the four holders has the minter role, so a holder cannot send it and vouch.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the minter sends and earns nothing; stays no-vouch.
