---
id: simplesignedpriceoracle-6a947d49-rotate-signer-before-migrating
format: 2
title: MetaStreet price oracle signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  name: SimpleSignedPriceOracle
  project: metastreet
  code: verified
  code_url: https://etherscan.io/address/0xf84389bed9869767bc87bb5dfb93df82514ae102#code
  proxy_of: '0xf84389bed9869767bc87bb5dfb93df82514ae102'
  copies: 4
  family: 21f8a5dc949b7dcb0439fe4f84421d95
  upgradeable: 'yes'
  admin: '0xc1b6ba2bdea9625ced0d876a9a4431a43996569d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf84389bed9869767bc87bb5dfb93df82514ae102'
  file: contracts/oracle/SimpleSignedPriceOracle.sol
  line: 170
  has: address signerAddress = ECDSA.recover(
  says: the quote signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf84389bed9869767bc87bb5dfb93df82514ae102'
  file: contracts/oracle/SimpleSignedPriceOracle.sol
  line: 188
  has: if (signerAddress != _priceOracleSigners[collateralToken]) revert InvalidSigner();
  says: the recovered address must equal the collection's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf84389bed9869767bc87bb5dfb93df82514ae102'
  file: contracts/oracle/SimpleSignedPriceOracle.sol
  lines:
  - 269
  - 270
  has: function setSigner(address collateralToken, address signer) external onlyOwner { _priceOracleSigners[collateralToken]
    = signer;
  says: setSigner, owner only, replaces a collection's stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  fn: owner()(address)
  is: '0xb3520504038d6a52a146c2bd6f415e7a381f1f05'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb3520504038d6a52a146c2bd6f415e7a381f1f05'
  min: 1
  says: the owner is a live account that has sent a transaction
  for:
  - action
  - evidence-2
  - justification
  - what
- id: codeless
  code: '0xb3520504038d6a52a146c2bd6f415e7a381f1f05'
  is: empty
  says: the owner and quote signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer
  call: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  fn: priceOracleSigner(address)(address)
  args:
  - '0x20b7287a72c68602a6b9e3b7f0d8ac0e1b02d2b4'
  is: '0xb3520504038d6a52a146c2bd6f415e7a381f1f05'
  says: the stored signer for White Natural Diamonds is the owner
  for:
  - action
  - evidence-2
  - what
- id: wnd
  call: '0x20b7287a72c68602a6b9e3b7f0d8ac0e1b02d2b4'
  fn: name()(string)
  is: White Natural Diamonds
  says: the collection whose stored signer was set is named White Natural Diamonds
  for:
  - evidence-2
  - what
- id: settx
  tx: '0x3b563fa3e37c914b47043f0ebc5be0743504ffcf9ec80a714de3d3b7fd0c60f9'
  to: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  ok: true
  says: the owner's setSigner transaction succeeded
  for:
  - evidence-2
- id: setlog
  logs: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  topic: '0x2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb'
  from: 20977516
  to: 20977516
  count: 1
  has: 000000000000000000000000b3520504038d6a52a146c2bd6f415e7a381f1f05
  says: a SignerUpdated event in that block names the collection and the owner as signer
  for:
  - evidence-2
- id: deployowner
  logs: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 20972074
  to: 20972074
  count: 1
  has: 000000000000000000000000b3520504038d6a52a146c2bd6f415e7a381f1f05
  says: the proxy was initialized with this owner at deployment
  for:
  - notes
- id: initialized
  storage: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  slot: 4
  is: 1
  says: the proxy is initialized
  for:
  - notes
- id: implementation
  storage: '0x6a947d4910b717af397eaa05a6f41d3cd565e3c5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf84389bed9869767bc87bb5dfb93df82514ae102'
  says: the proxy's EIP-1967 implementation slot points to the oracle code
  for:
  - notes
- id: team
  source: '0xf84389bed9869767bc87bb5dfb93df82514ae102'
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
- who: r-6a947d49, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MetaStreet SimpleSignedPriceOracle proxy: _verifyQuote recovers an ECDSA signer and requires the
    stored signer for the collateral token (White Natural Diamonds); a signer account with real code is refused
    until the owner calls setSigner; INFORMATIONAL migration notice, PQ-17, nothing breaks until a holder moves
    its account to code. Fix: call setSigner with a new signer before the current one takes real code. Correction:
    dropped the open question about which pools read the oracle (the source names no consumer and none was identified,
    and the notice does not depend on them) and noted that in the checks; the refuter agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: _verifyQuote compares ECDSA.recover with _priceOracleSigners (line 188), setSigner is onlyOwner (269); signer 0xb352\u20261f05 codeless, nonce 1."
  claims: "8b46f4afef598921b0560941597a5330f067a314f26ef064359dd85c36037e7e"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: _verifyQuote compares ECDSA.recover with _priceOracleSigners (line 188), setSigner is onlyOwner (269); signer 0xb352\u20261f05 codeless, nonce 1."
  claims: "8b46f4afef598921b0560941597a5330f067a314f26ef064359dd85c36037e7e"
related: []
---

## What happens

This oracle prices collateral tokens from quotes signed with ECDSA by one stored signer per collection. The White Natural Diamonds collection's signer is a plain account; if that account takes real code, its quotes fail until the owner sets a new signer, while an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xf84389bed9869767bc87bb5dfb93df82514ae102#code) recovers each quote's signer with ECDSA and requires the collection's stored signer.
- The owner [set the signer](https://etherscan.io/tx/0x3b563fa3e37c914b47043f0ebc5be0743504ffcf9ec80a714de3d3b7fd0c60f9) for the White Natural Diamonds collection; setSigner can replace it.
- The signer [0xb352…1f05](https://etherscan.io/address/0xb3520504038d6a52a146c2bd6f415e7a381f1f05) has no code at the block.

## Reviewer notes

### Mechanism

Proxy 0x6a947d4910b717af397eaa05a6f41d3cd565e3c5 is an ERC-1967 transparent proxy: implementation slot 0xf84389bed9869767bc87bb5dfb93df82514ae102, admin slot 0xc1b6ba2bdea9625ced0d876a9a4431a43996569d, initialized flag (slot 4) = 1. price (lines 227-255) decodes SignedQuote[] and calls _verifyQuote for each token ID. _verifyQuote (lines 150-189) checks token, token ID, currency, non-zero price and the time window, recovers the EIP-712 signer with OpenZeppelin ECDSA.recover (line 170), and reverts InvalidSigner unless it equals _priceOracleSigners[collateralToken] (line 188). setSigner (lines 269-273, onlyOwner) writes that mapping. At block 26,438,999 the proxy's owner() is 0xb3520504038d6a52a146c2bd6f415e7a381f1f05, an account with no code and nonce 1; priceOracleSigner of White Natural Diamonds (WND, 0x20b7287a72c68602a6b9e3b7f0d8ac0e1b02d2b4) is the same account. That signer was set by the owner's only transaction, 0x3b563fa3e37c914b47043f0ebc5be0743504ffcf9ec80a714de3d3b7fd0c60f9 at block 20,977,516 (SignerUpdated log: collection in topic 1, signer in data); the proxy was deployed at block 20,972,074 and initialized with that owner. Under EIP-8151, if the signer's account takes real code, ecrecover returns nothing, ECDSA.recover reverts, and price reverts for that collection until the owner calls setSigner.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _verifyQuote calls only ECDSA.recover (line 170) and compares the result (line 188).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover precompile through Solidity, which forwards all gas.
- Ruled out: an unused implementation: this address is the proxy, initialized (slot 4 = 1) with owner 0xb352...1f05, and its owner set a signer through it.
- Ruled out: other collections with a signer set: the owner's nonce is 1 and its only transaction is the setSigner call for White Natural Diamonds, so the mapping holds only that entry.
- Ruled out: Who reads the oracle's price: the source names no consumer and no dependent address was identified in the dossier; price is a view function and the notice does not depend on its callers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
