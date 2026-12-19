---
id: hashflowpool-dba43296-pool-quote-signer
format: 2
title: Hashflow Kipseli pool pays out on quotes a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Signer rotates only to another ECDSA key; Hashflow must ship a new pool implementation and the maker
  must move.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdba432967f1f8f84c90856684cc7962095190015'
  name: HashflowPool
  project: hashflow
  code: verified
  code_url: https://etherscan.io/address/0xdba432967f1f8f84c90856684cc7962095190015#code
  proxy_of: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  copies: 51
  family: '0xca28fad3051a7f14abc7d795428753921b4b36ee93f908cbc1519a8ac3cb8685'
  upgradeable: 'no'
value:
  usd: 210
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Deploy a pool implementation that verifies quotes with a post-quantum signature, then move liquidity and
  approvals to it.
evidence_level: source
checks:
- id: c1
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 131
  has: quoteHash.recover(quote.signature) == signerConfig.signer,
  says: tradeRFQT requires ECDSA recovery to the configured signer.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 176
  has: quoteHash.recover(quote.makerSignature) == signerConfig.signer,
  says: tradeRFQM requires ECDSA recovery to the configured signer.
  for:
  - what
- id: c6
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses ecrecover (secp256k1).
  for:
  - what
- id: c7
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 423
  has: function updateSigner(address newSigner)
  says: updateSigner sets a new signer address.
  for:
  - action
  - evidence-3
  - justification
- id: ext
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  has: _transferFromExternalAccount(
  line: 156
  says: tradeRFQT pays from the quote's external account.
  for:
  - evidence-2
  - what
  - whose
- id: upd
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  has: signerConfig.signer = newSigner;
  line: 434
  says: updateSigner only replaces the signer address.
  for:
  - evidence-3
- id: ops-only
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 97
  has: _msgSender() == operations,
  says: only the pool's operations account withdraws or changes the signer
  for:
  - whose
  - notes
- id: withdraw
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 385
  has: ) external override authorizedOperations {
  says: removeLiquidity is limited to the operations account
  for:
  - whose
  - notes
- id: operations
  call: '0xdba432967f1f8f84c90856684cc7962095190015'
  fn: operations()(address)
  is: '0x4f2a98555dd7d3d4f66a5467b4c210806c4feeda'
  says: the market maker's operations account for this pool
  for:
  - whose
  - notes
- id: project-ref
  ref: "https://github.com/hashflownetwork/x-protocol/tree/e41cfaadac7d9bacfa368be904a93bd98b5a2df6/evm/deployed-contracts"
  says: Hashflow's own deployment record names its factory 0xdE828fdc and pool implementation 0xCa310B1B, which this pool runs
  for: [project]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review22)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews: []
related:
- hashflowpool-478eca1b-pool-quote-signer
---

## What happens

This pool pays out RFQ trades when the quote's ECDSA signature recovers to the configured signer. A quantum attacker who derives the signer key from its public signatures can sign quotes that send the pool's or an approving external account's tokens to themselves.

## Evidence

- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) requires the quote signature to recover to the configured signer.
- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) pays from the quote's external account when one is named.
- [updateSigner](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) only swaps the signer address that ecrecover must return.

## Reviewer notes

### Mechanism

The same code family as 0x478eca1b93865dca0b9f325935eb123c8a4af011 (the same code), whose reviewed card (hashflowpool-478eca1b-pool-quote-signer) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (operations) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-17: Written by script from the reviewed card of the same code (hashflowpool-478eca1b-pool-quote-signer), by tools/copies.py; no reader has read this address.
- 2026-12-17: project check added by hand for #3362: a ref to Hashflow's deployment record of the factory, as tools/copies.py does not carry one.
