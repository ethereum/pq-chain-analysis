---
id: bountygamesr2-e5003213-rotate-signer-before-migrating
format: 2
title: 'BountyGamesR2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale window has ended. If the owner sets new sale dates, a signer with real code breaks free mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  name: BountyGamesR2
  code: verified
  code_url: https://etherscan.io/address/0xe500321353f213587f8776abaedbc53ac5b8d469#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  file: main.sol
  line: 1938
  has: require(recoverAddress(msg.sender, maxFreeMint, signature) == _signerAddress, "user cannot free mint");
  says: batchMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  file: main.sol
  line: 2064
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x594cbaa41586785d80a6dbbee01f4662eb09e0d0'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  file: 'main.sol'
  line: 1936
  has: 'require(isSalesActive(), "sale is not active");'
  says: batchMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  fn: 'isSalesActive()(bool)'
  is: false
  says: At the block isSalesActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  file: 'main.sol'
  lines:
  - 1974
  - 1976
  has: 'function setSalesDates(uint256 start, uint256 end) external onlyOwner {'
  says: The owner can set new sale dates with setSalesDates
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe500321353f213587f8776abaedbc53ac5b8d469'
  fn: 'owner()(address)'
  is: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isSalesActive(), \"sale is not active\");') that fails at the block ( fn: 'isSalesActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setSalesDates(uint256 start, uint256 end) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "e1b4c889ca0af77e36091ccd48b2a1e5fa5c838c17c2ee197c0ddf84350b088c"
related: []
---

## What happens

BountyGamesR2 checks the signer's ECDSA signature for free mints, but the sale window has ended. The owner can set new sale dates; then a signer that takes real code breaks free mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [batchMint](https://etherscan.io/address/0xe500321353f213587f8776abaedbc53ac5b8d469#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSalesDates](https://etherscan.io/address/0xe500321353f213587f8776abaedbc53ac5b8d469#code) change the signer and set new sale dates; the sale window has ended; only the owner can call them.
- The address recovered in its latest signature check on record is [0x594c…e0d0](https://etherscan.io/address/0x594cbaa41586785d80a6dbbee01f4662eb09e0d0), an account without code.

## Reviewer notes

### Mechanism

batchMint (main.sol, line 1934) recovers a signer on line 1938 and tests it on line 1938 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (main.sol, line 2064) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSalesActive() is false, so batchMint, the signed entry, reverts at line 1936. The owner, an account without code that has sent transactions, can set new sale dates with setSalesDates (line 1974); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
