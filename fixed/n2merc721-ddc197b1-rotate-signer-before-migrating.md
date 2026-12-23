---
id: n2merc721-ddc197b1-rotate-signer-before-migrating
format: 2
title: NFT collection owner must hand over ownership before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale passes signed by the owner stop working once the owner's account takes real code; ownership
  can move first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddc197b1ee3e11d14a3c62489266ea1d5a07862f'
  name: N2MERC721
  code: verified
  code_url: https://etherscan.io/address/0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657#code
  proxy_of: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  copies: 1
  admin: '0x58a8c4ce5d252e8f02b254dcc9967f9d8380496e'
value:
  usd: 180
  basis: held
activity: {}
impact: liveness
action: Transfer the collection's ownership token to a key that keeps signing before moving the owner account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  file: contracts/N2MTokenCommon.sol
  line: 474
  has: address signer = ECDSAUpgradeable.recover(
  says: mintPresale recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  file: contracts/N2MTokenCommon.sol
  line: 492
  has: if (signer != N2M_PRESALE_SIGNER && signer != owner()) revert SignatureMismatch();
  says: the signer must be the platform key or the owner
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  file: contracts/N2MCommonStorage.sol
  line: 85
  has: address internal constant N2M_PRESALE_SIGNER = address(0xC0ffee06CE3D6689305035601a055A96acd619c6);
  says: the platform signer is a constant
  for:
  - what
- id: owner-fn
  source: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  file: contracts/N2MCommonStorage.sol
  line: 137
  has: try IN2MCrossFactory(_factory).ownerOf(uint256(uint160(address(this)))) returns (address ownerOf) {
  says: the owner is whoever holds this collection's token in the factory
  for:
  - action
  - justification
- id: owner
  call: '0x2269bceb3f4e0aa53d2fc43b1b7c5c5d13b119a5'
  fn: ownerOf(uint256)(address)
  args:
  - '1266004218677218132709856118876410651418431030831'
  is: '0x58A8c4cE5d252E8F02b254dCC9967F9d8380496e'
  says: the factory names the collection's owner
  for:
  - action
  - what
- id: erc721
  call: '0x2269bceb3f4e0aa53d2fc43b1b7c5c5d13b119a5'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: 'true'
  says: the ownership token is an ERC-721, so it can be transferred
  for:
  - action
  - justification
- id: owner-code
  code: '0x58a8c4ce5d252e8f02b254dcc9967f9d8380496e'
  is: delegation
  says: the owner account holds an EIP-7702 delegation, not real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ddc197b1-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The address is an EIP-1167 clone of N2MERC721. mintPresale (N2MTokenCommon, lines 455-492) recovers
    an EIP-191 signature over the mint terms with ECDSA and reverts unless the signer is the constant N2M_PRESALE_SIGNER
    or owner(). owner() (N2MCommonStorage, lines 136-140) is the holder of this collection''s token in the factory''s
    ERC-721 ''NFTs2Me Owners'', so a transfer of that token replaces the owner key. At the block the owner is an
    account with an EIP-7702 delegation, the sale phase is PUBLIC (presale is refused only when CLOSED), 2 of 100
    tokens are minted and the clone holds 0.1 ETH. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter
    agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 474-492 recover an ECDSA signer and accept only the constant platform key or owner(), and owner() is the holder of the collection's token in the factory, a transferable ERC-721; the owner holds an EIP-7702 delegation at the block. The break needs the owner to migrate, so INFORMATIONAL PQ-17 with liveness impact and a transfer-first action is as the rules require."
  claims: "1ea15a7cb1e8cd1bc6a23f15aaab222875e69ea1d0a31f114c24d041ae9ced77"
related: []
---

## What happens

This NFT collection lets buyers mint in a presale with a pass signed by the collection's owner or a fixed platform key, recovered with ECDSA. If the owner moves its account to real code, its passes stop counting; an EIP-7702 delegation, which the owner uses today, keeps working.

## Evidence

- [mintPresale](https://etherscan.io/address/0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657#code) recovers the signer and accepts only the platform key or owner().

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of N2MERC721. mintPresale (N2MTokenCommon, lines 455-492) recovers an EIP-191 signature over the mint terms with ECDSA and reverts unless the signer is the constant N2M_PRESALE_SIGNER or owner(). owner() (N2MCommonStorage, lines 136-140) is the holder of this collection's token in the factory's ERC-721 'NFTs2Me Owners', so a transfer of that token replaces the owner key. At the block the owner is an account with an EIP-7702 delegation, the sale phase is PUBLIC (presale is refused only when CLOSED), 2 of 100 tokens are minted and the clone holds 0.1 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mintPresale has none (lines 474-492).
- Ruled out: fixed gas: the recovery is OpenZeppelin ECDSA with Solidity's ecrecover, which forwards all gas.
- Ruled out: the constant platform signer 0xC0ffee06CE3D6689305035601a055A96acd619c6 is a key fixed in non-upgradeable code (a separate fixed-signer issue for the reader to link); it is an account with no code and nonce 0 at the block.
- Ruled out: a direct call doing the same act: owner airdrops mint for free to listed addresses and public mint charges the set price; neither lets a buyer mint at owner-signed terms.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
