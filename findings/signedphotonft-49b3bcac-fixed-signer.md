---
id: signedphotonft-49b3bcac-fixed-signer
format: 2
title: Photo NFT mints stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49b3bcacba13557500b63cb7e0757086aa87b602'
  name: SignedPhotoNFT
  code: verified
  code_url: https://etherscan.io/address/0x49b3bcacba13557500b63cb7e0757086aa87b602#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa26f815a0cfa514b5e7dce62691f380a50ab8dfd'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code, or deploy a new contract with another signer before moving
  it.
evidence_level: source
checks:
- id: verify
  source: '0x49b3bcacba13557500b63cb7e0757086aa87b602'
  file: contracts/SignedPhotoNFT.sol
  lines:
  - 64
  - 65
  has: return signer == SIGNER;
  says: verify recovers the signer with ecrecover and compares it with SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x49b3bcacba13557500b63cb7e0757086aa87b602'
  file: contracts/SignedPhotoNFT.sol
  line: 10
  has: address public immutable SIGNER;
  says: the signer is immutable, set only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x49b3bcacba13557500b63cb7e0757086aa87b602'
  file: contracts/SignedPhotoNFT.sol
  line: 50
  has: require(verify(msg.sender, v, r, s), "Signature is invalid");
  says: mint requires the signer's signature of the caller
  for:
  - what
  - whose
- id: signer
  call: '0x49b3bcacba13557500b63cb7e0757086aa87b602'
  fn: SIGNER()(address)
  is: '0xc04b4a394305cff3e69446a28f8cc4bd53ecf342'
  says: the signer at the block
  for:
  - action
- id: signer-code
  code: '0xc04b4a394305cff3e69446a28f8cc4bd53ecf342'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: paused
  call: '0x49b3bcacba13557500b63cb7e0757086aa87b602'
  fn: mintingPaused()(bool)
  is: 'false'
  says: minting is not paused
  for:
  - what
- id: minted
  call: '0x49b3bcacba13557500b63cb7e0757086aa87b602'
  fn: numberMinted()(uint256)
  is: '178'
  says: 178 of 700 tokens minted
  for:
  - what
- id: "who-sends"
  source: "0x49b3bcacba13557500b63cb7e0757086aa87b602"
  file: "contracts/SignedPhotoNFT.sol"
  line: 55
  has: "_mint(msg.sender, tokenType, 1, \"\");"
  says: "mint acts for its sender: minters send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-49b3bcac, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SignedPhotoNFT (verified): the free mint needs a signature from SIGNER, a key fixed at deployment
    that nothing replaces, no ERC-1271 path. Re-rated from MEDIUM to INFORMATIONAL PQ-17; minting open (178 of 700),
    signer plain, holds 0 ETH. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (SignedPhotoNFT.sol:50) needs ecrecover to equal the immutable SIGNER (lines 10, 64-65); no setter or ERC-1271 path; open per node (not paused, 178<700)"
  claims: "b111e946751ddaa3212d2c1e6971b6eb22f664c13e33e1e87c6386555bb9748e"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "5f58c08c4e6d7beb06fd74cf02165d0968c4270996f8abb97fdbb2ed17239bba"
related: []
---

## What happens

This NFT contract mints a free token to a caller who brings a signature of the caller's address by a signer set once at deployment. Minting is open with 178 of 700 minted. If the signer's account takes real code, new mints fail. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x49b3bcacba13557500b63cb7e0757086aa87b602#code) recovers the signature with ecrecover and compares it with the immutable SIGNER.

## Reviewer notes

### Mechanism

mint(v,r,s) (lines 46-56) requires verify(msg.sender,v,r,s). verify (lines 61-66) ecrecovers a personal-sign hash of the sender and compares it with SIGNER, an immutable set in the constructor (lines 10, 17-19). No setter exists; Ownable's owner can only pause minting (toggleMinting) or run devMint once. SIGNER at the block is an account with no code and nonce 0. Amended text: minters need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a signer setter: none in the contract (lines 1-67).
- Ruled out: minting closed: mintingPaused is false and numberMinted is 178 of 700 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
