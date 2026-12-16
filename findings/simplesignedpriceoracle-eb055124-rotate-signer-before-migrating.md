---
id: simplesignedpriceoracle-eb055124-rotate-signer-before-migrating
format: 2
title: MetaStreet price oracle signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a quote signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb055124c5d5ffb682c3027517223a47e416a801'
  name: SimpleSignedPriceOracle
  project: metastreet
  code: verified
  code_url: https://etherscan.io/address/0xf30fd6d4fc05330868d7f5ba0671f7888ac9892c#code
  proxy_of: '0xf30fd6d4fc05330868d7f5ba0671f7888ac9892c'
  copies: 2
  family: 4fda86bc3a067bafb49f9d9dca85d737
  upgradeable: 'yes'
  admin: '0xc1b6ba2bdea9625ced0d876a9a4431a43996569d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before any quote signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf30fd6d4fc05330868d7f5ba0671f7888ac9892c'
  file: contracts/oracle/SimpleSignedPriceOracle.sol
  line: 170
  has: address signerAddress = ECDSA.recover(
  says: the quote signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xf30fd6d4fc05330868d7f5ba0671f7888ac9892c'
  file: contracts/oracle/SimpleSignedPriceOracle.sol
  line: 188
  has: if (signerAddress != _priceOracleSigners[collateralToken]) revert InvalidSigner();
  says: the recovered address must equal the collection's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf30fd6d4fc05330868d7f5ba0671f7888ac9892c'
  file: contracts/oracle/SimpleSignedPriceOracle.sol
  lines:
  - 261
  - 262
  has: _priceOracleSigners[collateralToken] = signer;
  says: setSigner, owner only, replaces a collection's signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xeb055124c5d5ffb682c3027517223a47e416a801'
  fn: owner()(address)
  is: '0x4fe130bab0cc799c8c497d3e4aa51c1f1fe2028b'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0x4fe130bab0cc799c8c497d3e4aa51c1f1fe2028b'
  min: 763
  says: the owner is a live account that has sent 763 transactions
  for:
  - action
  - justification
- id: signer
  call: '0xeb055124c5d5ffb682c3027517223a47e416a801'
  fn: priceOracleSigner(address)(address)
  args:
  - '0xe1ccebbd50b1b9f9669c1adff842b4ea95a336d3'
  is: '0x7cbc1044606b342c9158b438c54d43e7aa21ccc5'
  says: the stored signer for the Watch-backed NFTs collection
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x7cbc1044606b342c9158b438c54d43e7aa21ccc5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: wbn
  call: '0xe1ccebbd50b1b9f9669c1adff842b4ea95a336d3'
  fn: name()(string)
  is: Watch-backed NFTs by Watches.io
  says: the collection the signer quotes for
  for:
  - what
- id: settx
  tx: '0xaad0bb606d297302b77aa2c7f36364d47db0abad0d048da6f0b3fac5dd8f66af'
  to: '0xeb055124c5d5ffb682c3027517223a47e416a801'
  ok: true
  says: the owner's setSigner transaction succeeded
  for:
  - evidence-2
- id: team
  source: '0xf30fd6d4fc05330868d7f5ba0671f7888ac9892c'
  file: contracts/oracle/SimpleSignedPriceOracle.sol
  line: 11
  has: '@author MetaStreet Labs'
  says: the verified source names MetaStreet Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eb055124, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaStreet SimpleSignedPriceOracle (proxy): accepts a price quote only if ECDSA recovers the
    stored signer for that collection, with no ERC-1271 path; the owner, a live account without code, can replace
    a signer with setSigner. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL. Stays a candidate on the
    author''s open question of which other collections have signers and which pools read this oracle. The refuter
    agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyQuote compares ECDSA.recover (l.170) with the stored signer (l.188); owner-only setSigner (l.261) replaces it; signer and owner are codeless at the block"
  claims: "a74f8bb18cc98fba18a85cb1feb72601b3e5b4a3ce42358a6d25a6796d74400a"
related: []
---

## What happens

This oracle prices NFT collateral from quotes signed with ECDSA by one stored signer per collection. The Watches.io collection's signer is a plain account; if it moves to real code, its quotes fail until the owner sets a new signer.

## Evidence

- The [verified source](https://etherscan.io/address/0xf30fd6d4fc05330868d7f5ba0671f7888ac9892c#code) recovers each quote's signer with ECDSA and requires the stored signer of the collection.
- The owner [set the signer](https://etherscan.io/tx/0xaad0bb606d297302b77aa2c7f36364d47db0abad0d048da6f0b3fac5dd8f66af) for the Watches.io collection; setSigner can replace it.

## Reviewer notes

### Mechanism

price (lines 219-247) decodes signed quotes and calls _verifyQuote for each token ID. _verifyQuote (lines 150-189) checks token, currency, non-zero price and the time window, recovers the EIP-712 signer with OpenZeppelin ECDSA.recover (line 170), and reverts InvalidSigner unless it equals _priceOracleSigners[collateralToken] (line 188). setSigner (line 261, onlyOwner) writes that mapping. At block 26,438,999 the proxy's owner() is 0x4fe1...028b, an account without code and nonce 763; priceOracleSigner of Watch-backed NFTs (WBN, 0xe1cc...36d3) is 0x7cbc...ccc5, an account without code and nonce 178, set in the transaction of block 20,418,231 by the owner. Under EIP-8151, if that signer's account takes real code, ecrecover returns nothing and ECDSA.recover reverts, so price reverts for that collection until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyQuote calls only ECDSA.recover (line 170) and compares the result (line 188).
- Ruled out: an unused implementation: this proxy was initialized (owner set at the block) and its owner set a signer through it.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover through Solidity, which forwards all gas.
- Ruled out: funds at stake here: the oracle holds no ETH or priced tokens at the block and price is a view function; pools that read it are not identified.

### Questions

- Which other collections have a signer set, and which MetaStreet pools read this oracle? Only SignerUpdated logs and the pools' configuration show it; the first 6,000 blocks after deployment (block 20,418,187) hold one SignerUpdated event.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
