---
id: alphafounder-55755bfa-rotate-signer-before-migrating
format: 2
title: 'Alphafounder: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55755bfa2b380ebbb6348da425a35c77baa0dfd8'
  name: Alphafounder
  code: verified
  code_url: https://etherscan.io/address/0x55755bfa2b380ebbb6348da425a35c77baa0dfd8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6cfbe040e84392a5c87a387ee57062a8d51d689e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x55755bfa2b380ebbb6348da425a35c77baa0dfd8'
  file: contracts/MintPass/MintpassValidator.sol
  line: 34
  has: address signer = ECDSA.recover(digest, signature);
  says: validateMintpass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x55755bfa2b380ebbb6348da425a35c77baa0dfd8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x55755bfa2b380ebbb6348da425a35c77baa0dfd8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x55755bfa2b380ebbb6348da425a35c77baa0dfd8'
  file: contracts/MintPass/MintpassValidator.sol
  line: 37
  has: signer == SIGNER_WALLET,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x55755bfa2b380ebbb6348da425a35c77baa0dfd8'
  file: contracts/Alphafounder.sol
  line: 240
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x55755bfa2b380ebbb6348da425a35c77baa0dfd8'
  fn: SIGNER_WALLET()(address)
  is: '0xa4daf00b6ca5ce4136269c68db35288072844f2a'
  says: The signer it keeps in storage is 0xa4daf00b6ca5ce4136269c68db35288072844f2a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa4daf00b6ca5ce4136269c68db35288072844f2a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateMintpass (MintpassValidator.sol:34,37) compares the ECDSA-recovered signer with stored SIGNER_WALLET 0xa4da\u20264f2a (no code); the owner-only setSignerWallet (Alphafounder.sol:240) replaces it."
  claims: "94f70b55f6dcc47c3d538aedb488246305742e52c8c8dfbbab19c228b6098bb0"
related: []
---

## What happens

Alphafounder checks an ECDSA signature in validateMintpass and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerWallet changes the signer.

## Evidence

- [validateMintpass](https://etherscan.io/address/0x55755bfa2b380ebbb6348da425a35c77baa0dfd8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet](https://etherscan.io/address/0x55755bfa2b380ebbb6348da425a35c77baa0dfd8#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa4da…4f2a](https://etherscan.io/address/0xa4daf00b6ca5ce4136269c68db35288072844f2a), an account without code.

## Reviewer notes

### Mechanism

validateMintpass (contracts/MintPass/MintpassValidator.sol, line 28) recovers a signer on line 34 and tests it on line 37 against the signer it keeps in storage (SIGNER_WALLET() returns 0xa4daf00b6ca5ce4136269c68db35288072844f2a). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/Alphafounder.sol, line 240) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
