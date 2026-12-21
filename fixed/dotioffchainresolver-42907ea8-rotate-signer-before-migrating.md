---
id: dotioffchainresolver-42907ea8-rotate-signer-before-migrating
format: 2
title: 'DotIOffchainResolver: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42907ea820b99dffe92be24586f1e04aaa146013'
  name: DotIOffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x42907ea820b99dffe92be24586f1e04aaa146013#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd6e9be7f02f2e00a6ec454d5668fb5c5bbcfdc52'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x42907ea820b99dffe92be24586f1e04aaa146013'
  file: DotIOffchainResolver.sol
  line: 92
  has: address recovered = messageHash.recover(sig);
  says: resolveWithProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x42907ea820b99dffe92be24586f1e04aaa146013'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x42907ea820b99dffe92be24586f1e04aaa146013'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x42907ea820b99dffe92be24586f1e04aaa146013'
  file: DotIOffchainResolver.sol
  line: 93
  has: 'require(recovered == signer, "DotIResolver: Invalid signer signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x42907ea820b99dffe92be24586f1e04aaa146013'
  file: DotIOffchainResolver.sol
  line: 38
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x42907ea820b99dffe92be24586f1e04aaa146013'
  fn: signer()(address)
  is: '0xd6e9be7f02f2e00a6ec454d5668fb5c5bbcfdc52'
  says: The signer it keeps in storage is 0xd6e9be7f02f2e00a6ec454d5668fb5c5bbcfdc52 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd6e9be7f02f2e00a6ec454d5668fb5c5bbcfdc52'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 92 recovers the signature with ECDSA and line 93 accepts only the stored signer. The owner can change it with setSigner (line 38), and the signer 0xd6e9\u2026dc52 is a live EIP-7702 delegation."
  claims: "f8d7d9865220ee86a3c911c2b1682d8be3cc784ca2d2cd0568ce3e5b2aa77648"
related: []
---

## What happens

DotIOffchainResolver checks an ECDSA signature in resolveWithProof and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x42907ea820b99dffe92be24586f1e04aaa146013#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x42907ea820b99dffe92be24586f1e04aaa146013#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd6e9…dc52](https://etherscan.io/address/0xd6e9be7f02f2e00a6ec454d5668fb5c5bbcfdc52), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

resolveWithProof (DotIOffchainResolver.sol, line 70) recovers a signer on line 92 and tests it on line 93 against the signer it keeps in storage (signer() returns 0xd6e9be7f02f2e00a6ec454d5668fb5c5bbcfdc52). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (DotIOffchainResolver.sol, line 38) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
