---
id: presaleaccesscontrolhandler-6111599c-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6111599caf68b1c5acdadf85ef309a191bbba7b7'
  name: PresaleAccessControlHandler
  code: verified
  code_url: https://etherscan.io/address/0x6111599caf68b1c5acdadf85ef309a191bbba7b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x814858ad31778589a2049b3399963fb3ba942c76'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6111599caf68b1c5acdadf85ef309a191bbba7b7'
  file: contracts/common/PresaleAccessControlHandler.sol
  line: 106
  has: address signer = recoverSignerAddress(nonce, minter, signature);
  says: verifyCanMintPresaleTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6111599caf68b1c5acdadf85ef309a191bbba7b7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6111599caf68b1c5acdadf85ef309a191bbba7b7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6111599caf68b1c5acdadf85ef309a191bbba7b7'
  file: contracts/common/PresaleAccessControlHandler.sol
  line: 107
  has: if (signer != trustedSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6111599caf68b1c5acdadf85ef309a191bbba7b7'
  file: contracts/common/PresaleAccessControlHandler.sol
  line: 127
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6111599caf68b1c5acdadf85ef309a191bbba7b7'
  fn: trustedSigner()(address)
  is: '0x9cd9f18f4a54cb7f3a874018d3cc819ebc0ac100'
  says: The signer it keeps in storage is 0x9cd9f18f4a54cb7f3a874018d3cc819ebc0ac100 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9cd9f18f4a54cb7f3a874018d3cc819ebc0ac100'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 106-107 recover with ECDSA and compare to stored trustedSigner (0x9cd9\u2026c100, no code); setTrustedSigner (line 127) replaces it; no 1271 selector, not paused."
  claims: "fed344d3197417008dfbff2efe9138d3e2b26c804580a689483d5327a2484c68"
related: []
---

## What happens

This contract accepts a call to verifyCanMintPresaleTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [verifyCanMintPresaleTokens](https://etherscan.io/address/0x6111599caf68b1c5acdadf85ef309a191bbba7b7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x6111599caf68b1c5acdadf85ef309a191bbba7b7#code) changes the signer.
- The signer at the block is [0x9cd9…c100](https://etherscan.io/address/0x9cd9f18f4a54cb7f3a874018d3cc819ebc0ac100), an account without code.

## Reviewer notes

### Mechanism

verifyCanMintPresaleTokens (contracts/common/PresaleAccessControlHandler.sol, line 63) recovers a signer on line 106 and tests it on line 107 against the signer it keeps in storage (trustedSigner() returns 0x9cd9f18f4a54cb7f3a874018d3cc819ebc0ac100). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/common/PresaleAccessControlHandler.sol, line 127) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
