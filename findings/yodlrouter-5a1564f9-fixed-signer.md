---
id: yodlrouter-5a1564f9-fixed-signer
format: 2
title: Yodl router refuses signed rates once its fixed rate key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose payments at an outside rate and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6'
  name: YodlRouter
  code: verified
  code_url: https://etherscan.io/address/0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new router with a new rate key before the current key's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: const
  source: '0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6'
  file: src/AbstractYodlRouter.sol
  lines:
  - 18
  - 19
  has: 0xc71f6e1e4665d319610afA526BE529202cA13bB7;
  says: the rate key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6'
  file: src/AbstractYodlRouter.sol
  lines:
  - 324
  - 325
  has: recoverSigner(ethSignedMessageHash, priceFeed.signature) ==
  says: the recovered address is compared with RATE_VERIFIER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6'
  file: src/AbstractYodlRouter.sol
  line: 334
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: rate-path
  source: '0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6'
  file: src/AbstractYodlRouter.sol
  lines:
  - 162
  - 163
  has: if (!verifyRateSignature(priceFeeds[0])) {
  says: only an EXTERNAL_FEED rate is checked by signature
  for:
  - what
  - whose
- id: revert
  source: '0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6'
  file: src/AbstractYodlRouter.sol
  line: 164
  has: revert("Invalid signature for external price feed");
  says: a failed check reverts the conversion
  for:
  - what
  - whose
- id: verifier-eoa
  code: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: empty
  says: the rate key has no code at the block
  for:
  - justification
  - what
- id: who-sends
  source: '0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6'
  file: 'src/routers/YodlTransferRouter.sol'
  line: 125
  has: 'msg.sender,'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-5a1564f9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YodlRouter (verified): a payment that uses an external rate accepts the signed rate only from
    a key fixed in the code (a plain account at the block); Chainlink-priced and plain payments need no signature.
    Not a proxy, no owner. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the rate key must move its
    account to code; holds nothing). Candidate: whether the router is still used. Refuter agreed; no correction
    by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EXTERNAL_FEED payments revert unless ecrecover == constant RATE_VERIFIER (AbstractYodlRouter.sol:18-19,162-165,324-325,334); no owner or setter; the key has no code"
  claims: "a2a881a532dc35b6361dd3fcdec363a323c08555a6c3816a48f8f5d3bbc7cb6f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payers need the key's signature and lose payments at an outside rate; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "47df928b00adbe27c32778439613578ef4601ec97a5207bb391b1f4dd48e1279"
related: []
---

## What happens

The router converts a payment with a signed external rate only when the signature recovers to a key fixed in its code. If that key's account takes real code, payments using an external rate revert and payers can't make it vouch. Chainlink-priced and plain payments are unaffected.

## Evidence

- [verifyRateSignature](https://etherscan.io/address/0x5a1564f9b26493311a7bf6cca0873e8bb093c4f6#code) recovers the rate signature with ecrecover and compares it with the constant RATE_VERIFIER.

## Reviewer notes

### Mechanism

exchangeRate (AbstractYodlRouter.sol 131-200), called by the transfer, Uniswap and Curve payment paths, checks priceFeeds[0].feedType; for EXTERNAL_FEED (2) it calls verifyRateSignature and reverts with 'Invalid signature for external price feed' if it returns false (lines 162-165). verifyRateSignature (306-326) hashes currency, amount and deadline with the EIP-191 prefix, rejects an expired deadline, and returns recoverSigner(...) == RATE_VERIFIER; recoverSigner calls ecrecover (334). RATE_VERIFIER is a constant (18-19), 0xc71f6e1e4665d319610afA526BE529202cA13bB7. The contract is not a proxy and has no owner, so only a new deployment changes the key. Other feed types (Chainlink, null) never reach the recovery. Under the amended EIP-8151 only the key's own code could vouch for its signature. Payers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: verifyRateSignature only compares the recovered address (lines 324-325).
- Ruled out: a way to replace the key: RATE_VERIFIER is a constant (line 18) and the contract is not upgradeable.
- Ruled out: locked funds: the router holds 0 ETH and no priced tokens, and sweep sends any balance to the treasury without a signature (lines 247-264).

### Questions

- Whether the router is still used: the study's tables recorded no transaction to it in the 90 days before the block, and confirming use needs logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
