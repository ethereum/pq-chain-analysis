---
id: dripdrop-880af717-rotate-signer-before-migrating
format: 2
title: 'DripDrop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allowlist sale is closed at the block. If the owner or an admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x880af717abba38f31ca21673843636a355fb45f3'
  name: DripDrop
  code: verified
  code_url: https://etherscan.io/address/0x880af717abba38f31ca21673843636a355fb45f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x321ed5739440bdbd731d54a19aa20b18398d374f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 749
impact: liveness
action: Replace the signer with setMintValidatorAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x880af717abba38f31ca21673843636a355fb45f3'
  file: DripDrop.sol
  line: 144
  has: require(ECDSA.recover(msgHash, _sig) == mintValidatorAddress, "Invalid signature supplied to mint");
  says: mintDripDrop recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x880af717abba38f31ca21673843636a355fb45f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x880af717abba38f31ca21673843636a355fb45f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x880af717abba38f31ca21673843636a355fb45f3'
  file: DripDrop.sol
  line: 163
  has: function setMintValidatorAddress
  says: setMintValidatorAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5b7104445ace55ee9f2f4fe0ff07370d5a6b6428'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x880af717abba38f31ca21673843636a355fb45f3'
  file: 'DripDrop.sol'
  line: 142
  has: 'if (allowlistSaleOpen) {'
  says: 'mintDripDrop reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x880af717abba38f31ca21673843636a355fb45f3'
  fn: 'allowlistSaleOpen()(bool)'
  is: false
  says: 'allowlistSaleOpen at the block: mintDripDrop is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x880af717abba38f31ca21673843636a355fb45f3'
  file: 'ERC721ATLCore.sol'
  lines: [83, 84]
  has: 'function setAllowlistSaleStatus(bool status) external virtual adminOrOwner { allowlistSaleOpen = status;'
  says: 'the owner or an admin can open it with setAllowlistSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x880af717abba38f31ca21673843636a355fb45f3'
  fn: 'owner()(address)'
  is: '0x321ed5739440bdbd731d54a19aa20b18398d374f'
  says: 'the owner is an account with an EIP-7702 delegation'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintDripDrop is shut at the block (DripDrop.sol:142); the owner or an admin can reopen it with setAllowlistSaleStatus (line 83)."
  claims: "6e13c5bfb348323f4383ef86b226c385e1f42201e4e84124c5dab348ef0b8a02"
related: []
---

## What happens

DripDrop's mintDripDrop checks the stored signer's ECDSA signature and is shut at the block: the allowlist sale is closed, so the signature is not checked. If the owner or an admin reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mintDripDrop](https://etherscan.io/address/0x880af717abba38f31ca21673843636a355fb45f3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintValidatorAddress and setAllowlistSaleStatus](https://etherscan.io/address/0x880af717abba38f31ca21673843636a355fb45f3#code) change the signer and reopen mintDripDrop, which is shut at the block.
- The address recovered in its latest signature check on record is [0x5b71…6428](https://etherscan.io/address/0x5b7104445ace55ee9f2f4fe0ff07370d5a6b6428), an account without code.

## Reviewer notes

### Mechanism

mintDripDrop (DripDrop.sol, line 136) recovers a signer on line 144 and tests it on line 144 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setMintValidatorAddress (DripDrop.sol, line 163) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistSaleOpen() is false, so mintDripDrop skips the signed branch at line 142. The owner, a key-held account with an EIP-7702 delegation that has sent transactions, or an admin can open it with setAllowlistSaleStatus (line 83); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
