---
id: n2merc1155-72e9b2f7-rotate-signer-before-migrating
format: 2
title: Owner's presale passes stop counting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks nothing unless the owner moves to real code; it can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72e9b2f7844ea1066090bde25f4805e3235f5e6f'
  name: N2MERC1155
  label: 'mucha: 777 Token'
  code: verified
  code_url: https://etherscan.io/address/0xcd0c4438b705c7536367a501fd246682b1b1c543#code
  proxy_of: '0xcd0c4438b705c7536367a501fd246682b1b1c543'
  copies: 7
  family: 848262d5fea806c0ef5040a1c6be8968
  admin: '0x316bedce56e2d474634a2f6fc9cd95f1e9857973'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the owner account takes real code, transfer the collection's factory token to an ECDSA key that signs
  presale passes.
evidence_level: source
checks:
- id: recover
  source: '0xcd0c4438b705c7536367a501fd246682b1b1c543'
  file: contracts/N2MTokenCommon.sol
  line: 474
  has: address signer = ECDSAUpgradeable.recover(
  says: mintPresale recovers the signer of the pass with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xcd0c4438b705c7536367a501fd246682b1b1c543'
  file: contracts/N2MTokenCommon.sol
  line: 492
  has: if (signer != N2M_PRESALE_SIGNER && signer != owner()) revert SignatureMismatch();
  says: the pass counts only when the platform key or the collection owner signed it
  for:
  - evidence-1
  - justification
  - what
- id: presigner
  source: '0xcd0c4438b705c7536367a501fd246682b1b1c543'
  file: contracts/N2MCommonStorage.sol
  line: 85
  has: address internal constant N2M_PRESALE_SIGNER = address(0xC0ffee06CE3D6689305035601a055A96acd619c6);
  says: the platform's presale key is a constant in the code
  for:
  - evidence-1
  - what
- id: phasegate
  source: '0xcd0c4438b705c7536367a501fd246682b1b1c543'
  file: contracts/N2MTokenCommon.sol
  line: 472
  has: if (_currentPhase == SalePhase.CLOSED) revert PresaleNotOpen();
  says: presale minting is refused only in the CLOSED phase
  for:
  - what
- id: phase
  call: '0x72e9b2f7844ea1066090bde25f4805e3235f5e6f'
  fn: currentPhase()(uint8)
  is: 2
  says: the collection is in the PUBLIC phase, not CLOSED
  for:
  - what
- id: ownerfn
  source: '0xcd0c4438b705c7536367a501fd246682b1b1c543'
  file: contracts/N2MCommonStorage.sol
  lines:
  - 136
  - 140
  has: IN2MCrossFactory(_factory).ownerOf(uint256(uint160(address(this))))
  says: owner() is the holder of this collection's token on the factory
  for:
  - action
  - evidence-2
  - justification
- id: factory
  bytecode: '0xcd0c4438b705c7536367a501fd246682b1b1c543'
  has: 7f0000000000000000000000002269bceb3f4e0aa53d2fc43b1b7c5c5d13b119a5
  says: the code holds the factory address 0x2269...19a5 as an immutable
  for:
  - action
  - evidence-2
- id: owner
  call: '0x72e9b2f7844ea1066090bde25f4805e3235f5e6f'
  fn: owner()(address)
  is: '0x316bedce56e2d474634a2f6fc9cd95f1e9857973'
  says: the collection owner at the block
  for:
  - evidence-2
- id: factoryowner
  call: '0x2269bceb3f4e0aa53d2fc43b1b7c5c5d13b119a5'
  fn: ownerOf(uint256)(address)
  args:
  - '0x72e9b2f7844ea1066090bde25f4805e3235f5e6f'
  is: '0x316bedce56e2d474634a2f6fc9cd95f1e9857973'
  says: the factory's token for this collection is held by the owner
  for:
  - action
  - evidence-2
  - justification
- id: erc721
  call: '0x2269bceb3f4e0aa53d2fc43b1b7c5c5d13b119a5'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: true
  says: the factory is an ERC-721, so the ownership token can be transferred
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x316bedce56e2d474634a2f6fc9cd95f1e9857973'
  is: empty
  says: the owner has no code today
  for:
  - notes
- id: signercode
  code: '0xc0ffee06ce3d6689305035601a055a96acd619c6'
  is: empty
  says: the platform presale key has no code today
  for:
  - notes
- id: ownernonce
  nonce: '0x316bedce56e2d474634a2f6fc9cd95f1e9857973'
  is: 973
  says: the owner has sent 973 transactions
  for:
  - notes
- id: signernonce
  nonce: '0xc0ffee06ce3d6689305035601a055a96acd619c6'
  is: 0
  says: the platform presale key has never sent a transaction; it signs off chain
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
- who: r-72e9b2f7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: N2MERC1155 (NFTs2Me collection, verified): presale passes count only if signed by the collection
    owner (the holder of its factory NFT) or a fixed NFTs2Me key, plain ECDSA with no ERC-1271 path; presale is
    open, and the owner (a live EOA) can move its factory NFT to another key first: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The fixed NFTs2Me key is left as a possible separate notice. The refuter
    agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale line 492 accepts only N2M_PRESALE_SIGNER or owner(); owner() is the factory ERC-721 holder 0x316b... (no code); phase 2; an eth_call with amount 1 passes the supply cap and reaches recover"
  claims: "493cc0a5e2d9f8777cd06ec49b7f434f38e2415499062c627c6dfd7b1c804ff8"
related: []
---

## What happens

This NFT collection lets a buyer mint with a presale pass signed by its owner or by a fixed NFTs2Me key; presale minting is open. If the owner's account takes real code, its passes stop counting; an EIP-7702 delegation keeps working, as do the fixed key's passes.

## Evidence

- [mintPresale](https://etherscan.io/address/0xcd0c4438b705c7536367a501fd246682b1b1c543#code) recovers the pass with ECDSA and accepts the fixed NFTs2Me key or owner().
- The [owner](https://etherscan.io/address/0x316bedce56e2d474634a2f6fc9cd95f1e9857973) is whoever holds this collection's token on the NFTs2Me factory, a transferable NFT.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of N2MERC1155. mintPresale (N2MTokenCommon.sol, lines 455-517) reverts only when the phase is CLOSED (line 472), recovers the pass with ECDSAUpgradeable.recover over an EIP-191 hash of selector, contract, chain id, buyer, free flag, fee, max amount and soulbound flag (line 474), and accepts it when the signer is the constant N2M_PRESALE_SIGNER (N2MCommonStorage.sol line 85) or owner() (line 492). owner() (N2MCommonStorage.sol lines 136-140) asks the immutable factory 0x2269...19a5 for ownerOf(address(this)); the factory is an ERC-721 ('NFTs2Me Owners'), so the collection's ownership moves with that token. At block 26,438,999 the phase is PUBLIC (2), the owner 0x316b...7973 is an EOA with 973 transactions, and the fixed key 0xc0ff...19c6 has no code and has never sent a transaction (it signs off chain).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mintPresale only calls ECDSAUpgradeable.recover and compares the result (lines 474-492).
- Ruled out: a closed path: the phase at the block is PUBLIC (2), and mintPresale reverts only in CLOSED.
- Ruled out: a direct path for the same act: the owner's airdrop functions mint free to addresses it names, and the public mint charges the public price; neither lets a buyer mint on terms the owner signed (custom fee, free mint, max amount, soulbound).
- Ruled out: a total loss: if either signer's account takes real code, the other's passes still count; the fixed NFTs2Me key is a constant that only a new deployment replaces, which would be a separate notice for that key's holder.
- Ruled out: a project slug: the verified source says NFTs2Me is not affiliated with the collection; the collection's own team is not named on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
