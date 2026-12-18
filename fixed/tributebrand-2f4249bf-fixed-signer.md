---
id: tributebrand-2f4249bf-fixed-signer
format: 2
title: Tribute Brand signed mints and payments stop if its verifier takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier account moves to real code; its address is fixed in the code and cannot
  be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  name: TributeBrand
  project: tribute-brand
  code: verified
  code_url: https://etherscan.io/address/0x2f4249bf32f28416891bc43e88b1df37c35faf4b#code
  copies: 2
  family: e58d743c39025dc0552cf87e835c0f39
  upgradeable: 'no'
  admin: '0x1e5a692c24dce13a5e32f21fd944fb8842f5567f'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Keep the verifier account free of real code, or deploy a new contract with a replaceable signer before moving
  it.
evidence_level: source
checks:
- id: verifier
  source: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  file: src/TributeBrand/TributeBrand.sol
  line: 103
  has: address private constant VERIFIER_ADDRESS = 0x2C1c452924C085566d764e3186a886A7eAA23229;
  says: the verifier address is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  file: src/TributeBrand/TributeBrand.sol
  line: 249
  has: if (VERIFIER_ADDRESS != ECDSA.recover(digest, signature)) revert BadSignature();
  says: the ECDSA-recovered signer must equal the constant verifier, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payment
  source: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  file: src/TributeBrand/TributeBrand.sol
  lines:
  - 170
  - 198
  has: verifySignature(uuid, mintData, expiresAt, price, signature)
  says: signedPayment and signedMint both run the verifySignature modifier
  for:
  - what
- id: nodrops
  call: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  fn: currentDrop()(address)
  reverts_with: No drops have been created yet.
  says: no drop is published at the block, so signed mints revert
  for:
  - evidence-2
  - what
- id: publish
  source: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  file: src/TributeBrand/TributeBrand.sol
  line: 151
  has: function publishDrop(address dropNFTAddress) external onlyOwner {
  says: the owner can publish a drop
  for:
  - what
- id: owner
  call: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  fn: owner()(address)
  is: '0x1e5a692c24dce13a5e32f21fd944fb8842f5567f'
  says: the owner at the block
  for:
  - what
- id: ownerlive
  nonce: '0x1e5a692c24dce13a5e32f21fd944fb8842f5567f'
  min: 699
  says: the owner is an account that has sent transactions
  for:
  - what
- id: vcode
  code: '0x2c1c452924c085566d764e3186a886a7eaa23229'
  is: empty
  says: the verifier account has no code at the block
  for:
  - justification
- id: withdraw
  source: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  file: src/TributeBrand/TributeBrand.sol
  line: 254
  has: function withdraw(address _receiver) public onlyOwner {
  says: 'ETH paid in is the operator''s: only the owner withdraws it'
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: author
  source: '0x2f4249bf32f28416891bc43e88b1df37c35faf4b'
  file: src/TributeBrand/TributeBrand.sol
  line: 60
  has: /// @author Tribute Brand LLC
  says: the verified source names Tribute Brand LLC as author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-2f4249bf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TributeBrand (verified): signedPayment and signedMint require ECDSA.recover to equal the constant
    VERIFIER_ADDRESS (lines 103, 249), with no setter, no ERC-1271 and no upgrade. No drop is published yet; signedPayment
    works now. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Reader''s correction: facts.project
    (tribute-brand) now names its check, the source''s @author Tribute Brand LLC line (TributeBrand.sol line 60).
    A second refuter read the corrected card and agreed.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TributeBrand (verified): signedPayment and signedMint require ECDSA.recover to equal the constant VERIFIER_ADDRESS (lines 103, 249), with no setter, no ERC-1271 and no upgrade. No drop is published..."
  claims: "93e18eeb57dc1f798d0271074216ce3ab87fb05dcd675940ee88a3aa3dbb02c6"
related: []
---

## What happens

Tribute Brand accepts signed payments and mints only when one verifier address, fixed in its code, signed them with ECDSA. If that account takes real code, every such signature fails; an EIP-7702 delegation keeps working. No drop is published yet, so signed mints revert; the owner can publish one.

## Evidence

- [verifySignature](https://etherscan.io/address/0x2f4249bf32f28416891bc43e88b1df37c35faf4b#code) compares the recovered signer with the constant VERIFIER_ADDRESS and reverts otherwise.
- [currentDrop](https://etherscan.io/address/0x2f4249bf32f28416891bc43e88b1df37c35faf4b#code) reverts with "No drops have been created yet." at the block.

## Reviewer notes

### Mechanism

signedPayment (lines 170-181) and signedMint (lines 188-205) run the verifySignature modifier (lines 235-252): it checks price equals msg.value and expiry, builds the EIP-712 digest with actionDigest, refuses a used digest, and requires ECDSA.recover(digest, signature) to equal VERIFIER_ADDRESS, a constant at line 103. No function changes it and the contract has no proxy. signedMint then mints from currentDrop() or drops[dropId]; drops is empty at the block, so it reverts, while signedPayment works today (it only takes the ETH and emits PaymentReceived). The owner, an account with 699 transactions, can call publishDrop (line 151) and withdraw (line 254). The verifier address has no code and nonce 0 at the block: it signs off chain, presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: verifySignature calls ECDSA.recover only (line 249).
- Ruled out: a setter for the verifier: it is a constant (line 103) and the contract is not upgradeable.
- Ruled out: the path being closed for good: the owner is a live account and can publish a drop; signedPayment needs no drop.
- Ruled out: a direct path: reservedMint mints without a signature but only for the owner (lines 207-215); users have no unsigned mint or payment.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
