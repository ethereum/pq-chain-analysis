---
id: celestialbodies-d31dcee4-rotate-signer-before-migrating
format: 2
title: 'CelestialBodies: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is off. If the owner turns it on, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  name: CelestialBodies
  code: verified
  code_url: https://etherscan.io/address/0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8462c4096a85cf6c6c460045d1c2d018bf005e57'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  file: contracts/CelestialBodies.sol
  line: 133
  has: address recoveredSigner = ethSignedHash.recover(signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  file: contracts/CelestialBodies.sol
  line: 134
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  file: contracts/CelestialBodies.sol
  line: 196
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  fn: signer()(address)
  is: '0x8462c4096a85cf6c6c460045d1c2d018bf005e57'
  says: The signer it keeps in storage is 0x8462c4096a85cf6c6c460045d1c2d018bf005e57 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x8462c4096a85cf6c6c460045d1c2d018bf005e57'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  file: 'contracts/CelestialBodies.sol'
  line: 112
  has: 'if (!mintActive) revert MintNotActive();'
  says: mint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  fn: 'mintActive()(bool)'
  is: false
  says: At the block mintActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  file: 'contracts/CelestialBodies.sol'
  lines:
  - 202
  - 203
  has: 'function setMintActive(bool _active) external onlyOwner {'
  says: The owner can turn it on with setMintActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb'
  fn: 'owner()(address)'
  is: '0x8462c4096a85cf6c6c460045d1c2d018bf005e57'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (!mintActive) revert MintNotActive();') that fails at the block ( fn: 'mintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setMintActive(bool _active) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "68244e92b6c46ba8a8cde77e32f0c92f1662738c990e09c9a268b73c5ff339ee"
related: []
---

## What happens

CelestialBodies checks the signer's ECDSA signature for signed mints, but minting is off. The owner can turn it on; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMintActive](https://etherscan.io/address/0xd31dcee46d63d510bf4b6571d375d093a9fdc1eb#code) change the signer and turn minting on, which is off; only the owner can call them.
- The signer at the block is [0x8462…5e57](https://etherscan.io/address/0x8462c4096a85cf6c6c460045d1c2d018bf005e57), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/CelestialBodies.sol, line 105) recovers a signer on line 133 and tests it on line 134 against the signer it keeps in storage (signer() returns 0x8462c4096a85cf6c6c460045d1c2d018bf005e57). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/CelestialBodies.sol, line 196) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintActive() is false, so mint, the signed entry, reverts at line 112. The owner, an account without code that has sent transactions, can turn it on with setMintActive (line 202); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
