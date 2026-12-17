---
id: pixelpugs-d051d5f8-rotate-signer-before-migrating
format: 2
title: PixelPugs presale stops if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set a new key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  name: PixelPugs
  code: verified
  code_url: https://etherscan.io/address/0xd051d5f8bba751350e7b00630e9d990ef338a4ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x759670b67cb21dffd8655d0c8d5c751f36449f0d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  file: contracts/PixelPugs.sol
  line: 177
  has: return ECDSA.recover(message, sig) == signVerifier;
  says: the buyer's signature is recovered with ECDSA and compared with the stored signVerifier
  for:
  - evidence-1
  - justification
  - what
- id: presale-gate
  source: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  file: contracts/PixelPugs.sol
  lines:
  - 190
  - 191
  has: require(isValidSignature(msg.sender, sig), "Account is not authorized for presale");
  says: presaleMint requires the presale to be on and a valid signature for the caller
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  file: contracts/PixelPugs.sol
  lines:
  - 166
  - 168
  has: function setSignVerifier(address verifier) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-open
  source: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  file: contracts/PixelPugs.sol
  lines:
  - 209
  - 212
  has: require(saleActive, "Sale must be active to mint");
  says: the public mint needs only saleActive, no signature
  for:
  - what
- id: verifier
  storage: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  slot: '0x18'
  is: '0x000000000000000000000000759670b67cb21dffd8655d0c8d5c751f36449f0d'
  says: signVerifier (slot 24) is 0x759670b6...9f0d, the owner
  for:
  - action
  - what
- id: owner
  call: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  fn: owner()(address)
  is: '0x759670b67cb21dffd8655d0c8d5c751f36449f0d'
  says: the owner is 0x759670b6...9f0d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x759670b67cb21dffd8655d0c8d5c751f36449f0d'
  is: empty
  says: the owner and signer account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x759670b67cb21dffd8655d0c8d5c751f36449f0d'
  is: 62
  says: the owner has sent 62 transactions, a live key
  for:
  - what
- id: presale
  call: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: sale
  call: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  fn: saleActive()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - what
- id: toggle
  source: '0xd051d5f8bba751350e7b00630e9d990ef338a4ed'
  file: contracts/PixelPugs.sol
  lines:
  - 152
  - 154
  has: function togglePresale() external onlyOwner {
  says: the owner can turn the presale back on
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d051d5f8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: PixelPugs presale mints need the stored signVerifier (the owner); owner can setSignVerifier.
    Presale off, but the live owner can turn it on. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d441a443f39a026b5f8f000a6e93ee239bc8f423ffca9b3f4c6fd4b1fd02560e"
related: []
---

## What happens

PixelPugs presale mints need an ECDSA signature from one stored key, the owner's address. The presale is off at the block and the owner can reopen it; the public sale needs no signature and is open. If that key's account takes real code, presale signatures fail until the owner sets a new key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd051d5f8bba751350e7b00630e9d990ef338a4ed#code) recovers the buyer's signature with ECDSA and compares it with the stored signVerifier.
- [setSignVerifier](https://etherscan.io/address/0xd051d5f8bba751350e7b00630e9d990ef338a4ed#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

presaleMint (lines 186-207) requires presaleActive and isValidSignature(msg.sender, sig). isValidSignature (lines 175-178) hashes the buyer's address as an Ethereum signed message, recovers it with OpenZeppelin ECDSA.recover (the ecrecover builtin, all gas forwarded) and compares it with signVerifier (storage slot 24). At block 26,438,999 slot 24 and owner() are both 0x759670b6...9f0d, an account with no code and nonce 62. setSignVerifier (lines 166-168) is onlyOwner and replaces the key; togglePresale (lines 152-154) is onlyOwner. presaleActive is false and saleActive true at the block, so the signed path is dormant but the live owner can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature uses ECDSA.recover only (line 177).
- Ruled out: a path closed for good: the presale is off, but togglePresale is owner-only and the owner is an account without code that has sent 62 transactions, so it can reopen it.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin (ECDSA.sol line 170), which forwards all available gas.
- Ruled out: a direct path for presale buyers: mint (lines 209-226) needs no signature but only works while saleActive is on, and it has no presale allowance; the owner can also mint with ownerMintToAddress.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
