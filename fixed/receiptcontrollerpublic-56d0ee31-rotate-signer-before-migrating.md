---
id: receiptcontrollerpublic-56d0ee31-rotate-signer-before-migrating
format: 2
title: Receipt checks stop if the issuer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the issuer account moves to real code; the owner can authorize a new issuer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b'
  name: ReceiptControllerPublic
  code: verified
  code_url: https://etherscan.io/address/0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize a new issuer key with setIssuer before moving the issuer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b'
  file: contracts/controllers/ReceiptControllerPublic.sol
  line: 53
  has: address signer = ECDSA.recover(ethSignedHash, signature);
  says: the receipt signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: issuercheck
  source: '0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b'
  file: contracts/controllers/ReceiptControllerPublic.sol
  line: 55
  has: require(authorizedIssuers[signer], "Invalid oracle signature");
  says: the recovered address must be an authorized issuer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b'
  file: contracts/controllers/ReceiptControllerPublic.sol
  lines:
  - 28
  - 29
  has: function setIssuer(address _issuer, bool _authorized) external onlyOwner {
  says: the owner can authorize or remove any issuer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b'
  fn: owner()(address)
  is: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  says: the owner that can call setIssuer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isissuer
  call: '0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b'
  fn: authorizedIssuers(address)(bool)
  args:
  - '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: true
  says: the owner's account is an authorized issuer
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: empty
  says: the owner and issuer account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  min: 59
  says: the owner account has sent transactions, so it is live
  for:
  - justification
- id: ctor-issuer
  source: '0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b'
  file: contracts/controllers/ReceiptControllerPublic.sol
  line: 25
  has: authorizedIssuers[_issuer] = true;
  says: the constructor authorizes one issuer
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
- who: r-56d0ee31, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter agrees. The reader answered the author''s questions: the constructor authorizes one issuer,
    the owner''s own account, and no IssuerUpdated log exists (XATU, to block 26,720,000); no call reached the contract
    from block 24,000,000. PQ-17, INFORMATIONAL.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMint needs an ECDSA signer in authorizedIssuers; the live owner, itself an issuer, changes that list with setIssuer by a direct call: PQ-17, covered."
  claims: "ac11b1f2cec1ba147ce316087945bc5996b46df8e3c777d309d80cb5d21d7b8e"
related: []
---

## What happens

It approves a receipt for minting only if an authorized issuer signed it with ECDSA. One authorized issuer is the owner's own account, which has no code. If it moves to real code, its signatures stop counting until the owner adds another key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b#code) recovers the receipt signature with ECDSA and requires an authorized issuer.
- The [owner](https://etherscan.io/address/0x03cfde06db9dd820ab0f467e43f93026afb2d277) is an authorized issuer and can add or remove issuers with setIssuer.

## Reviewer notes

### Mechanism

validateMint (lines 36-74) decodes the receipt data, hashes item, price, category, user address and receipt number as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA.recover (line 53) and requires authorizedIssuers[signer] (line 55), then marks the receipt number used. setIssuer (lines 28-31, onlyOwner) sets or clears any issuer. At the block owner() is 0x03cf...d277, an account with no code and nonce 59, and authorizedIssuers of that account is true. The constructor authorizes one issuer and no IssuerUpdated log exists up to block 26,720,000 (XATU), so the owner's account is the only issuer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an issuer with code: validateMint calls ECDSA.recover only (line 53).
- Ruled out: a direct path without a signature: validateMint has no owner bypass; setIssuer only changes the issuer set.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the precompile with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a pause or closed path: the contract has no pause; the owner account is live (nonce 59).
- Ruled out: a use today: no call reached the contract from block 24,000,000 to the block (XATU traces), so no caller of validateMint is named; the owner can still use it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
