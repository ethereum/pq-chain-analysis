---
id: nftmtg-4f61b360-rotate-signer-before-migrating
format: 2
title: 'NFTMTG: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale has not started. If the owner starts the presale, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f61b3608a719fd1d87321425710007b09b34189'
  name: NFTMTG
  code: verified
  code_url: https://etherscan.io/address/0x4f61b3608a719fd1d87321425710007b09b34189#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d666789fba8b56d33e989bc59f8218253c18e60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setwhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4f61b3608a719fd1d87321425710007b09b34189'
  file: NFTMTG_flattened.sol
  line: 1220
  has: return _signer == ECDSA.recover(keccak256(abi.encodePacked("WL", _addr)), signature);
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4f61b3608a719fd1d87321425710007b09b34189'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4f61b3608a719fd1d87321425710007b09b34189'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4f61b3608a719fd1d87321425710007b09b34189'
  file: NFTMTG_flattened.sol
  line: 1263
  has: function setwhitelistSigner
  says: setwhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x4f61b3608a719fd1d87321425710007b09b34189'
  file: 'NFTMTG_flattened.sol'
  line: 1192
  has: 'require(stage > 0, "Sale not started");'
  says: 'mint_whitelist, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x4f61b3608a719fd1d87321425710007b09b34189'
  fn: 'stage()(uint8)'
  is: 0
  says: 'At the block stage() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x4f61b3608a719fd1d87321425710007b09b34189'
  file: 'NFTMTG_flattened.sol'
  lines:
  - 1258
  - 1260
  has: 'function nextStage() public onlyOwner() {'
  says: 'The owner can start the presale with nextStage'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4f61b3608a719fd1d87321425710007b09b34189'
  fn: 'owner()(address)'
  is: '0x6d666789fba8b56d33e989bc59f8218253c18e60'
  says: 'The owner is an account without code that can reopen it'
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isWhitelisted (line 1220) checks ECDSA.recover against stored _signer with no ERC-1271 path; setwhitelistSigner (line 1263, onlyOwner) replaces it, and the owner is a live EOA."
  claims: "e415802e927144d6e97b01424447e4b020d37f8e55b3396d6326646900b67162"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(stage > 0, \"Sale not started\");') that fails at the block ( fn: 'stage()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function nextStage() public onlyOwner() {'). Every claim is backed by a check that passed on the node."
  claims: "08da2ad5fc2066c2f4711517915ebb8db03af090b70012f580cfea8702f51b21"
related: []
---

## What happens

NFTMTG checks the signer's ECDSA signature for whitelist mints, but the sale has not started. The owner can start the presale; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x4f61b3608a719fd1d87321425710007b09b34189#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setwhitelistSigner and nextStage](https://etherscan.io/address/0x4f61b3608a719fd1d87321425710007b09b34189#code) change the signer and start the presale with nextStage, which has not started; only the owner can call them.

## Reviewer notes

### Mechanism

isWhitelisted (NFTMTG_flattened.sol, line 1219) recovers a signer on line 1220 and tests it on line 1220 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setwhitelistSigner (NFTMTG_flattened.sol, line 1263) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stage() is 0, so mint_whitelist, the signed entry, reverts at line 1192. The owner, an account without code that has sent transactions, can start the presale with nextStage (line 1258); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
