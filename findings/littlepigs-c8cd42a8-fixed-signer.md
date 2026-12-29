---
id: littlepigs-c8cd42a8-fixed-signer
format: 2
title: LittlePigs signed mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  name: LittlePigs
  code: verified
  code_url: https://etherscan.io/address/0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03ee11bc42e2b86a23e668476aaa3dec6aa7969e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the deployer account free of real code while whitelist or shill mints are still offered; only a new
  contract can change the signer.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  file: contracts/nft-venture/ERC721.sol
  lines:
  - 1238
  - 1240
  has: require(_whitelistSigner == sig, 'Signature does not match');
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - what
  - whose
- id: immut
  source: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  file: contracts/nft-venture/ERC721.sol
  line: 1200
  has: address private immutable _whitelistSigner;
  says: the signer is an immutable, fixed in the deployed code
  for:
  - action
  - evidence-1
  - justification
- id: ctor
  source: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  file: contracts/nft-venture/ERC721.sol
  line: 1252
  has: _whitelistSigner = _msgSender();
  says: the constructor sets the signer to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-bytes
  bytecode: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  has: 00000000000000000000000003ee11bc42e2b86a23e668476aaa3dec6aa7969e
  says: the runtime code holds 0x03ee…969e as a 32-byte immutable, the signer
  for:
  - justification
- id: signer-code
  code: '0x03ee11bc42e2b86a23e668476aaa3dec6aa7969e'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: wl
  source: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  file: contracts/nft-venture/ERC721.sol
  line: 1283
  has: onlyValidAddress(0, r, s, v)
  says: whitelistMint needs the signer's signature
  for:
  - what
- id: shill
  source: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  file: contracts/nft-venture/ERC721.sol
  lines:
  - 1298
  - 1301
  has: _mint(_msgSender(), tokenId);
  says: shillMint mints to the caller after the signer check
  for:
  - what
  - whose
- id: receive
  source: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  file: contracts/nft-venture/ERC721.sol
  lines:
  - 1367
  - 1371
  has: require(mintPaused == 0, 'Paused');
  says: public paid minting through receive() needs no signature
  for:
  - what
- id: paused
  call: '0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e'
  fn: mintPaused()(uint256)
  is: '0'
  says: public minting is open at the block
  for:
  - what
- id: "who-sends"
  source: "0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e"
  file: "contracts/nft-venture/ERC721.sol"
  line: 1301
  has: "_mint(_msgSender(), tokenId);"
  says: "shillMint acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-c8cd42a8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LittlePigs (verified NFT): whitelist and shill mints need a signature from a signer fixed in
    the code (the deployer, no code at the block), with no setter. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration
    notice: the signer must move its account to code). The public paid mint is open, a different act on other terms
    (#591); shill ids 9800-9849 have no other path. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyValidAddress requires ecrecover to equal immutable _whitelistSigner set to deployer (ERC721.sol:1200,1238-1252); shillMint has no unsigned twin"
  claims: "00158c45727ebca040d3cbd0e6d7cdcc3e6d743fe56cf68129d11c1e509e685f"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "8b3d889212f928c57e45f6c2ae34a7d14a8e1d3e97dc7db0a63d06eb79b395cf"
related: []
---

## What happens

LittlePigs mints whitelist and shill tokens only to callers holding an ECDSA signature from the deployer's key, fixed at deployment. If that account takes real code, both mints fail. Allowlisted buyers cannot make it vouch; a 7702 delegation still works. Public paid minting is open and unaffected.

## Evidence

- [onlyValidAddress](https://etherscan.io/address/0xc8cd42a8164e3ae01eb2c5c6e898b33bb35c644e#code) recovers the signature and requires it to equal the immutable signer set to the deployer.

## Reviewer notes

### Mechanism

onlyValidAddress (lines 1228-1242) hashes (this, salt, caller), recovers with ecrecover and requires the result to equal _whitelistSigner, an immutable set to msg.sender in the constructor (line 1252). whitelistMint (salt 0, paid 0.05 ETH each) and shillMint (salt tokenId, free, ids 9800-9849) use it. No setter exists; the address appears in the runtime code as the immutable and equals owner() at the block, an account without code (nonce 14). At the block mintPaused is 0, 73 public ids and one shill id are minted, and the team cap is reached. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: onlyValidAddress has none (lines 1228-1242).
- Ruled out: a setter for the signer: it is immutable (line 1200) and the contract has no upgrade path.
- Ruled out: direct path: whitelistMint buys the same ids at the same price as the open public receive() mint, so only shill ids lose their path; teamMint cannot mint them (team cap reached, slot 12 = 10000).
- Ruled out: path closed: the shill cap is not reached (slot 11 = 9801 < 9850), and the public cap is not reached (73 of 9800).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
