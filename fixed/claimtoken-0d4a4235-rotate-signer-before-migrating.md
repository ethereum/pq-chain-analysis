---
id: claimtoken-0d4a4235-rotate-signer-before-migrating
format: 2
title: 'ClaimToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d4a42355bce879d3d3289bc2bb7041539407bbc'
  name: ClaimToken
  code: verified
  code_url: https://etherscan.io/address/0x0d4a42355bce879d3d3289bc2bb7041539407bbc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92fdb80697375244631ce69af3eb1e5f10dbd824'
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
  source: '0x0d4a42355bce879d3d3289bc2bb7041539407bbc'
  file: withdrawEth.sol
  line: 625
  has: ECDSA.recover(ethSignedMessageHash, signature) == signer,
  says: verifyClaimTokenSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d4a42355bce879d3d3289bc2bb7041539407bbc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0d4a42355bce879d3d3289bc2bb7041539407bbc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0d4a42355bce879d3d3289bc2bb7041539407bbc'
  file: withdrawEth.sol
  line: 599
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0d4a42355bce879d3d3289bc2bb7041539407bbc'
  fn: signer()(address)
  is: '0xcabbd661ee99bd943d8ca2a9c53358f883bdf70f'
  says: The signer it keeps in storage is 0xcabbd661ee99bd943d8ca2a9c53358f883bdf70f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcabbd661ee99bd943d8ca2a9c53358f883bdf70f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdrawEth.sol:625 compares ECDSA.recover with the stored signer, and no 1271 selector is in the code. Owner-only setSigner (line 599) can replace it. The signer 0xcabb\u2026f70f has no code."
  claims: "9a05cbc7294b13da767ffe9686e371c2c22335e1f298e1e6a7583386f0c24106"
related: []
---

## What happens

ClaimToken checks an ECDSA signature in verifyClaimTokenSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifyClaimTokenSignature](https://etherscan.io/address/0x0d4a42355bce879d3d3289bc2bb7041539407bbc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x0d4a42355bce879d3d3289bc2bb7041539407bbc#code) changes the signer; only the owner can call it.
- The signer at the block is [0xcabb…f70f](https://etherscan.io/address/0xcabbd661ee99bd943d8ca2a9c53358f883bdf70f), an account without code.

## Reviewer notes

### Mechanism

verifyClaimTokenSignature (withdrawEth.sol, line 606) recovers a signer on line 625 and tests it on line 625 against the signer it keeps in storage (signer() returns 0xcabbd661ee99bd943d8ca2a9c53358f883bdf70f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (withdrawEth.sol, line 599) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
