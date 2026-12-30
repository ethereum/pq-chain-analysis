---
id: salecontract-0fa22508-rotate-signer-before-migrating
format: 2
title: 'SaleContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The approved sale is closed. If the owner or an account the token allows reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  name: SaleContract
  code: verified
  code_url: https://etherscan.io/address/0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1#code
  copies: 16
  family: 857988c4b55d5ce164065ea0b4c7c2a8
  upgradeable: 'no'
  admin: '0x1fbb5d9f21b36c9e44d2be70e7477791a414a746'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with init before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  file: contracts/ProjectTokenAndSale/sale/SaleContract.sol
  line: 394
  has: address recovered = ecrecover(data, sigV, sigR, sigS);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  file: contracts/ProjectTokenAndSale/sale/SaleContract.sol
  line: 395
  has: return recovered == _projectSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  file: contracts/ProjectTokenAndSale/sale/SaleContract.sol
  line: 71
  has: function init
  says: init changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  file: 'SaleContract.sol'
  line: 294
  has: 'require(checkApprovedSaleIsActive(), "APSale: ApprovedSale is not active");'
  says: 'buyWithERC20 reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  fn: 'checkApprovedSaleIsActive()(bool)'
  is: false
  says: 'checkApprovedSaleIsActive at the block: buyWithERC20 is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  file: 'SaleContract.sol'
  lines: [103, 123]
  has: 'function UpdateSaleConfiguration(SaleConfiguration memory config) public onlyAllowed {'
  says: 'the owner or an account the token allows can set a new window with UpdateSaleConfiguration'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  fn: 'owner()(address)'
  is: '0x1fbb5d9f21b36c9e44d2be70e7477791a414a746'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-also-1
  source: '0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1'
  file: 'SaleContract.sol'
  line: 347
  has: 'verify_payload_rules(_payload, msg.value, _numberOfCards, TRANSFER_TYPE_ETH);'
  says: 'mint_approved, another signed entry, reverts unless this holds'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: buyWithERC20 is shut at the block (SaleContract.sol:294); the owner or an account the token allows can reopen it with UpdateSaleConfiguration (line 103)."
  claims: "798050a75838505b433781c5b10d894f1d39c84918e4963b853b20dc0d210ad3"
related: []
---

## What happens

SaleContract's buyWithERC20 checks the stored signer's ECDSA signature, and at the block buyWithERC20 is shut: the approved sale window is closed. The owner or an account the token allows can set a new window; then a signer that takes real code breaks buyWithERC20. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [init](https://etherscan.io/address/0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1#code) changes the signer (through _UpdateSaleConfiguration).
- At the block buyWithERC20 is shut; the owner or an account the token allows can reopen it with [UpdateSaleConfiguration](https://etherscan.io/address/0x0fa225084012ac7ce76e5b8a61b6a5443abadcf1#code).

## Reviewer notes

### Mechanism

verify (contracts/ProjectTokenAndSale/sale/SaleContract.sol, line 364) recovers a signer on line 394 and tests it on line 395 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _UpdateSaleConfiguration (contracts/ProjectTokenAndSale/sale/SaleContract.sol, line 107) writes it, called by init. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: checkApprovedSaleIsActive() is false, so buyWithERC20 and mint_approved revert in verify_payload_rules at line 294. The owner, an account without code that has sent transactions, can set a new window with UpdateSaleConfiguration (line 103); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-29: re-read for #6132. Holds.
