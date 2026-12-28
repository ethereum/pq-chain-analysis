---
id: receiptcontrollerprivate-b4fab258-rotate-signer-before-migrating
format: 2
title: Receipt issuers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an issuer's account takes real code; the owner can authorize a new issuer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e'
  name: ReceiptControllerPrivate
  code: verified
  code_url: https://etherscan.io/address/0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize a new issuer key with setIssuer before moving any issuer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e'
  file: contracts/controllers/ReceiptControllerPrivate.sol
  line: 74
  has: address signer = ECDSA.recover(ethSignedHash, signature);
  says: validateMint recovers the receipt's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e'
  file: contracts/controllers/ReceiptControllerPrivate.sol
  line: 76
  has: require(authorizedIssuers[signer], "Invalid oracle signature");
  says: the recovered signer must be an authorized issuer
  for:
  - evidence-1
  - justification
  - what
- id: setissuer
  source: '0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e'
  file: contracts/controllers/ReceiptControllerPrivate.sol
  lines:
  - 44
  - 47
  has: function setIssuer(address _issuer, bool _authorized) external onlyOwner {
  says: the owner can add or remove issuers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e'
  fn: owner()(address)
  is: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  min: 59
  says: the owner has sent transactions
  for:
  - action
- id: owner-issuer
  call: '0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e'
  fn: authorizedIssuers(address)(bool)
  args:
  - '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
  is: 'true'
  says: the owner is an authorized issuer
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b4fab258, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: issuers gate the mint, and the owner can replace them by a direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMint needs an authorized issuer's ecrecover match; the live owner, itself an issuer, adds or removes issuers: PQ-17, INFORMATIONAL."
  claims: "df6560a303a58f3fdb25e063223a8261571d2fe37e60499855415daac1c04d10"
related: []
---

## What happens

This receipt controller accepts a mint request only when an authorized issuer signed the receipt with ECDSA. An issuer whose account takes real code no longer passes; an EIP-7702 delegation keeps working. The owner can authorize another issuer.

## Evidence

- [validateMint](https://etherscan.io/address/0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e#code) recovers the signer with ECDSA and requires it to be an authorized issuer.
- [setIssuer](https://etherscan.io/address/0xb4fab2586df5b862e2ca95d4d084af19eaf18f4e#code) lets the owner add or remove issuers; the owner is itself an authorized issuer.

## Reviewer notes

### Mechanism

validateMint (lines 57-107) decodes the receipt data, hashes receiptHash, price, category and merkleRoot as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA.recover (line 74) and requires authorizedIssuers[signer] (line 76). It then checks the nullifier and, when a verifier is set, a Semaphore proof. Under EIP-8151 an issuer whose account holds real code recovers nothing, so its receipts fail; there is no ERC-1271 path. setIssuer (lines 44-47, onlyOwner) adds or removes issuers. At the block the owner is the account 0x03cfde06db9dd820ab0f467e43f93026afb2d277, which has no code, has sent 59 transactions, and is itself an authorized issuer. onlyOwner compares msg.sender, so the owner can still call setIssuer after its own account takes real code. The contract's only logs are the ownership transfer of its deployment and the setting of the proof verifier (XATU, up to block 26,720,000), so no issuer was added or removed since: the owner's account is the only issuer. Nothing called validateMint in a transaction from block 22,000,000 to 26,720,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for issuers with code: validateMint has none (lines 72-76).
- Ruled out: a fixed gas amount for the recovery: the call goes through OpenZeppelin ECDSA.recover, which forwards all gas.
- Ruled out: the Semaphore proof check uses a BN254 verifier at 0x477d2a183bf60f3fba5b8d0f6ebb13c19a6e5c29; that is a separate classical-exposure question, not this notice.
- Ruled out: an unset owner: owner() is a live account with no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
