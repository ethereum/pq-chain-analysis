---
id: redeemerc20bysignverifier-v2-8236d5b5-rotate-signer-before-migrating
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
  address: '0x8236d5b5f91504efd156a32399a5d2ed59167a5f'
  name: RedeemERC20BySignVerifier__v2
  code: verified
  code_url: https://etherscan.io/address/0x8236d5b5f91504efd156a32399a5d2ed59167a5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8236d5b5f91504efd156a32399a5d2ed59167a5f'
  file: contracts/redeem/RedeemERC20BySignVerifier__v2.sol
  line: 33
  has: require(ECDSA.recover(message, sig) == signVerifier, "Permission to call this function failed");
  says: redeemTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8236d5b5f91504efd156a32399a5d2ed59167a5f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8236d5b5f91504efd156a32399a5d2ed59167a5f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8236d5b5f91504efd156a32399a5d2ed59167a5f'
  file: contracts/redeem/RedeemERC20BySignVerifier__v2.sol
  line: 23
  has: function setSignVerifier
  says: setSignVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8236d5b5f91504efd156a32399a5d2ed59167a5f'
  fn: signVerifier()(address)
  is: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  says: The signer it keeps in storage is 0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 33 compares ECDSA.recover with the stored signVerifier, and the code has no 1271 path. setSignVerifier (line 23) is onlyOwner, and the owner is a live EOA. The signer 0xfc95\u20266c6a has no code."
  claims: "ad9ea78924563eb4bf7fe6fbb2f0985bcf6a2e6f36678b0fa7885cb2f353f21d"
related: []
---

## What happens

This contract accepts a call to redeemTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignVerifier changes the signer.

## Evidence

- [redeemTokens](https://etherscan.io/address/0x8236d5b5f91504efd156a32399a5d2ed59167a5f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignVerifier](https://etherscan.io/address/0x8236d5b5f91504efd156a32399a5d2ed59167a5f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xfc95…6c6a](https://etherscan.io/address/0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a), an account without code.

## Reviewer notes

### Mechanism

redeemTokens (contracts/redeem/RedeemERC20BySignVerifier__v2.sol, line 27) recovers a signer on line 33 and tests it on line 33 against the signer it keeps in storage (signVerifier() returns 0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a). Neither isValidSignature selector is in the code, so that account is never asked. setSignVerifier (contracts/redeem/RedeemERC20BySignVerifier__v2.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
