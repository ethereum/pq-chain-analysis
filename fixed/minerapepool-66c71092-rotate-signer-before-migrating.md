---
id: minerapepool-66c71092-rotate-signer-before-migrating
format: 2
title: 'MinerApePool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66c71092b8ee97843434a2de5e4078eb4e84627d'
  name: MinerApePool
  code: verified
  code_url: https://etherscan.io/address/0x66c71092b8ee97843434a2de5e4078eb4e84627d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x62c076254ea3b6a2032313dfa1131c1f134012a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x66c71092b8ee97843434a2de5e4078eb4e84627d'
  file: contracts/MinerApePool.sol
  line: 102
  has: address signer = digest.recover(signature);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x66c71092b8ee97843434a2de5e4078eb4e84627d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x66c71092b8ee97843434a2de5e4078eb4e84627d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x66c71092b8ee97843434a2de5e4078eb4e84627d'
  file: contracts/MinerApePool.sol
  line: 104
  has: signer != address(0) && signer == whitelistSigner,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x66c71092b8ee97843434a2de5e4078eb4e84627d'
  file: contracts/MinerApePool.sol
  line: 178
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x66c71092b8ee97843434a2de5e4078eb4e84627d'
  fn: whitelistSigner()(address)
  is: '0xdc257c2947026fb0c851ffa26ca878fd049462d0'
  says: The signer it keeps in storage is 0xdc257c2947026fb0c851ffa26ca878fd049462d0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdc257c2947026fb0c851ffa26ca878fd049462d0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistMint recovers a signature (line 102) and only accepts the stored whitelistSigner (line 104), with no ERC-1271 path; setWhitelistSigner (line 178) replaces it, and the signer 0xdc25\u2026 has no code."
  claims: "e31f0b33a1103d74effea8390b13bf44d981d73a067323b2bfab2f6bf5d71fb0"
related: []
---

## What happens

MinerApePool accepts a call to whitelistMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWhitelistSigner changes the signer.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x66c71092b8ee97843434a2de5e4078eb4e84627d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner](https://etherscan.io/address/0x66c71092b8ee97843434a2de5e4078eb4e84627d#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdc25…62d0](https://etherscan.io/address/0xdc257c2947026fb0c851ffa26ca878fd049462d0), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/MinerApePool.sol, line 82) recovers a signer on line 102 and tests it on line 104 against the signer it keeps in storage (whitelistSigner() returns 0xdc257c2947026fb0c851ffa26ca878fd049462d0). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (contracts/MinerApePool.sol, line 178) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
