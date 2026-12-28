---
id: paymaster-169d7775-rotate-signer-before-migrating
format: 2
title: 'Paymaster: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x169d7775c8ae7994b26ba19600b080221c764104'
  name: Paymaster
  code: verified
  code_url: https://etherscan.io/address/0x169d7775c8ae7994b26ba19600b080221c764104#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1119a20fa83373598885df53be08506b7e0b6fbd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x169d7775c8ae7994b26ba19600b080221c764104'
  file: contracts/Paymaster.sol
  line: 106
  has: address signer = ECDSA.recover(hash, signature);
  says: validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x169d7775c8ae7994b26ba19600b080221c764104'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x169d7775c8ae7994b26ba19600b080221c764104'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x169d7775c8ae7994b26ba19600b080221c764104'
  file: contracts/Paymaster.sol
  line: 107
  has: if (signer != verifyingSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x169d7775c8ae7994b26ba19600b080221c764104'
  file: contracts/Paymaster.sol
  line: 198
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x169d7775c8ae7994b26ba19600b080221c764104'
  fn: verifyingSigner()(address)
  is: '0x6c0299d6159ad6b367af99946e5bd20c6683604c'
  says: The signer it keeps in storage is 0x6c0299d6159ad6b367af99946e5bd20c6683604c at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6c0299d6159ad6b367af99946e5bd20c6683604c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x573fa1028c95dc0fde9e9fd9dec81ee7ecbb594652d60108e63f7163506510b2'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: owner
  call: '0x169d7775c8ae7994b26ba19600b080221c764104'
  fn: owner()(address)
  is: '0x1119a20fa83373598885df53be08506b7e0b6fbd'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x1119a20fa83373598885df53be08506b7e0b6fbd'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x1119a20fa83373598885df53be08506b7e0b6fbd'
  min: 1
  says: 'the owner has sent a transaction: a live key'
  for:
  - notes
- id: signer-setter-owner
  call: '0x169d7775c8ae7994b26ba19600b080221c764104'
  fn: changeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1119a20fa83373598885df53be08506b7e0b6fbd'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x169d7775c8ae7994b26ba19600b080221c764104'
  fn: changeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "7bf3288942afffd88ac67dfe46b7d2948a2dcc40bfba3102231028d6b655a6b6"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: covered holds: changeSigner is onlyOwner, owner 0x1119a20f is a live account without code, owner call ok and stranger reverts."
  claims: "8c588962f564c49a7c2ddba8e9b769d0cf9e1697e7ba8ca432153f6998d51d65"
related: []
---

## What happens

This paymaster accepts only the signer it keeps in storage. If that account takes real code, sponsoring stops until changeSigner sets another: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x169d7775c8ae7994b26ba19600b080221c764104#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x169d7775c8ae7994b26ba19600b080221c764104#code) changes the signer; only the owner can call it.
- The signer at the block is [0x6c02…604c](https://etherscan.io/address/0x6c0299d6159ad6b367af99946e5bd20c6683604c), an account without code.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (contracts/Paymaster.sol, line 85) recovers a signer on line 106 and tests it on line 107 against the signer it keeps in storage (verifyingSigner() returns 0x6c0299d6159ad6b367af99946e5bd20c6683604c). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Paymaster.sol, line 198) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-10, recovering 0x6c02…604c; 5 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered by the census session ruling of 2026-12-27 (#5704), from AGENTS.md ruling 1 of 2026-12-23: the owner replaces the signer with changeSigner behind onlyOwner, so unfixed: no-vouch is removed.
