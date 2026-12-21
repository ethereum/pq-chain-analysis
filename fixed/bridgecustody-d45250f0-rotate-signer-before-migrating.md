---
id: bridgecustody-d45250f0-rotate-signer-before-migrating
format: 2
title: 'BridgeCustody: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  name: BridgeCustody
  code: verified
  code_url: https://etherscan.io/address/0xd45250f0b3d19ed9be19059b7e46d06001667f44#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcab64a2e20a7f2155581788057df4d06d85ef35a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRelayerSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 116
  has: address recovered = ECDSA.recover(digest, signature);
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 117
  has: if (recovered != relayerSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 127
  has: function setRelayerSigner
  says: setRelayerSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  fn: relayerSigner()(address)
  is: '0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9'
  says: The signer it keeps in storage is 0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw recovers with ECDSA.recover (line 116) and accepts only the stored relayerSigner (line 117); setRelayerSigner (owner-only, line 127) replaces it; the signer has no code; no 1271 path"
  claims: "c92d9d438ea4cc7a58cf9b4ed5da78a4a962842a45233bbfd4bd25dbf18aea12"
related: []
---

## What happens

BridgeCustody accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setRelayerSigner changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0xd45250f0b3d19ed9be19059b7e46d06001667f44#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRelayerSigner](https://etherscan.io/address/0xd45250f0b3d19ed9be19059b7e46d06001667f44#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7fa8…b6e9](https://etherscan.io/address/0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/ethereum/BridgeCustody.sol, line 103) recovers a signer on line 116 and tests it on line 117 against the signer it keeps in storage (relayerSigner() returns 0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9). Neither isValidSignature selector is in the code, so that account is never asked. setRelayerSigner (contracts/ethereum/BridgeCustody.sol, line 127) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
