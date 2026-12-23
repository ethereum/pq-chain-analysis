---
id: garbagebags-7df0bd2e-rotate-signer-before-migrating
format: 2
title: 'GarbageBags: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4'
  name: GarbageBags
  code: verified
  code_url: https://etherscan.io/address/0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4#code
  copies: 2
  family: 015b8eaec95a03d9e8dc319369209845
  upgradeable: 'no'
  admin: '0x259886fa48c68809b7bba39a9048cf28e7236c20'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4'
  file: contracts/GarbageFriends.sol
  line: 137
  has: ).toEthSignedMessageHash().recover(sig);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4'
  file: contracts/GarbageFriends.sol
  line: 139
  has: if (sigRecover != signer) revert InvalidSignatureError();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4'
  file: contracts/GarbageFriends.sol
  line: 220
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4'
  fn: signer()(address)
  is: '0xbd2244c26c624e998d2ecec353f6cc7d942e938a'
  says: The signer it keeps in storage is 0xbd2244c26c624e998d2ecec353f6cc7d942e938a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbd2244c26c624e998d2ecec353f6cc7d942e938a'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares ECDSA recover with the stored signer (GarbageFriends.sol:137-139) and has no 1271 path; setSigner is onlyOwner (line 220); the signer has no code; checks all pass."
  claims: "69870a3b8e72df1196b13bcd6fd1b01c0619f776b8b5686bfc3cb5d2f6debec9"
related: []
---

## What happens

GarbageBags accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x7df0bd2e2dbc8b4c853326c4c7788eb71efcdca4#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbd22…938a](https://etherscan.io/address/0xbd2244c26c624e998d2ecec353f6cc7d942e938a), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/GarbageFriends.sol, line 120) recovers a signer on line 137 and tests it on line 139 against the signer it keeps in storage (signer() returns 0xbd2244c26c624e998d2ecec353f6cc7d942e938a). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/GarbageFriends.sol, line 220) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
