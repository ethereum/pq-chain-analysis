---
id: vaitoken-9f801c1f-fixed-signer
format: 2
title: 'VAIToken: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the gasless call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f801c1f02af03cc240546dadef8e56cd46ea2e9'
  name: VAIToken
  code: verified
  code_url: https://etherscan.io/address/0x9f801c1f02af03cc240546dadef8e56cd46ea2e9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9f801c1f02af03cc240546dadef8e56cd46ea2e9'
  file: VAIToken.sol
  line: 1913
  has: if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == _trustedSigner) {
  says: acceptRelayedCall recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9f801c1f02af03cc240546dadef8e56cd46ea2e9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9f801c1f02af03cc240546dadef8e56cd46ea2e9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9f801c1f02af03cc240546dadef8e56cd46ea2e9'
  file: VAIToken.sol
  line: 1881
  has: _trustedSigner = trustedSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: "who-sends"
  source: "0x9f801c1f02af03cc240546dadef8e56cd46ea2e9"
  file: "VAIToken.sol"
  line: 1913
  has: "if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == _trustedSigner) {"
  says: "a relayed holder's request is approved only on the trusted signer's signature, which the relay hub passes on"
  for:
  - what
  - justification
  - notes
- id: live
  source: '0x9f801c1f02af03cc240546dadef8e56cd46ea2e9'
  file: VAIToken.sol
  lines:
  - 1887
  - 1919
  has: return _rejectRelayedCall(uint256(GSNRecipientSignatureErrorCodes.INVALID_SIGNER));
  says: acceptRelayedCall only approves on the signer match and otherwise rejects; no pause or window
  for:
  - what
  - justification
- id: signer-slot
  storage: "0x9f801c1f02af03cc240546dadef8e56cd46ea2e9"
  slot: "0xa"
  is: "0x00000000000000000000000072467b9c36dc52b30f2eafdeffe20be425a702b1"
  says: "the stored trusted signer is 0x7246...02b1"
  for:
  - what
  - justification
- id: signer-code
  code: "0x72467b9c36dc52b30f2eafdeffe20be425a702b1"
  is: "empty"
  says: "it has no code at the block"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptRelayedCall approves only when ECDSA recover == _trustedSigner written at deployment (lines 1881, 1913), no 1271/writer; live with no pause or window; holders lose gasless call, unfixed third-party"
  claims: "2a2a9779c4a6a362f4ec3b0e9607c477d4964d88c3ff027c4e653c3f0a5376c7"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptRelayedCall approves only when ECDSA recover == _trustedSigner (slot 0xa, written at line 1881, checked at 1913), no 1271/writer; live with no pause or window; holders lose gasless call, unfixed third-party"
  claims: "1b7ce0c93c16bd89f12d99acc033ec59cdbf741364d1f52f537de918eb5b98ee"
related: []
---

## What happens

VAIToken accepts a call to acceptRelayedCall only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Holders cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0x9f801c1f02af03cc240546dadef8e56cd46ea2e9#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9f801c1f02af03cc240546dadef8e56cd46ea2e9#code); the verified source has no function that writes it afterwards.

## Reviewer notes

### Mechanism

acceptRelayedCall (VAIToken.sol, line 1887) recovers a signer on line 1913 and tests it on line 1913 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _trustedSigner is written on line 1881 of VAIToken.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: holders need the key's signature and lose the gasless call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed path is live: acceptRelayedCall checks only that the recovered signer equals _trustedSigner (live), with no pause or window in the source; 10 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: a check ties the signer to the contract.
