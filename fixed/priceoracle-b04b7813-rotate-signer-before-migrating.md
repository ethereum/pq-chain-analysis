---
id: priceoracle-b04b7813-rotate-signer-before-migrating
format: 2
title: Mimic price oracle signer must be rotated before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signer 0xb3af...0790 moves to real code; an authorized account can allow another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb04b7813bf44fa7bb5c8e8cfc38cd770ffb3ca38'
  name: PriceOracle
  code: verified
  code_url: https://etherscan.io/address/0xda17f000985b2795b7b6c48384ba877f317e7dc5#code
  proxy_of: '0xda17f000985b2795b7b6c48384ba877f317e7dc5'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Allow a new signer with setSigner, then remove 0xb3af...0790, before that account takes real code.
evidence_level: source
checks:
- id: c1
  source: '0xda17f000985b2795b7b6c48384ba877f317e7dc5'
  file: contracts/PriceOracle.sol
  line: 307
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(getPricesDigest(prices), signature);
  says: The price-list signer is recovered with ECDSA tryRecover.
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xda17f000985b2795b7b6c48384ba877f317e7dc5'
  file: contracts/PriceOracle.sol
  line: 309
  has: bool isSignerValid = error == ECDSA.RecoverError.NoError && isSignerAllowed(recovered);
  says: The recovered address must be an allowed signer.
  for:
  - evidence-1
  - justification
  - what
- id: c4
  source: '0xda17f000985b2795b7b6c48384ba877f317e7dc5'
  file: contracts/PriceOracle.sol
  line: 193
  has: function setSigner(address signer, bool allowed) external override nonReentrant authP(authParams(signer,
    allowed)) {
  says: setSigner is gated by the Authorizer.
  for:
  - action
  - evidence-1
  - justification
- id: s-return
  source: '0xda17f000985b2795b7b6c48384ba877f317e7dc5'
  file: contracts/PriceOracle.sol
  has: return price.rate;
  line: 181
  says: The signed rate is returned unchanged for a matching pair.
  for:
  - notes
- id: fallback
  source: '0xda17f000985b2795b7b6c48384ba877f317e7dc5'
  file: contracts/PriceOracle.sol
  has: return getPrice(base, quote);
  says: without matching signed data the oracle falls back to its on-chain feeds
  line: 185
  for:
  - what
- id: signers
  call: '0xb04b7813bf44fa7bb5c8e8cfc38cd770ffb3ca38'
  fn: getAllowedSigners()(address[])
  is:
  - '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  says: one allowed signer at the block
  for:
  - action
  - justification
  - what
- id: sgcode
  code: '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  is: empty
  says: the signer has no code
  for:
  - what
- id: sgnonce
  nonce: '0xb3afb6db38a8e72905165c1fbb96772e63560790'
  min: 180000
  says: the signer sends transactions
  for:
  - what
- id: auth
  call: '0xb04b7813bf44fa7bb5c8e8cfc38cd770ffb3ca38'
  fn: authorizer()(address)
  is: '0xbbf4362611804c9f7856574889e3a5de6673b08b'
  says: the Authorizer that gates setSigner
  for:
  - action
  - justification
- id: clone
  bytecode: '0xb04b7813bf44fa7bb5c8e8cfc38cd770ffb3ca38'
  has: da17f000985b2795b7b6c48384ba877f317e7dc5
  says: the address is a fixed clone of the PriceOracle implementation
  for:
  - notes
- id: no1271
  bytecode: '0xda17f000985b2795b7b6c48384ba877f317e7dc5'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mimic price oracle signer must be rotated before taking real code. This Mimic oracle accepts
    a signed price list only if ECDSA recovers it to an allowed signer, today only 0xb3af...0790, an active account
    with no code. If that account takes real code, every call with signed prices reverts (an EIP-7702 delegation
    keeps working); only on-chain feeds still answer. Allow a new signer with setSigner, then remove 0xb3af...0790,
    before that account takes real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry. Refuter
    agreed.'
related: []
---

## What happens

This Mimic oracle accepts a signed price list only if ECDSA recovers it to an allowed signer, today only 0xb3af...0790, an active account with no code. If that account takes real code, every call with signed prices reverts (an EIP-7702 delegation keeps working); only on-chain feeds still answer.

## Evidence

- [_decodePricesData](https://etherscan.io/address/0xda17f000985b2795b7b6c48384ba877f317e7dc5#code) recovers the price signer with ECDSA and reverts unless it is allowed; setSigner is gated by the Authorizer.

## Reviewer notes

### Mechanism

getPrice(base, quote, data) calls _decodePricesData (303-312): ECDSA.tryRecover over the prices digest, then a revert unless isSignerAllowed(recovered); there is no ERC-1271 path. A matching entry's rate is returned (line 181); without signed data it falls back to on-chain feeds (line 185). setSigner (line 193) is authP through the Authorizer 0xbbf4...b08b. The only allowed signer, 0xb3af...0790, has no code and a nonce above 180,000 at the block. The address is a clone of 0xda17...7dc5.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the implementation has no 0x1626ba7e selector.

### Questions

- Which accounts hold the Authorizer permission for setSigner on this oracle at block 26,438,999 (the Authorizer's permission logs), and are they live?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
