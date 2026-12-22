---
id: boredbreakfastclub-7c4fa5d6-rotate-signer-before-migrating
format: 2
title: 'BoredBreakfastClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is off. If the owner turns it on, a signer with real code breaks signed redemptions.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  name: BoredBreakfastClub
  code: verified
  code_url: https://etherscan.io/address/0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x965c895d216d11c670fb182b7927f08138914d2c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  file: contracts/BBC_Mint.sol
  line: 107
  has: return _signerAddress == ECDSA.recover(digest, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  file: contracts/BBC_Mint.sol
  line: 115
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x89def4a42cf9cd0eced67b42d085c1aeb0707b59'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  file: 'contracts/BBC_Mint.sol'
  line: 83
  has: 'require(isSaleActive, "BREAKFAST_HAS_NOT_STARTED");'
  says: redeem, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  fn: 'isSaleActive()(bool)'
  is: false
  says: At the block isSaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  file: 'contracts/BBC_Mint.sol'
  lines:
  - 111
  - 112
  has: 'function setSaleActive() external onlyOwner {'
  says: The owner can turn it on with setSaleActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6'
  fn: 'owner()(address)'
  is: '0x965c895d216d11c670fb182b7927f08138914d2c'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isSaleActive, \"BREAKFAST_HAS_NOT_STARTED\");') that fails at the block ( fn: 'isSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setSaleActive() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ee9618c2c390bbcd254ef0451c6ca2b4e15a4b29271bdebc481f2e33c5425bc6"
related: []
---

## What happens

BoredBreakfastClub checks the signer's ECDSA signature for signed redemptions, but the sale is off. The owner can turn it on; then a signer that takes real code breaks signed redemptions. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSaleActive](https://etherscan.io/address/0x7c4fa5d6a6ad98195ec60678ac4048e5531618c6#code) change the signer and turn the sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x89de…7b59](https://etherscan.io/address/0x89def4a42cf9cd0eced67b42d085c1aeb0707b59), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/BBC_Mint.sol, line 104) recovers a signer on line 107 and tests it on line 107 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/BBC_Mint.sol, line 115) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSaleActive() is false, so redeem, the signed entry, reverts at line 83. The owner, an account without code that has sent transactions, can turn it on with setSaleActive (line 111); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
