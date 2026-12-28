---
id: erc721creatorcollectionimplementation-fc3b7dcc-fixed-signer
format: 2
title: METABALLS sale's fixed signing key stops buyers if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  name: ERC721CreatorCollectionImplementation
  code: verified
  code_url: https://etherscan.io/address/0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f#code
  proxy_of: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Register a new sale with another signing key before this sale's key moves to real code; this sale's key
  cannot be changed.
evidence_level: executed
checks:
- id: recover
  source: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  file: contracts/CollectionBase.sol
  line: 76
  has: address signer = message.recover(signature);
  says: the purchase check recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  file: contracts/CollectionBase.sol
  line: 77
  has: require(signer == _signingAddress, "Invalid signature");
  says: the recovered address must equal the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: purchase-sig
  source: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  file: contracts/ERC721/ERC721CreatorCollectionBase.sol
  lines:
  - 137
  - 139
  has: _validatePurchaseRequest(message, signature, nonce);
  says: purchase validates the signature before it mints
  for:
  - evidence-1
  - what
- id: write
  source: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  file: contracts/ERC721/ERC721CreatorCollectionBase.sol
  lines:
  - 36
  - 44
  has: _signingAddress = signingAddress;
  says: the initializer writes the signing address, once, when none is set
  for:
  - evidence-2
  - justification
  - what
- id: init-again
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: initialize(address,uint16,uint256,uint16,uint16,uint256,uint16,address)
  args:
  - '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  - 8800
  - 0
  - 3
  - 3
  - 0
  - 3
  - '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  from: '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  reverts_with: 'Initializable: contract is already initialized'
  says: the owner calling initialize again to set a new key reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: upgradeTo(address)
  args:
  - '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  from: '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  reverts: true
  says: the owner calling upgradeTo on this proxy reverts, as no code handles it
  for:
  - action
  - justification
  - what
- id: impl-slot
  storage: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000024f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  says: this proxy runs implementation 0x24f3f836
  for:
  - notes
- id: impl-fixed
  source: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  file: contracts/prod/MTBLSCollection.sol
  line: 59
  has: StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = 0x24F3f8365Cb4534e21Cdf02b135bf1e87a3a208f;
  says: the proxy writes its implementation in its constructor
  for:
  - notes
- id: signer-store
  storage: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  slot: '0x0'
  is: '0x0000000000000000000000004c3058992cc4c99208c110d21047d4d970bf2687'
  says: the stored signing address (slot 0) is 0x4c305899
  for:
  - what
- id: signer-code
  code: '0x4c3058992cc4c99208c110d21047d4d970bf2687'
  is: empty
  says: the signing key's account has no code today
  for:
  - what
- id: signer-nonce
  nonce: '0x4c3058992cc4c99208c110d21047d4d970bf2687'
  is: 0
  says: the signing key's account has never sent a transaction
  for:
  - notes
- id: active
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: active()(bool)
  is: true
  says: the sale is active
  for:
  - what
- id: started
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: startTime()(uint256)
  is: 1659200400
  says: the sale started at 1659200400 (July 2022)
  for:
  - what
- id: guards
  source: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  file: contracts/CollectionBase.sol
  lines:
  - 86
  - 87
  has: require(block.timestamp >= startTime, "Purchasing not active");
  says: a purchase needs an active sale whose start has passed; no end time is checked
  for:
  - what
- id: remaining
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: tokenRemaining()(uint16)
  is: 8794
  says: 8,794 of the sale's tokens remain
  for:
  - what
- id: max
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: tokenMax()(uint16)
  is: 8800
  says: the sale has 8,800 tokens in all
  for:
  - what
- id: price
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: tokenPrice()(uint256)
  is: 0
  says: the price of a token is zero
  for:
  - what
- id: bad-sig
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  data: '0xb0ad35410000000000000000000000000000000000000000000000000000000000000001259b2562fe662aaca5dbc2b5f0a5059d5807ebdb071c7164743bd78c48f7c305000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041679ad7cfe31c7c47722f37c616c80b0215ef5a89a250a8c134afbe791632a3c27c149119c2bb92f55dc069da9cbd8098c210c05ed092751afe64dbb7d5b23b4b1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000097071726576696577310000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a purchase of one token signed by another key passes every guard and reverts at the signature check
  for:
  - what
- id: good-sig
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  data: '0xb0ad35410000000000000000000000000000000000000000000000000000000000000001259b2562fe662aaca5dbc2b5f0a5059d5807ebdb071c7164743bd78c48f7c305000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041679ad7cfe31c7c47722f37c616c80b0215ef5a89a250a8c134afbe791632a3c27c149119c2bb92f55dc069da9cbd8098c210c05ed092751afe64dbb7d5b23b4b1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000097071726576696577310000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  is: 0x
  says: the same purchase succeeds when the stored signing address is that key, so the path mints today
  for:
  - what
- id: extension
  call: '0x6997d86beca9c9a5ce5572af95a4939ddf0f59a4'
  fn: getExtensions()(address[])
  is:
  - '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  says: the METABALLS creator contract lists this sale as its extension, which mints through it
  for:
  - what
- id: collection
  call: '0x6997d86beca9c9a5ce5572af95a4939ddf0f59a4'
  fn: name()(string)
  is: METABALLS
  says: the creator contract the sale mints from is named METABALLS
  for:
  - what
- id: no-1271
  bytecode: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: owner
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: owner()(address)
  is: '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  says: the sale's owner is 0x5c4488a6
  for:
  - notes
- id: owner-code
  code: '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  is: 8
  says: the owner has sent 8 transactions
  for:
  - notes
- id: creator-admin
  call: '0x6997d86beca9c9a5ce5572af95a4939ddf0f59a4'
  fn: isAdmin(address)(bool)
  args:
  - '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  is: true
  says: the sale's owner is an admin of the METABALLS creator contract and can register a new sale
  for:
  - action
- id: premint-active
  call: '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  fn: premint(uint16)
  args:
  - 1
  from: '0x5c4488a64f1a6d3d24510cac067acfb0c6431be4'
  reverts_with: Already active
  says: the owner cannot premint while the sale is active
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc3b7dcc3bfb07bea8b1ad2785424afb465fa78a'
  is: 0
  says: the sale holds no ETH
  for:
  - notes
- id: ecdsa-gas
  source: '0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery passes all gas to the precompile
  for:
  - notes
- id: "who-sends"
  source: "0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f"
  file: "contracts/ERC721/ERC721CreatorCollectionBase.sol"
  line: 139
  has: "_mint(msg.sender, amount);"
  says: "purchase acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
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
- who: r-fc3b7dcc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC721 creator collection sale proxy (added from implementation 0x24f3f836): a purchase needs a
    signature recovering to the key in slot 0 (no code, never sent a transaction); re-initializing and upgradeTo
    both revert, so the author moved it from rotate-signer-before-migrating to fixed-signer. Sale live (8,794 of
    8,800 left). The owner can register a new sale on the METABALLS creator contract. Migration notice, PQ-17, INFORMATIONAL.
    Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed key and live path hold: purchase requires signer == _signingAddress (CollectionBase.sol:76-77); initialize and upgradeTo revert; active sale mints with stored key (override call)"
  claims: "3b76934e356033e066d7b54b837f7683e77962cf42ac1654b44e69f00e918a5e"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the sale is a free signed mint of 8,794 left, holds no ETH, the owner can register a new sale; buyers cannot make the fixed key vouch: third-party holds."
  claims: "3f2d5db46775141c2c1dae236e10d6afb2e0051996c5314cb07ac064d43eed81"
related: []
---

## What happens

This contract sells METABALLS NFTs for free to buyers who bring an ECDSA signature from one key set at deployment; calls to reset the key or upgrade revert. The sale is active, 8,794 of 8,800 tokens left. If the key's account takes real code, buyers are refused. Buyers cannot make it vouch.

## Evidence

- [The purchase check](https://etherscan.io/address/0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f#code) recovers the signature with ECDSA and requires the stored signing address.
- [The initializer](https://etherscan.io/address/0x24f3f8365cb4534e21cdf02b135bf1e87a3a208f#code) writes the signing address once; calling it again reverts as already initialized.

## Reviewer notes

### Mechanism

The proxy (MTBLSCollection) sets its EIP-1967 implementation to 0x24f3f836 in its constructor and has no upgrade function; upgradeTo falls through to the implementation, which has none, and reverts. purchase (ERC721CreatorCollectionBase.sol 121-140) checks active and startTime (CollectionBase.sol 86-87, no end time), the token supply and per-address limits (3), the price (0), then _validatePurchaseRequest (CollectionBase.sol 69-80): OpenZeppelin ECDSA recovers the signer of the message and requires signer == _signingAddress (slot 0, 0x4c305899, an EOA with nonce 0). _signingAddress is written only in _initialize (lines 36-44), reached through initialize, which reverts as already initialized. The implementation's selectors were all listed: supportsInterface, the sale views, isAdmin, getAdmins, approveAdmin, revokeAdmin, renounceOwnership, transferOwnership, owner, activate, deactivate, premint (two forms), setTokenURIPrefix, withdraw, purchase, initialize; none writes the signing address. A purchase of one token with a signature of another key reverts at Invalid signature, and the same call with slot 0 overridden to that key succeeds, so every guard is open at the block. Minting goes through the METABALLS creator contract, which lists this sale as its extension. Amended text: buyers need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validatePurchaseRequest only recovers and compares (CollectionBase.sol 69-80), and the implementation holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a closed path: the sale is active, its start passed, 8,794 tokens remain, and a purchase signed by the stored key would mint (override call); this is unlike the first proxy 0x73b4170a, whose sale is sold out.
- Ruled out: a direct path for buyers: none; the owner can deactivate the sale and premint to chosen addresses (premint reverts Already active today), which is not a buyer's path.
- Ruled out: a replaceable key: no function writes _signingAddress after initialize, initialize reverts, and the proxy cannot be upgraded.
- Ruled out: locked funds: the sale holds no ETH, and the price is zero; withdraw is admin-only without a signature.
- Ruled out: a team name: the source names manifold.xyz as author and Webbba and Polpetta in comments, not the team that runs it, so no project is given; who holds the signing key is not shown on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
