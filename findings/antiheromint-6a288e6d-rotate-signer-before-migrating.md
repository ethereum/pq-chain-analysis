---
id: antiheromint-6a288e6d-rotate-signer-before-migrating
format: 2
title: AntiHero signed mints stop if the owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner account takes real code; the owner can hand ownership to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  name: AntiHeroMint
  code: verified
  code_url: https://etherscan.io/address/0x52c23493d1bef71860b415d811c7be5d4b752913#code
  proxy_of: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  copies: 1
  upgradeable: 'yes'
  admin: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to the key that will sign mint approvals before giving the owner account real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  file: contracts/AntiHeroMint.sol
  line: 110
  has: return hash.toEthSignedMessageHash().recover(signature) == owner();
  says: the signature is recovered with ECDSA and must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: wlsig
  source: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  file: contracts/AntiHeroMint.sol
  lines:
  - 183
  - 189
  has: verifyOwnerSignature( keccak256(abi.encode(msg.sender)), _whitelistSignature )
  says: whitelistMint needs the owner's signature over the buyer's address
  for:
  - evidence-1
  - what
- id: mpsig
  source: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  file: contracts/AntiHeroMint.sol
  lines:
  - 225
  - 231
  has: verifyOwnerSignature( keccak256(abi.encode(_quantity, _totalMintPasses, msg.sender)), _signature )
  says: mintPassMint needs the owner's signature over quantity, pass total and buyer
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: owner
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: owner()(address)
  is: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
  says: the owner, whose key signs mint approvals
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: mp-on
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: mintPassSaleActive()(bool)
  is: true
  says: the mint-pass sale is on
  for:
  - what
- id: wl-on
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: whitelistSaleActive()(bool)
  is: true
  says: the whitelist sale is on
  for:
  - what
- id: pub-off
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: publicMintActive()(bool)
  is: false
  says: the public sale, which needs no signature, is off
  for:
  - notes
- id: mp-cap
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: MINT_PASS_SUPPLY()(uint256)
  is: 4810
  says: the mint-pass cap is 4,810
  for:
  - what
- id: mp-used
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: mintPassSupply()(uint256)
  is: 3263
  says: 3,263 mint passes are used, so 1,547 are left
  for:
  - what
- id: wl-cap
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: WL_SUPPLY()(uint256)
  is: 510
  says: the whitelist cap is 510
  for:
  - what
- id: wl-used
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: wlMintSupply()(uint256)
  is: 509
  says: 509 whitelist mints are used, so 1 is left
  for:
  - what
- id: minted
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: tokenSupply()(uint256)
  is: 4080
  says: 4,080 tokens are minted
  for:
  - notes
- id: max
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: MAX_ANTIHEROES()(uint256)
  is: 6666
  says: the total cap is 6,666 tokens
  for:
  - notes
- id: onlyowner
  source: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  file: OwnableUpgradeable.sol
  line: 48
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions check the caller, not a signature
  for:
  - action
- id: rotate
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
  is: []
  says: the owner's call to transfer ownership, and so the signer, succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's call to transfer ownership reverts
  for:
  - evidence-2
  - justification
  - what
- id: setsale
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: setMintPassSaleActive(bool)()
  args:
  - false
  from: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
  is: []
  says: the owner's call to switch the mint-pass sale succeeds
  for:
  - evidence-2
- id: setsale-other
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: setMintPassSaleActive(bool)()
  args:
  - false
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's call to switch the mint-pass sale reverts
  for:
  - evidence-2
- id: impl
  storage: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  says: the proxy runs the AntiHeroMint code at 0x52c23493
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: erc1155
  call: '0x144d5d015119f76a87d9eea060147f457b76f1d5'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  - 0
  is: 0
  says: the address holds none of the ERC-1155 token 0 it was sent
  for:
  - notes
- id: withdraw
  source: '0x52c23493d1bef71860b415d811c7be5d4b752913'
  file: contracts/AntiHeroMint.sol
  lines:
  - 100
  - 103
  has: payable(msg.sender).transfer(balance);
  says: withdraw pays the owner with a 2,300-gas transfer
  for:
  - notes
- id: upgrade
  call: '0x6a288e6d3f40ba0e019b61488f4ece5cae5fd13d'
  fn: upgradeTo(address)()
  args:
  - '0x52c23493d1bef71860b415d811c7be5d4b752913'
  from: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
  is: []
  says: the owner's direct call to upgrade the code succeeds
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
- who: r-6a288e6d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: live, both signed sales check owner()''s ECDSA signature and the owner has no direct
    mint for one buyer (PQ-17, not PQ-19); the owner can transfer ownership or upgrade; the 2,300-gas withdraw is
    not the only exit. INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint/mintPassMint (AntiHeroMint.sol:183-231) need owner()'s ECDSA signature (l.110); both sales on with caps left; owner's transferOwnership succeeds, others' revert"
  claims: "7e943bb81192c968f6daab628edebf5713772296c33714d536ab80a87806dcc3"
related: []
---

## What happens

This NFT sale mints whitelist and mint-pass tokens only with an approval the owner key signs, checked by ECDSA alone. Both signed sales are on, with 1,547 mint passes and 1 whitelist mint left. If the owner account takes real code they stop until it moves ownership to another key.

## Evidence

- [whitelistMint and mintPassMint](https://etherscan.io/address/0x52c23493d1bef71860b415d811c7be5d4b752913#code) require a signature that recovers by ECDSA to owner(); the code has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7) is an account without code; it can transfer ownership and switch the sales, another account cannot.

## Reviewer notes

### Mechanism

The proxy runs AntiHeroMint at 0x52c23493. verifyOwnerSignature (line 110) recovers the signature with OpenZeppelin ECDSA over the eth-signed hash and compares it with owner(). whitelistMint (line 185) signs the buyer's address and mintPassMint (line 227) the quantity, pass total and buyer. Guards at the block: mintPassSaleActive and whitelistSaleActive true, publicMintActive false; mint passes 3,263 of 4,810 used, whitelist 509 of 510, 4,080 of 6,666 tokens minted. The owner sets the flags and caps (setMintPassSaleActive, setWhitelistSaleActive, updateSupply, all onlyOwner). onlyOwner compares msg.sender with owner(), so transferOwnership replaces the signer by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the implementation code.
- Ruled out: a direct call for the same act: no owner function mints for a buyer; the owner only sets flags, caps and ownership.
- Ruled out: funds locked: the address holds 0 ETH and 0 of the one ERC-1155 it was sent; withdraw pays the owner by a 2,300-gas transfer, but the owner can upgrade the code by a direct call.
- Ruled out: an implementation not in use: the proxy's EIP-1967 slot points at 0x52c23493 and 4,080 tokens are minted through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
