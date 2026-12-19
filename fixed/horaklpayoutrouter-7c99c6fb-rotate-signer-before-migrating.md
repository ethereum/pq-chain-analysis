---
id: horaklpayoutrouter-7c99c6fb-rotate-signer-before-migrating
format: 2
title: 'horaklPayoutRouter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62'
  name: horaklPayoutRouter
  code: verified
  code_url: https://etherscan.io/address/0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9a73489a45a265ac85aa6e392980c2a1ce9fcd3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62'
  file: contracts/HelloWorld.sol
  line: 130
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: purchaseAccess recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62'
  file: contracts/HelloWorld.sol
  line: 132
  has: require(recoveredSigner == authorizer, "INVALID_QUOTE");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62'
  file: contracts/HelloWorld.sol
  line: 192
  has: function setAuthorizer
  says: setAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62'
  fn: authorizer()(address)
  is: '0xa9a73489a45a265ac85aa6e392980c2a1ce9fcd3'
  says: The signer it keeps in storage is 0xa9a73489a45a265ac85aa6e392980c2a1ce9fcd3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa9a73489a45a265ac85aa6e392980c2a1ce9fcd3'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: purchaseAccess requires ECDSA.recover == authorizer (HelloWorld.sol:130,132), with no 1271 path; onlyOwner setAuthorizer (line 192) replaces it; authorizer 0xa9a7\u2026fcd3 has no code."
  claims: "c1694fa10c4673da8b950711c40af74827a3a91e85b1efb63e6c0efca093319c"
related: []
---

## What happens

horaklPayoutRouter accepts a call to purchaseAccess only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizer changes the signer.

## Evidence

- [purchaseAccess](https://etherscan.io/address/0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizer](https://etherscan.io/address/0x7c99c6fbe627e78dd7b352b7d15e47f308cc2f62#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa9a7…fcd3](https://etherscan.io/address/0xa9a73489a45a265ac85aa6e392980c2a1ce9fcd3), an account without code.

## Reviewer notes

### Mechanism

purchaseAccess (contracts/HelloWorld.sol, line 97) recovers a signer on line 130 and tests it on line 132 against the signer it keeps in storage (authorizer() returns 0xa9a73489a45a265ac85aa6e392980c2a1ce9fcd3). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizer (contracts/HelloWorld.sol, line 192) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
