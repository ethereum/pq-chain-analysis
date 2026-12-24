---
id: hashflowpool-741c939c-pool-quote-signer
format: 2
title: Hashflow pool pays out market makers' funds on quantum-forgeable ECDSA quotes
status: confirmed
severity: MEDIUM
justification: Signer rotates only to another ECDSA key, so Hashflow must ship a new pool implementation; MEDIUM.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x741c939c644576433ca03c368ade3352e3252b35'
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
  txs_90d: 54280
impact: funds-loss
action: Ship a pool implementation that verifies quotes with a post-quantum signature, and move liquidity and approvals
  to it.
evidence_level: source
checks:
- id: c1
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 131
  has: quoteHash.recover(quote.signature) == signerConfig.signer,
  says: tradeRFQT accepts a quote only if ECDSA recovers the signer.
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 176
  has: quoteHash.recover(quote.makerSignature) == signerConfig.signer,
  says: tradeRFQM accepts a quote only if ECDSA recovers the signer.
  for:
  - what
- id: c6
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses ecrecover (secp256k1 ECDSA).
  for:
  - what
- id: c7
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 423
  has: function updateSigner(address newSigner)
  says: updateSigner exists to set a new signer address.
  for:
  - action
  - evidence-3
  - justification
- id: new-ext
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  has: _transferFromExternalAccount(
  line: 156
  says: tradeRFQT pays the trader from the quote's external account.
  for:
  - evidence-2
  - what
  - whose
- id: new-swap
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  has: signerConfig.signer = newSigner;
  line: 434
  says: updateSigner only replaces the signer address.
  for:
  - action
  - evidence-3
  - justification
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
  call: "0x741c939c644576433ca03c368ade3352e3252b35"
  fn: operations()(address)
  is: "0xe8736af1926e9d8f5a6602fbbb0893b26436d710"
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
  claims: "ae0525dc2ef44d64e651bac029a852cdc95a735a076c4ec7545768a6eb7a0378"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose operator holds: removeLiquidity and updateSigner are authorizedOperations (operations only) and operations() names the maker's account; no deposit path for others."
  claims: "03f6d68d7087a4a3151c61cf4827b6a055466568a7f8ece52b061687eb2f79c8"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Quote recovery to signerConfig.signer (lines 131/176) and updateSigner only writing that address (line 434) are as the card says; all nine checks re-ran ok at the block."
  claims: "9fdd99395e4677607c3d41a522b31ea94c34d8ae854d8a1f0d993747f5e66959"
related: []
---

## What happens

This Hashflow pool pays out quote tokens to traders on RFQ quotes, accepting a quote only if ECDSA recovers the pool's signer address. A quantum attacker who derives the signer key from its public signatures can sign quotes that send approved tokens from the quoted external account to themselves.

## Evidence

- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) requires the quote signature to recover to the configured signer.
- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) pays from the quote's external account when one is set.
- [updateSigner](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) only swaps the address that ECDSA recovery must match.

## Reviewer notes

### Mechanism

tradeRFQT (line 131), tradeRFQM (176), tradeXChainRFQT (229) and tradeXChainRFQM (295) are authorizedRouter and require quoteHash.recover(signature) == signerConfig.signer, using OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 139). tradeRFQT/tradeRFQM then pay quoteTokenAmount to quote.trader via _transferFromPool or, if quote.externalAccount != 0, _transferFromExternalAccount (lines 153-162, 190-203), spending approvals the external account gave the pool. isValidSignature (line 348) also accepts any signature recovering to the signer. updateSigner (423-436, authorizedOperations) only replaces the signer address (line 434); the clone's logic is fixed, so the scheme cannot change. killswitchOperations (439-449) is router-only and can disable the pool.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The pool itself holds about $0; exposure for this pool is via its signer/operations EOA's approvals.
- whose: operator. The pool takes no deposits from others: only its operations account (the market maker) withdraws (removeLiquidity) or changes the signer, and an external account pays only when it approved the pool. The pool holds $0 at the block.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-17: whose set to operator for #3362 by casparschwa's agent, from the operations-only withdrawal and the pool's operations() read.
