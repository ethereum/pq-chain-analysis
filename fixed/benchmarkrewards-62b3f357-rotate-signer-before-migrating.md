---
id: benchmarkrewards-62b3f357-rotate-signer-before-migrating
format: 2
title: 'BenchmarkRewards: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62b3f357b6acc05404c247d54b926bc5d6530626'
  name: BenchmarkRewards
  code: verified
  code_url: https://etherscan.io/address/0x62b3f357b6acc05404c247d54b926bc5d6530626#code
  copies: 2
  family: 56160d6230de957e0c00060d536fcaee
  upgradeable: 'no'
  admin: '0xa9c9fce069b114ef3ba1a47602dd06a550325eb2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x62b3f357b6acc05404c247d54b926bc5d6530626'
  file: contracts/XDX/BenchmarkRewards.sol
  line: 182
  has: require(ECDSA.recover(hash, signature) == signAddress, 'Invalid Signed Message');
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x62b3f357b6acc05404c247d54b926bc5d6530626'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x62b3f357b6acc05404c247d54b926bc5d6530626'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x62b3f357b6acc05404c247d54b926bc5d6530626'
  file: contracts/XDX/BenchmarkRewards.sol
  line: 192
  has: function setSignAddress
  says: setSignAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x62b3f357b6acc05404c247d54b926bc5d6530626'
  fn: signAddress()(address)
  is: '0x3aa1ec29a026d3bf050ce8fc64fbca678d6fd16c'
  says: The signer it keeps in storage is 0x3aa1ec29a026d3bf050ce8fc64fbca678d6fd16c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3aa1ec29a026d3bf050ce8fc64fbca678d6fd16c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim checks ECDSA.recover against stored signAddress (line 182), and onlyOwner setSignAddress (line 192) replaces it. The signer 0x3aa1\u2026d16c has no code, and the code has no isValidSignature selector."
  claims: "a52833118cf2084e7d6d5a63d221f0ab51d9e00c8d9ce2170182f6c81a97fcfb"
related: []
---

## What happens

BenchmarkRewards accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignAddress changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x62b3f357b6acc05404c247d54b926bc5d6530626#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignAddress](https://etherscan.io/address/0x62b3f357b6acc05404c247d54b926bc5d6530626#code) changes the signer; only the owner can call it.
- The signer at the block is [0x3aa1…d16c](https://etherscan.io/address/0x3aa1ec29a026d3bf050ce8fc64fbca678d6fd16c), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/XDX/BenchmarkRewards.sol, line 178) recovers a signer on line 182 and tests it on line 182 against the signer it keeps in storage (signAddress() returns 0x3aa1ec29a026d3bf050ce8fc64fbca678d6fd16c). Neither isValidSignature selector is in the code, so that account is never asked. setSignAddress (contracts/XDX/BenchmarkRewards.sol, line 192) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
