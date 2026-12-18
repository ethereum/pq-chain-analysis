---
id: bridgeeth-4b301fb9-rotate-signer-before-migrating
format: 2
title: 'BridgeEth: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The bridge is paused. If the admin unpauses it, a signer with real code breaks unlocks.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x003d2b17a8b616d0a0fa6fd9e304dd8b083cf159'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use changeSignerStatus so that another key can sign in its
  place.
evidence_level: source
checks:
- id: recover
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1418
  has: (address signer, ) = ECDSAUpgradeable.tryRecover(
  says: signaturesValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1420
  has: signatures[i]
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1236
  has: function changeSignerStatus
  says: changeSignerStatus changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: 'BridgeEth.sol'
  line: 743
  has: 'require(!paused(), "Pausable: paused");'
  says: unlock, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: 'BridgeEth.sol'
  lines:
  - 1256
  - 1257
  has: 'function unPause() external onlyAdmin {'
  says: The owner can unpause it with unPause
  for:
  - what
  - evidence-2
  - notes
- id: admin
  call: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  fn: 'admin()(address)'
  is: '0xb63c2e05635dbcb701820a22de28bb698b4c22a0'
  says: The admin, an account without code, can unpause the bridge
  for:
  - what
  - evidence-2
  - notes
- id: unlock-paused
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: 'BridgeEth.sol'
  line: 1365
  has: ') external whenNotPaused returns (bool) {'
  says: unlock, the signed entry, runs only when the bridge is not paused
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: signaturesValid tryRecovers (BridgeEth.sol:1418) and checks signerKey (1422), no 1271 selector; changeSignerStatus (1236) is admin-only, admin 0xb63c\u2026 is a live EOA, unPause reopens the path"
  claims: "ae851a59bb5b0791629398a122e323ec9c5ad240579905b484f6449e019eb7ea"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock is whenNotPaused (line 1365) and paused() is true; unPause is onlyAdmin (line 1256) and admin() is an account without code. Every claim is backed."
  claims: "7feedb8d2ed1cf937be4bc397a8ee1c4508cd8bb99a9ee06c863e4bc38530c80"
related: []
---

## What happens

BridgeEth checks ECDSA signatures from its signer list before an unlock, but the bridge is paused. The admin can unpause it; then a signer that takes real code breaks unlocks. EIP-7702 delegations still work. Signers can be replaced first.

## Evidence

- [signaturesValid](https://etherscan.io/address/0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [changeSignerStatus and unPause](https://etherscan.io/address/0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8#code) change who may sign and unpause the bridge, which is paused; a role holder and the admin can call them.

## Reviewer notes

### Mechanism

signaturesValid (BridgeEth.sol, line 1406) recovers a signer on line 1418 and tests it on line 1420 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. changeSignerStatus (BridgeEth.sol, line 1236) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so unlock, the signed entry (line 1365, whenNotPaused), reverts at line 743. The admin, an account without code that has not sent a transaction (presumed live), can unpause with unPause (line 1256); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
