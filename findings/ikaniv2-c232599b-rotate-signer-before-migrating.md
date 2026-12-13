---
id: ikaniv2-c232599b-rotate-signer-before-migrating
format: 2
title: NFT minting stops if its mint signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc232599b4359beb071b435134ab7aef3ec78c036'
  name: IkaniV2
  code: verified
  code_url: https://etherscan.io/address/0x5db74baea8338d2d860288e9bdde36e7ca29c9fd#code
  proxy_of: '0x5db74baea8338d2d860288e9bdde36e7ca29c9fd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x87fe6aec5fe2408151eeb11bf300d35860d16535'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new mint signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x5db74baea8338d2d860288e9bdde36e7ca29c9fd'
  file: contracts/nft/v2/IkaniV2.sol
  line: 386
  has: PersonalSign.isValidSignature(messageDigest, signature, _MINT_SIGNER_),
  says: mint requires a signature checked against the stored mint signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x5db74baea8338d2d860288e9bdde36e7ca29c9fd'
  file: contracts/nft/v1/lib/PersonalSign.sol
  line: 70
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5db74baea8338d2d860288e9bdde36e7ca29c9fd'
  file: contracts/nft/v1/lib/PersonalSign.sol
  line: 71
  has: return recovered == expectedSigner;
  says: the recovered address is compared directly with the expected signer, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5db74baea8338d2d860288e9bdde36e7ca29c9fd'
  file: contracts/nft/v2/IkaniV2.sol
  lines:
  - 122
  - 128
  has: function setMintSigner( address mintSigner ) external onlyOwner { _MINT_SIGNER_ = mintSigner;
  says: the owner can replace the mint signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pausedguard
  source: '0x5db74baea8338d2d860288e9bdde36e7ca29c9fd'
  file: contracts/nft/v2/IkaniV2.sol
  lines:
  - 352
  - 358
  has: function mint( IIkaniV2.MintArgs calldata mintArgs, bytes calldata signature ) external payable whenNotPaused
  says: mint runs only while the contract is not paused
  for:
  - what
- id: capguard
  source: '0x5db74baea8338d2d860288e9bdde36e7ca29c9fd'
  file: contracts/nft/v2/IkaniV2.sol
  lines:
  - 397
  - 400
  has: require( tokenId < MAX_SUPPLY, "Global max supply exceeded" );
  says: a minted token id must be below MAX_SUPPLY
  for:
  - what
- id: paused
  call: '0xc232599b4359beb071b435134ab7aef3ec78c036'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: signer
  call: '0xc232599b4359beb071b435134ab7aef3ec78c036'
  fn: getMintSigner()(address)
  is: '0x3cdbfacb9b9257e51d89508a24d82475af85463b'
  says: the mint signer is set at the block
  for:
  - what
- id: signercode
  code: '0x3cdbfacb9b9257e51d89508a24d82475af85463b'
  is: empty
  says: the mint signer's account has no code at the block, so it signs today
  for:
  - what
- id: owner
  call: '0xc232599b4359beb071b435134ab7aef3ec78c036'
  fn: owner()(address)
  is: '0x1e3b515258e70fb86740662a68461952aedcd6a5'
  says: the owner that can replace the mint signer and unpause
  for:
  - action
  - evidence-2
  - justification
  - what
- id: next
  call: '0xc232599b4359beb071b435134ab7aef3ec78c036'
  fn: getNextTokenId()(uint256)
  is: 1200
  says: the next token id to mint is 1,200
  for:
  - what
- id: max
  call: '0xc232599b4359beb071b435134ab7aef3ec78c036'
  fn: MAX_SUPPLY()(uint256)
  is: 8888
  says: the global cap on token ids is 8,888, above the next id
  for:
  - what
- id: staking
  call: '0xc232599b4359beb071b435134ab7aef3ec78c036'
  fn: STAKING_CONTRACT()(address)
  is: '0x0f71a936b1b3808e73b43c63c3a4b160b63542a4'
  says: the staking contract each mint asks
  for:
  - what
- id: staked
  call: '0x0f71a936b1b3808e73b43c63c3a4b160b63542a4'
  fn: isStaked(uint256)(bool)
  args:
  - 1200
  is: false
  says: the staking contract does not block the next token id
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r7-c232599b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Confirmed PQ-17 (IkaniV2): mint signer is live and replaceable by setMintSigner; the refuter agreed
    and the card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (IkaniV2.sol 352-401) checks PersonalSign ecrecover == _MINT_SIGNER_ (PersonalSign.sol 70-71), no ERC-1271; setMintSigner is onlyOwner; node: unpaused, signer set, id 1200 < 8888"
  claims: "6cbc9f876129c38d0aa41a64321da2a9b9ad4c03d87d1dc44beece393a63a12a"
related: []
---

## What happens

Buyers mint here with an ECDSA signature from one stored mint signer key; the owner can replace that key. If that key's account moves to real code, minting stops; an EIP-7702 delegation keeps working. At the block minting is not paused, the signer is set and supply is below the cap.

## Evidence

- [mint](https://etherscan.io/address/0x5db74baea8338d2d860288e9bdde36e7ca29c9fd#code) accepts a signature only if ecrecover returns the stored mint signer.
- [setMintSigner](https://etherscan.io/address/0x5db74baea8338d2d860288e9bdde36e7ca29c9fd#code) lets the owner replace the mint signer.

## Reviewer notes

### Mechanism

mint (IkaniV2.sol 352-401) is whenNotPaused, requires mintArgs.seriesIndex to equal the current series index and msg.value to equal the signed mintPrice, marks the digest of (sender, mintArgs) used, and calls PersonalSign.isValidSignature(digest, signature, _MINT_SIGNER_) (line 386). That library (PersonalSign.sol 38-72) recovers the personal_sign digest with ecrecover and compares the result with the stored signer. The token id must stay below the signed series bound and MAX_SUPPLY, and _beforeTokenTransfer asks the staking contract whether the new id is staked. setMintSigner (122-129) is onlyOwner; unpause (97-102) too. At the block: not paused, signer 0x3cdbfacb (no code), owner 0x1e3b5152, next id 1,200 of a cap of 8,888, and the staking contract answers false for id 1,200: the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: PersonalSign compares the ecrecover result directly (lines 70-71) and asks no contract.
- Ruled out: a direct twin for buyers: mintByOwner (lines 271-290) is the owner's own mint, a different act; buyers have no unsigned mint.
- Ruled out: a gas amount fixed in code: the recovery is Solidity's ecrecover, which forwards the available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
