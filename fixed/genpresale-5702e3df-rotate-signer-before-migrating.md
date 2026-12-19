---
id: genpresale-5702e3df-rotate-signer-before-migrating
format: 2
title: 'GENPresale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5702e3dfb21f23fe116976d40c6d70f19437b5f6'
  name: GENPresale
  code: verified
  code_url: https://etherscan.io/address/0x5702e3dfb21f23fe116976d40c6d70f19437b5f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6579116367e0090d1ca6f5f712e172996e527e4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setServerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5702e3dfb21f23fe116976d40c6d70f19437b5f6'
  file: GENPresale.sol
  line: 241
  has: address recoveredAddress = ecrecover(message, v, r, s);
  says: claimTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5702e3dfb21f23fe116976d40c6d70f19437b5f6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5702e3dfb21f23fe116976d40c6d70f19437b5f6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5702e3dfb21f23fe116976d40c6d70f19437b5f6'
  file: GENPresale.sol
  line: 244
  has: require(recoveredAddress == serverAddress, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5702e3dfb21f23fe116976d40c6d70f19437b5f6'
  file: GENPresale.sol
  line: 222
  has: function setServerAddress
  says: setServerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5702e3dfb21f23fe116976d40c6d70f19437b5f6'
  fn: serverAddress()(address)
  is: '0x0d4ed5aae3a7f7c053f8759433436a03f01c7a81'
  says: The signer it keeps in storage is 0x0d4ed5aae3a7f7c053f8759433436a03f01c7a81 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0d4ed5aae3a7f7c053f8759433436a03f01c7a81'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimTokens checks ecrecover against stored serverAddress (lines 241, 244), no 1271 selector; owner-only setServerAddress (222) and live EOA owner and signer settle PQ-17"
  claims: "f03f136084f0e97802bd2cc9eb9cd7811b26a438444e94ce4cae2f67f81bf88b"
related: []
---

## What happens

GENPresale accepts a call to claimTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setServerAddress changes the signer.

## Evidence

- [claimTokens](https://etherscan.io/address/0x5702e3dfb21f23fe116976d40c6d70f19437b5f6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setServerAddress](https://etherscan.io/address/0x5702e3dfb21f23fe116976d40c6d70f19437b5f6#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0d4e…7a81](https://etherscan.io/address/0x0d4ed5aae3a7f7c053f8759433436a03f01c7a81), an account without code.

## Reviewer notes

### Mechanism

claimTokens (GENPresale.sol, line 234) recovers a signer on line 241 and tests it on line 244 against the signer it keeps in storage (serverAddress() returns 0x0d4ed5aae3a7f7c053f8759433436a03f01c7a81). Neither isValidSignature selector is in the code, so that account is never asked. setServerAddress (GENPresale.sol, line 222) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
