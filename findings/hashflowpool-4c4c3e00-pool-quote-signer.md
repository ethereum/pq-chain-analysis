---
id: hashflowpool-4c4c3e00-pool-quote-signer
format: 2
title: Hashflow pool accepts ECDSA-signed quotes that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Quotes are trusted on one ECDSA key that operations can only swap for another; Hashflow must ship
  a new pool.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c4c3e005c6cb9ce249a267f28299293a628cf38'
  name: HashflowPool
  project: hashflow
  code: verified
  code_url: https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code
  proxy_of: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  copies: 51
  family: '0xca28fad3051a7f14abc7d795428753921b4b36ee93f908cbc1519a8ac3cb8685'
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 492
impact: funds-loss
action: Ship a pool implementation that verifies quotes with a post-quantum signature and move liquidity and approvals
  to it.
evidence_level: source
checks:
- id: c1
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 131
  has: quoteHash.recover(quote.signature) == signerConfig.signer,
  says: tradeRFQT requires the quote signature to ECDSA-recover to the signer.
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
  says: tradeRFQM requires the maker signature to ECDSA-recover to the signer.
  for:
  - what
- id: c6
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile (secp256k1).
  for:
  - what
- id: c7
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 423
  has: function updateSigner(address newSigner)
  says: updateSigner sets a new signer address, keeping the ECDSA scheme.
  for:
  - action
  - evidence-3
  - justification
- id: ext
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  has: _transferFromExternalAccount(
  line: 156
  says: tradeRFQT pays the trader from the quote's external account.
  for:
  - evidence-2
  - what
  - whose
- id: ops-only
  source: "0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1"
  file: "contracts/pools/HashflowPool.sol"
  line: 97
  has: "_msgSender() == operations,"
  says: only the pool's operations account withdraws or changes the signer
  for: [whose, notes]
- id: withdraw
  source: "0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1"
  file: "contracts/pools/HashflowPool.sol"
  line: 385
  has: ") external override authorizedOperations {"
  says: removeLiquidity is limited to the operations account
  for: [whose, notes]
- id: operations
  call: "0x4c4c3e005c6cb9ce249a267f28299293a628cf38"
  fn: operations()(address)
  is: "0x50c03775c8e5b6227f1e00c4b3e479b4a7c57983"
  says: the market maker's operations account for this pool
  for: [whose, notes]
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
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: tradeRFQT pays the trader from the quote's external account., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "0171d1d8828da5cf68e8ea9dde0a45e96430d98c5b303556a9999ecabf6aa2eb"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose operator holds: removeLiquidity and updateSigner are authorizedOperations (operations only) and operations() names the maker's account; no deposit path for others."
  claims: "98630208258c323c4c4bb5f79fb3d45f16eb9a4b3ec95b8338fed37be871dffd"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tradeRFQT recovers the quote to signerConfig.signer (line 131) and updateSigner only swaps that address (line 423): the signed path and its only control are as the card says."
  claims: "70964a77d2af6ec9ddf473c2e397dd1ab687145624a9bc4daf671a9620b89055"
related: []
---

## What happens

This Hashflow pool pays out RFQ trades from itself or an approved external account when the quote recovers to its signer. A quantum attacker who recovers the signer key signs quotes that send approved tokens to themselves.

## Evidence

- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) accepts a quote only if ECDSA recovers the configured signer.
- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) pays from the quote's external account when one is named.
- [updateSigner](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) only replaces the signer address.

## Reviewer notes

### Mechanism

tradeRFQT (lines 112-163), tradeRFQM (166-204), tradeXChainRFQT (207-251) and tradeXChainRFQM (282-309) are authorizedRouter and require quoteHash.recover(signature) == signerConfig.signer (lines 131, 176, 229, 295), using OpenZeppelin ECDSA tryRecover, which calls ecrecover (ECDSA.sol line 139). tradeRFQT and tradeRFQM then pay quoteTokenAmount via _transferFromPool or, if quote.externalAccount is set, _transferFromExternalAccount (lines 153-162, 190-203), so amounts and paying account are whatever the signer signed. isValidSignature (line 348) also accepts any signature recovering to the signer. updateSigner (lines 423-436, authorizedOperations) only replaces the address ecrecover must return; killswitchOperations (439-449) is router-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The pool itself holds no tokens; exposure is the external account's approvals.
- whose: operator. The pool takes no deposits from others: only its operations account (the market maker) withdraws (removeLiquidity) or changes the signer, and an external account pays only when it approved the pool. The pool holds $0 at the block.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-17: whose set to operator for #3362 by casparschwa's agent, from the operations-only withdrawal and the pool's operations() read.
