---
id: yodlrouter-0487c9fe-fixed-signer
format: 2
title: 'YodlRouter: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose a payment at an outside rate and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee'
  name: YodlRouter
  code: verified
  code_url: https://etherscan.io/address/0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 28
  whose: operator
  basis: held
activity:
  txs_90d: 4187
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee'
  file: src/AbstractYodlRouter.sol
  line: 261
  has: return ECDSA.recover(ethSignedMessageHash, priceFeed.signature) == RATE_VERIFIER;
  says: verifyRateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee'
  file: src/AbstractYodlRouter.sol
  line: 18
  has: address public constant RATE_VERIFIER = 0xc71f6e1e4665d319610afA526BE529202cA13bB7;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee'
  fn: RATE_VERIFIER()(address)
  is: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  says: A signer fixed at deployment is 0xc71f6e1e4665d319610afa526be529202ca13bb7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee"
  file: "src/routers/YodlTransferRouter.sol"
  line: 96
  has: "msg.sender, params.receiver, outAmountGross, params.token, params.guards[i].payload"
  says: "yodlWithToken acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee"
  file: "src/AbstractYodlRouter.sol"
  line: 206
  has: "function sweep(address token) external {"
  says: "any token held is swept to the team's fee treasury"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payers hold the key's signature and lose a payment at an outside rate; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "376e74607bf39e07a9dc39273781ee69906a2125ccc9f35a326f9c9bfc402ce8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payers hold the key's signature and lose a payment at an outside rate; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "5c845b3d0988d157ba37d535a99ef60d69a202b99639f976bdf662dca2deb340"
related: []
---

## What happens

YodlRouter checks an ECDSA signature in verifyRateSignature and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Payers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [verifyRateSignature](https://etherscan.io/address/0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x0487c9fe08db1c21a9c3cf373a4d93623b8169ee#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xc71f…3bb7](https://etherscan.io/address/0xc71f6e1e4665d319610afa526be529202ca13bb7), an account without code.

## Reviewer notes

### Mechanism

verifyRateSignature (src/AbstractYodlRouter.sol, line 253) recovers a signer on line 261 and tests it on line 261 against a signer fixed at deployment (RATE_VERIFIER() returns 0xc71f6e1e4665d319610afa526be529202ca13bb7). Neither isValidSignature selector is in the code, so that account is never asked. RATE_VERIFIER is written on line 18 of src/AbstractYodlRouter.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: payers send the key's signature and lose a payment at an outside rate when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: payments at an outside rate have no pause or end; 4,187 transactions called the address in the 90 days before the block. A payment that uses no outside rate needs no signature.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
