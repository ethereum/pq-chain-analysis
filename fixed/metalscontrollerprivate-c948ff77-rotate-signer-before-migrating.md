---
id: metalscontrollerprivate-c948ff77-rotate-signer-before-migrating
format: 2
title: Metals mint issuers must add a new key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an issuer key moves to real code; the owner can then authorise another issuer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  name: MetalsControllerPrivate
  code: verified
  code_url: https://etherscan.io/address/0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorise a new issuer key with setIssuer before moving the owner's issuer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  file: contracts/controllers/MetalsControllerPrivate.sol
  line: 64
  has: address signer = ECDSA.recover(ethSignedHash, signature);
  says: validateMint recovers the packet's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: issuer-check
  source: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  file: contracts/controllers/MetalsControllerPrivate.sol
  line: 66
  has: require(authorizedIssuers[signer], "Invalid oracle signature");
  says: the recovered signer must be an authorised issuer
  for:
  - evidence-1
  - justification
  - what
- id: set-issuer
  source: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  file: contracts/controllers/MetalsControllerPrivate.sol
  lines:
  - 37
  - 38
  has: function setIssuer(address _issuer, bool _authorized) external onlyOwner {
  says: the owner can add or remove issuers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: iface
  source: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  file: contracts/interfaces/IAssetController.sol
  line: 7
  has: Controllers validate minting requests
  says: the controller validates minting requests
  for:
  - what
- id: zero-revert
  source: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero result from ecrecover is an invalid signature, and recover reverts
  for:
  - what
- id: owner
  call: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  fn: owner()(address)
  is: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-is-issuer
  call: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  fn: authorizedIssuers(address)(bool)
  args:
  - '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: 'true'
  says: the owner's account is an authorised issuer
  for:
  - action
  - what
- id: owner-eoa
  code: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  min: 59
  says: the owner has sent transactions, so its key is live
  for:
  - action
- id: ctor-issuer
  source: '0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89'
  file: contracts/controllers/MetalsControllerPrivate.sol
  line: 33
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
- who: r-c948ff77, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: validateMint requires authorizedIssuers of the recovered signer; the owner's direct setIssuer adds or removes issuers; owner live, no code: PQ-17, covered."
  claims: "7d8d9027655b2d7667ad261482239ddd8e02c0dd551fbc3ebe6c88c3d75f18b5"
related: []
---

## What happens

This controller validates mints of private metal assets only when an authorised issuer signs with ECDSA. An issuer whose account moves to real code stops being recognised; an EIP-7702 delegation keeps working. The owner, itself an authorised issuer, can add or remove issuers.

## Evidence

- [validateMint](https://etherscan.io/address/0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89#code) recovers the signer with ECDSA and requires authorizedIssuers[signer]; setIssuer lets the owner change that list.

## Reviewer notes

### Mechanism

validateMint (MetalsControllerPrivate.sol, lines 47-90) decodes the data packet, hashes assetHash, valuation, metalType and merkleRoot, wraps it as an Ethereum signed message and calls ECDSA.recover (line 64). It requires authorizedIssuers[signer] (line 66), then checks the nullifier and, when a verifier is set, a Semaphore proof. OpenZeppelin's recover reverts when ecrecover returns the zero address (ECDSA.sol lines 148-150, 173), so under EIP-8151 a packet signed by an issuer whose account has real code reverts. setIssuer (lines 37-40, onlyOwner) adds or removes issuers. At the block the owner is an account without code that has sent 59 transactions, and it is itself an authorised issuer. The constructor authorizes one issuer and no IssuerUpdated log exists up to block 26,720,000 (XATU), so the owner's account is the only issuer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for issuers with code: validateMint calls only ECDSA.recover (line 64) and has no other check.
- Ruled out: an upgrade path: the scaffold reads no proxy slots and no DELEGATECALL; the issuer list is replaced by setIssuer instead.
- Ruled out: a gas fault: the recovery goes through OpenZeppelin's ecrecover call with all gas, no fixed amount.
- Ruled out: the verifier at 0x477d2a183bf60f3fba5b8d0f6ebb13c19a6e5c29 checks a Semaphore zero-knowledge proof; any exposure of that proof system is a separate issue, not this card's.
- Ruled out: a use today: no call reached the contract from block 24,000,000 to the block (XATU traces), so no caller of validateMint is named; the owner can still use it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
