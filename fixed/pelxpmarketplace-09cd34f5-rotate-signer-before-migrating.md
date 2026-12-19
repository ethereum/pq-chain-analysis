---
id: pelxpmarketplace-09cd34f5-rotate-signer-before-migrating
format: 2
title: NFT marketplace refuses orders if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  name: PelxpMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x09cd34f5491b0e202739de3f3929cac5198024d7#code
  copies: 2
  family: d9b69eeaf746494f39f1322515ea1486
  upgradeable: 'no'
  admin: '0x3e2bfa6d09a6674546b3947f7c1ba0e27dc6210e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer with addSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  file: PelxpMarketplace.sol
  line: 1298
  has: return ECDSAUpgradeable.recover(digest, signer.signature);
  says: the order's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  file: PelxpMarketplace.sol
  line: 237
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - what
- id: compare
  source: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  file: PelxpMarketplace.sol
  line: 1380
  has: require(getSigner(signer)==designatedSigner,"!Signer");
  says: executeOrder reverts unless the recovered address equals the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  file: PelxpMarketplace.sol
  lines:
  - 1414
  - 1416
  has: designatedSigner = _signer;
  says: addSigner, restricted to the owner, overwrites designatedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  file: PelxpMarketplace.sol
  line: 1195
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner functions can be called only by owner()
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  fn: designatedSigner()(address)
  args: []
  is: '0xeBA41eAa32841629B1d4F64852d0dadf70b0c665'
  says: a signer is set at the block
  for:
  - what
- id: signer-code
  code: '0xeba41eaa32841629b1d4f64852d0dadf70b0c665'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  fn: owner()(address)
  args: []
  is: '0x3E2bFA6D09a6674546b3947F7C1BA0e27dC6210e'
  says: the owner is a non-zero address at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x3e2bfa6d09a6674546b3947f7c1ba0e27dc6210e'
  is: empty
  says: the owner is an account without code, not a dead contract
  for:
  - action
- id: inited
  call: '0x09cd34f5491b0e202739de3f3929cac5198024d7'
  fn: initialize(address,string,string,uint256,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - a
  - b
  - '1'
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: this address was initialized itself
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
- who: r-09cd34f5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PelxpMarketplace''s executeOrder accepts a sale only when the order''s ECDSA signature recovers
    to the one stored designatedSigner (no ERC-1271 path); the owner (no code, nonce 0, presumed live) replaces
    it with addSigner. Re-rated LOW to INFORMATIONAL, PQ-17: nothing breaks unless the signer''s account takes real
    code; not PQ-15, since the buyer pays only when the order executes. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOrder requires the ECDSA-recovered signer to equal designatedSigner (line 1380), and owner-only addSigner (1414-1416) replaces it; signer and owner are set, codeless."
  claims: "630a64614e9420aa92ffee043fd3dfbd67d739f6cd5be28fc4cd540ecb2f469b"
related: []
---

## What happens

This NFT marketplace executes a sale only when the order carries an ECDSA signature from its one stored signer. If that signer's account takes real code, every order is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [executeOrder](https://etherscan.io/address/0x09cd34f5491b0e202739de3f3929cac5198024d7#code) requires the recovered order signer to equal designatedSigner.
- [addSigner](https://etherscan.io/address/0x09cd34f5491b0e202739de3f3929cac5198024d7#code) lets the owner replace designatedSigner.

## Reviewer notes

### Mechanism

executeOrder (lines 1379-1402) calls getSigner, which hashes the order with EIP-712 and recovers it with ECDSAUpgradeable.recover (line 1298), which calls the ecrecover precompile with all gas (line 237). The result must equal the stored designatedSigner (line 1380), else the call reverts '!Signer'. Then the nonce, a 5-minute window and the caller (seller or buyer) are checked, and the payment and the NFT move directly between buyer and seller. addSigner (lines 1414-1416, onlyOwner) overwrites designatedSigner. At block 26,438,999 designatedSigner is 0xeba41eaa32841629b1d4f64852d0dadf70b0c665 (no code, nonce 0) and owner() is 0x3e2bfa6d09a6674546b3947f7c1ba0e27dc6210e (no code, nonce 0; presumed live). The address is itself initialized (initialize reverts as already initialized), so it is in use on its own, not only as implementation code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: executeOrder only compares the ECDSA-recovered address (line 1380); the source has no isValidSignature.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover with all gas (line 237).
- Ruled out: an unused implementation: the address has its own owner and signer, and initialize reverts 'already initialized' at the block. (check inited)
- Ruled out: a direct path without the signature: executeOrder is the only function that moves assets, and it always requires the designated signer's signature (line 1380).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
