---
id: yodlrouter-37f17bc0-fixed-signer
format: 2
title: Yodl router's fixed rate signer must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose a payment at an outside rate and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37f17bc0e317aaaf663908ddbbca296e2119eb2b'
  name: YodlRouter
  code: verified
  code_url: https://etherscan.io/address/0x37f17bc0e317aaaf663908ddbbca296e2119eb2b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the rate verifier key free of real code, or deploy a new router with another verifier before it moves.
evidence_level: source
checks:
- id: const
  source: '0x37f17bc0e317aaaf663908ddbbca296e2119eb2b'
  file: src/AbstractYodlRouter.sol
  line: 18
  has: address public constant RATE_VERIFIER = 0xc71f6e1e4665d319610afA526BE529202cA13bB7;
  says: the rate verifier is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x37f17bc0e317aaaf663908ddbbca296e2119eb2b'
  file: src/AbstractYodlRouter.sol
  line: 261
  has: return ECDSA.recover(ethSignedMessageHash, priceFeed.signature) == RATE_VERIFIER;
  says: the recovered signer must equal the constant verifier
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0x37f17bc0e317aaaf663908ddbbca296e2119eb2b'
  file: src/AbstractYodlRouter.sol
  lines:
  - 141
  - 143
  has: revert("Invalid signature for external price feed");
  says: an external-feed payment reverts when the rate signature does not verify
  for:
  - what
- id: vcode
  code: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: empty
  says: the verifier account has no code at the block
  for:
  - action
- id: "who-sends"
  source: "0x37f17bc0e317aaaf663908ddbbca296e2119eb2b"
  file: "src/routers/YodlTransferRouter.sol"
  line: 96
  has: "msg.sender, params.receiver, outAmountGross, params.token, params.guards[i].payload"
  says: "yodlWithToken acts for its sender: payers send it with the signature"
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
- who: r-37f17bc0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YodlRouter (verified): payments with a signed external rate need a signature from RATE_VERIFIER,
    a key fixed in the code (0xc71f...3bb7, plain) with no setter, recovered by ecrecover with all gas (ECDSA.sol
    line 142), not a proxy. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds nothing. The refuter agreed and checked
    the gas the author had left open.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: constant RATE_VERIFIER (AbstractYodlRouter.sol:18) must equal ECDSA.recover (:261) or EXTERNAL_FEED payments revert (:141-143); no setter, not a proxy, key has no code"
  claims: "b6d46f4cc502208d3f483b5f3731f7a7225f423ff4a2c1e2ec7a35608d4391b4"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "4c4020e15b17badab1b1266f0055fc2168d6bc2adaa79105ce0179800069b1ce"
related: []
---

## What happens

Yodl's payment router accepts an external exchange rate only when it is signed by one verifier key written into its code. If that key's account takes real code, every payment using a signed external rate reverts. Payers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyRateSignature](https://etherscan.io/address/0x37f17bc0e317aaaf663908ddbbca296e2119eb2b#code) recovers the rate signature and compares it with the constant RATE_VERIFIER.

## Reviewer notes

### Mechanism

Payments with a price feed of type EXTERNAL_FEED call verifyRateSignature (AbstractYodlRouter.sol 141-143), which recovers an eth-signed hash of currency, amount and deadline with ECDSA.recover and requires it to equal the constant RATE_VERIFIER (line 18, 261); otherwise it reverts. The contract is not a proxy and has no setter for the verifier. Chainlink-feed and plain payments do not use the signature. Amended text: payers need the key's signature and lose a payment at an outside rate when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifyRateSignature has none (line 261).
- Ruled out: a setter or upgrade for the verifier: RATE_VERIFIER is a constant and the router is not upgradeable.
- Ruled out: the verifier already holding real code: its code is empty at the block, and it has sent no transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
