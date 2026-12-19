---
id: rappearsnft-264750a4-rotate-signer-before-migrating
format: 2
title: RapPearsNft whitelist minting stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can replace the key with transferOwnership
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  name: RapPearsNft
  code: verified
  code_url: https://etherscan.io/address/0x264750a484d9e7fd751529f33ac5543afecbce15#code
  copies: 2
  family: 631efb9ad00b9e2d465a8da5333a50e2
  upgradeable: 'no'
  admin: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: code
  code: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  is: contract
  bytes: 9885
  says: this address runs the contract's own code, not a proxy
  for:
  - what
- id: nft
  source: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  file: contracts/NFTVault.sol
  line: 9
  has: contract RapPearsNft is ERC721, Owner
  says: this address runs the RapPearsNft NFT contract
  for:
  - what
- id: whitelist
  source: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  file: contracts/NFTVault.sol
  line: 291
  has: function whitelistMint(
  says: whitelistMint is the public minting function that takes a signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  file: contracts/NFTVault.sol
  lines:
  - 310
  - 317
  has: address signer = ecrecover(
  says: whitelistMint recovers the signer from the signature with ecrecover
  for:
  - evidence-1
  - what
- id: owner-check
  source: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  file: contracts/NFTVault.sol
  line: 319
  has: require(owner == signer, "Access denied");
  says: the recovered signer must equal the contract's stored owner, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  fn: owner()(address)
  is: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  says: the stored owner at the block is the key the whitelist signature must match
  for:
  - action
  - evidence-3
- id: owner-eoa
  code: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  is: empty
  says: the owner account has no code at the block, so its signatures recover today
  for:
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  is: 919
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: rotate
  source: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  file: contracts/utils/owner.sol
  lines:
  - 41
  - 43
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the current owner can replace the owner key with transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  file: contracts/utils/owner.sol
  lines:
  - 21
  - 24
  has: require (msg.sender == owner, "NOT_OWNER");
  says: only the current owner can call transferOwnership
  for:
  - action
  - evidence-2
  - what
- id: minted
  call: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  fn: currentId()(uint256)
  is: 1
  says: one token has been minted at the block
  for:
  - notes
- id: cap
  call: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  fn: totalSupply()(uint256)
  is: 5000
  says: the supply cap is 5,000, so the whitelist path remains open
  for:
  - notes
- id: cap-source
  source: '0x264750a484d9e7fd751529f33ac5543afecbce15'
  file: contracts/NFTVault.sol
  lines:
  - 403
  - 405
  has: return supplyCap;
  says: totalSupply returns the supply cap, not the minted count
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
- who: r-264750a4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RapPearsNft''s whitelistMint trusts the owner''s ECDSA signature and the owner can replace the
    key by transferring ownership. The study filed the row LOW; a notice that breaks only when that key holder moves
    its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part: the only recovery
    compares with owner, no ERC-1271 path, and the mint is open under its supply cap. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: whitelistMint recovers the signer with ecrecover and requires it to equal the owner, who can replace the key with transferOwnership."
  claims: "39da5fc93b352ce8b248525657065fbf367fc71988dbddfb27ab9074807d7113"
related: []
---

## What happens

RapPearsNft is an NFT collection; whitelistMint recovers a signature with ecrecover and requires the signer to equal the owner. If the owner's account takes real code, recovery returns nothing and whitelistMint reverts for everyone. The owner can replace the key with transferOwnership first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x264750a484d9e7fd751529f33ac5543afecbce15#code) recovers the signer with ecrecover and requires the recovered address to equal the contract's owner.
- [transferOwnership](https://etherscan.io/address/0x264750a484d9e7fd751529f33ac5543afecbce15#code) lets the current owner replace the owner key.
- At the block the owner is [0xb75a…29a](https://etherscan.io/address/0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a), an account with no code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/NFTVault.sol lines 291-337) computes calculatedMsgHash = keccak256(abi.encodePacked(msg.sender, amount, whitelistNonce)), recovers address signer = ecrecover(personal-sign hash of msgHash, _v, _r, _s) at lines 310-317, requires msgHash == calculatedMsgHash and owner == signer (lines 318-319), marks the nonce claimed and mints. owner is storage in Owner (contracts/utils/owner.sol line 18); transferOwnership (lines 41-43) replaces it and onlyOwner (lines 21-24) restricts it to the current owner. At block 26,438,999 owner() is 0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a, an EOA with no code and nonce 919; currentId() is 1 and totalSupply() returns the supply cap 5,000, so the whitelist path is open. Under EIP-8151 ecrecover returns nothing once the owner's account has real code, so owner == signer fails and whitelistMint reverts Access denied for every caller until ownership is transferred to a new key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 or code-size branch: whitelistMint calls ecrecover directly and compares the recovered address with owner (NFTVault.sol lines 310-319); the code has no isValidSignature call.
- Ruled out: Not a proxy or an uninitialized implementation: this address runs the contract's own verified code (9,885 bytes) and has its own state (owner set, token 1 minted, pricingVersionCount 2); the old row records one other address running the same code, which is its own row.
- Ruled out: The signed path is not closed: the owner is a live EOA (no code, nonce 919), whitelistMint has no pause or publicMint guard, and currentId is 1 under the 5,000 supply cap.
- Ruled out: No fixed gas amount: whitelistMint uses Solidity's ecrecover builtin, which forwards all gas to the precompile; the code fixes no gas below 6,100 and the dossier holds no replay of this contract.
- Ruled out: No direct call replaces the whitelist signature for buyers: only a signature matching owner passes owner == signer; the owner can mint with adminMint, which is the owner's own act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
