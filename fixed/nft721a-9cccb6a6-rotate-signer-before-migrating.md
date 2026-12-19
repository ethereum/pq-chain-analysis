---
id: nft721a-9cccb6a6-rotate-signer-before-migrating
format: 2
title: XIA ONE whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  name: NFT721A
  code: verified
  code_url: https://etherscan.io/address/0x9cccb6a6d1f65ded19c283e2282110bc4f628869#code
  copies: 2
  family: 38548ed031cc69d360761d82869ce3ba
  admin: '0x808cf7bb226d339bd70c675c770a5d74d4ed6755'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  file: contracts/XIAONE.sol
  line: 191
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  file: contracts/XIAONE.sol
  line: 183
  has: return signer == recoverSigner(hash, signature);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: free
  source: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  file: contracts/XIAONE.sol
  lines:
  - 90
  - 96
  has: freeQuantity = 1;
  says: after the signature check, a first-time whitelist minter gets one token free
  for:
  - what
- id: signer
  call: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  fn: signer()(address)
  is: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: the stored signer at the block
  for:
  - what
- id: closed
  call: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  data: '0xa0712d680000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Mint not available!
  says: minting is switched off at the block
  for:
  - what
- id: avail
  source: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  file: contracts/XIAONE.sol
  lines:
  - 52
  - 54
  has: function setMintAvailable(bool _mintAvailable) public onlyOwner {
  says: the owner turns minting on or off
  for:
  - evidence-2
  - what
- id: rotate
  source: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  file: contracts/XIAONE.sol
  lines:
  - 29
  - 31
  has: signer = _signer;
  says: setSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x9cccb6a6d1f65ded19c283e2282110bc4f628869'
  fn: owner()(address)
  is: '0x808cf7bb226d339bd70c675c770a5d74d4ed6755'
  says: the owner who can call setSigner and setMintAvailable
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x808cf7bb226d339bd70c675c770a5d74d4ed6755'
  is: 75
  says: the owner is an account that has sent 75 transactions
  for:
  - notes
- id: owner-eoa
  code: '0x808cf7bb226d339bd70c675c770a5d74d4ed6755'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: signer-eoa
  code: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  is: empty
  says: the signer has no code at the block, so it can sign today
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
- who: r-9cccb6a6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: XIA ONE''s whitelist mint accepts only a plain ECDSA signature from its
    stored signer (no ERC-1271); the owner can set a new signer with setSigner.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint requires signer == ecrecover result (XIAONE.sol:90,183,191); owner-only setSigner (29-31) and setMintAvailable (52-54) exist; mint off at block, owner live"
  claims: "253330b6bb52c5a13531b0fc4f6fbb877d584455d0d12f3ee70f7b4349979798"
related: []
---

## What happens

This NFT's whitelist mint, with a first token free, needs an ECDSA signature from the signer key it stores. Minting is off at the block; the owner can turn it on. If the signer's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x9cccb6a6d1f65ded19c283e2282110bc4f628869#code) recovers the signature with ecrecover and requires it to equal the stored signer.
- The [owner](https://etherscan.io/address/0x808cf7bb226d339bd70c675c770a5d74d4ed6755) can replace the signer with setSigner and turn minting on with setMintAvailable.

## Reviewer notes

### Mechanism

whiteListMint (lines 69-114) requires mintAvailable, then checks that the caller-bound hash matches hashMint and that matchAddressSigner (line 183) holds: recoverSigner (lines 186-192) calls ecrecover on a 65-byte signature and the result must equal the stored signer. A match mints at the whitelist price with the first token free for a new minter. setSigner (lines 29-31, onlyOwner) replaces the signer; setMintAvailable (lines 52-54, onlyOwner) opens or closes both mints. At the block mint(1) reverts with 'Mint not available!'. The owner is an account without code that has sent 75 transactions; the signer is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: matchAddressSigner compares only the ecrecover result (lines 183-191).
- Ruled out: a closed path: minting is off at the block, but setMintAvailable (onlyOwner) can turn it on and the owner is a live account without code (nonce 75).
- Ruled out: a direct path for the same act: mint (lines 116-147) needs no signature but charges full price and gives no free token, so the whitelist terms need the signer.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all remaining gas (line 191).
- Ruled out: a rated finding: no party holds a signature that is checked later; the signature is checked in the same call that mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
