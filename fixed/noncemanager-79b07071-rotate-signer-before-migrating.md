---
id: noncemanager-79b07071-rotate-signer-before-migrating
format: 2
title: 'NonceManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79b07071acc2ba3926ca5376563ffcc41bfe2f77'
  name: NonceManager
  code: verified
  code_url: https://etherscan.io/address/0x79b07071acc2ba3926ca5376563ffcc41bfe2f77#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd1af2826012385a84a8e9be8a1586293fb3980b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCreSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x79b07071acc2ba3926ca5376563ffcc41bfe2f77'
  file: src/NonceManager.sol
  line: 105
  has: address signer = ecrecover(digest, v, r, s);
  says: verifyCreSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x79b07071acc2ba3926ca5376563ffcc41bfe2f77'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x79b07071acc2ba3926ca5376563ffcc41bfe2f77'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x79b07071acc2ba3926ca5376563ffcc41bfe2f77'
  file: src/NonceManager.sol
  line: 106
  has: return signer != address(0) && signer == creSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x79b07071acc2ba3926ca5376563ffcc41bfe2f77'
  file: src/NonceManager.sol
  line: 120
  has: function setCreSigner
  says: setCreSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x79b07071acc2ba3926ca5376563ffcc41bfe2f77'
  fn: creSigner()(address)
  is: '0xfd1af2826012385a84a8e9be8a1586293fb3980b'
  says: The signer it keeps in storage is 0xfd1af2826012385a84a8e9be8a1586293fb3980b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfd1af2826012385a84a8e9be8a1586293fb3980b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyCreSignature (NonceManager.sol:105-106) compares ecrecover with stored creSigner, no 1271; setCreSigner onlyOwner at :120; signer 0xfd1a\u2026980b has no code and is owner."
  claims: "0455fcc1180c322cbe9f2ba2f6cafd8e06a25fde25aa6b21522f3ed0815a93f4"
related: []
---

## What happens

NonceManager checks an ECDSA signature in verifyCreSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCreSigner changes the signer.

## Evidence

- [verifyCreSignature](https://etherscan.io/address/0x79b07071acc2ba3926ca5376563ffcc41bfe2f77#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCreSigner](https://etherscan.io/address/0x79b07071acc2ba3926ca5376563ffcc41bfe2f77#code) changes the signer; only the owner can call it.
- The signer at the block is [0xfd1a…980b](https://etherscan.io/address/0xfd1af2826012385a84a8e9be8a1586293fb3980b), an account without code.

## Reviewer notes

### Mechanism

verifyCreSignature (src/NonceManager.sol, line 99) recovers a signer on line 105 and tests it on line 106 against the signer it keeps in storage (creSigner() returns 0xfd1af2826012385a84a8e9be8a1586293fb3980b). Neither isValidSignature selector is in the code, so that account is never asked. setCreSigner (src/NonceManager.sol, line 120) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
