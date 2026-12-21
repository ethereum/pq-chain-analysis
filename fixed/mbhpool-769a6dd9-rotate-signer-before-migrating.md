---
id: mbhpool-769a6dd9-rotate-signer-before-migrating
format: 2
title: 'MBHPool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x769a6dd9fa2178c486f1718537ebd365d7a0ae10'
  name: MBHPool
  code: verified
  code_url: https://etherscan.io/address/0x769a6dd9fa2178c486f1718537ebd365d7a0ae10#code
  copies: 1
  upgradeable: 'no'
  admin: '0x075dc6d3a35ed0ead2e10632161dfc4e1bd59697'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x769a6dd9fa2178c486f1718537ebd365d7a0ae10'
  file: contracts/MBHPool.sol
  line: 89
  has: address signerOwner = signatureWallet(wallet, _amount, _timestamp, _signature);
  says: payout recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x769a6dd9fa2178c486f1718537ebd365d7a0ae10'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x769a6dd9fa2178c486f1718537ebd365d7a0ae10'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x769a6dd9fa2178c486f1718537ebd365d7a0ae10'
  file: contracts/MBHPool.sol
  line: 90
  has: require(signerOwner == signerAddress, "Invalid data provided");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x769a6dd9fa2178c486f1718537ebd365d7a0ae10'
  file: contracts/MBHPool.sol
  line: 134
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x769a6dd9fa2178c486f1718537ebd365d7a0ae10'
  fn: signerAddress()(address)
  is: '0x4d5ac93cec77ea701f25d9fa49c1c567ca4355ca'
  says: The signer it keeps in storage is 0x4d5ac93cec77ea701f25d9fa49c1c567ca4355ca at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4d5ac93cec77ea701f25d9fa49c1c567ca4355ca'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: payout recovers with ECDSA and compares to stored signerAddress (MBHPool.sol:89-90), with no 1271 path; updateSignerAddress (line 134) replaces it; the signer is a codeless EOA."
  claims: "2dedb1e6ea18d51a0f4c8ec3ba5762a00bb30ffd50cd47fcd9556f4a5f8f8c07"
related: []
---

## What happens

MBHPool accepts a call to payout only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignerAddress changes the signer.

## Evidence

- [payout](https://etherscan.io/address/0x769a6dd9fa2178c486f1718537ebd365d7a0ae10#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress](https://etherscan.io/address/0x769a6dd9fa2178c486f1718537ebd365d7a0ae10#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4d5a…55ca](https://etherscan.io/address/0x4d5ac93cec77ea701f25d9fa49c1c567ca4355ca), an account without code.

## Reviewer notes

### Mechanism

payout (contracts/MBHPool.sol, line 84) recovers a signer on line 89 and tests it on line 90 against the signer it keeps in storage (signerAddress() returns 0x4d5ac93cec77ea701f25d9fa49c1c567ca4355ca). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/MBHPool.sol, line 134) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
