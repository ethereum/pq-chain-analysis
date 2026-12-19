---
id: momentx-genesis-tablet-701d32f0-rotate-signer-before-migrating
format: 2
title: 'MomentX_Genesis_Tablet: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both sales are off. If the owner turns one on, a signer with real code breaks key mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  name: MomentX_Genesis_Tablet
  code: verified
  code_url: https://etherscan.io/address/0x701d32f0bbb18db243410e82d438ff5d917bd799#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f30b1b4d0cab00ceedd080591b0029c48038e25'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setWhiteListAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  file: mx_genesis_tablet.sol
  line: 182
  has: address recovered_address = keccak256(abi.encodePacked(address(this),_add)).toEthSignedMessageHash().recover(s
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  file: mx_genesis_tablet.sol
  line: 184
  has: return  (_whitelist_admin == recovered_address);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  file: mx_genesis_tablet.sol
  line: 75
  has: function setWhiteListAdmin
  says: setWhiteListAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xee44ac234b5de7d369a398db6f5c5a4856f0524e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  file: 'mx_genesis_tablet.sol'
  line: 83
  has: 'require(isPreSale || isOpenSale, "Sale not open");'
  says: 'mintKeys, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  fn: 'isPreSale()(bool)'
  is: false
  says: 'At the block isPreSale() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  file: 'mx_genesis_tablet.sol'
  lines:
  - 163
  - 166
  has: 'function saleControl(bool b_pre, bool b_open) public onlyRole(EVENT_MANAGER_ROLE){'
  says: 'The owner can turn one on with saleControl'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  fn: 'owner()(address)'
  is: '0x8f30b1b4d0cab00ceedd080591b0029c48038e25'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: open-state
  call: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  fn: 'isOpenSale()(bool)'
  is: false
  says: 'The open sale is off too'
  for:
  - what
  - evidence-2
  - notes
- id: owner-role
  call: '0x701d32f0bbb18db243410e82d438ff5d917bd799'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0xa961ef34a96635180dfffd0ae574060d6c6af619ce89175a103711bf5ce82708'
  - '0x8f30b1b4d0cab00ceedd080591b0029c48038e25'
  is: true
  says: 'The owner holds EVENT_MANAGER_ROLE, which saleControl needs'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isPreSale || isOpenSale, \"Sale not open\");') that fails at the block ( fn: 'isPreSale()(bool)'  is: false ); the owner, an account without code, can reopen it ('function saleControl(bool b_pre, bool b_open) public onlyRole(EVENT_MANAGER_ROLE){). Every claim is backed by a check that passed on the node."
  claims: "23bc35001dbfbab4c007045ca4dcb8821e3ec83d9767f11c1d0ff65d5e881717"
related: []
---

## What happens

MomentX_Genesis_Tablet checks the signer's ECDSA signature for key mints, but both sales are off. The owner can turn one on; then a signer that takes real code breaks key mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x701d32f0bbb18db243410e82d438ff5d917bd799#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhiteListAdmin and saleControl](https://etherscan.io/address/0x701d32f0bbb18db243410e82d438ff5d917bd799#code) change the signer and turn a sale on, which are off; a role holder and the owner can call them.
- The address recovered in its latest signature check on record is [0xee44…524e](https://etherscan.io/address/0xee44ac234b5de7d369a398db6f5c5a4856f0524e), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (mx_genesis_tablet.sol, line 180) recovers a signer on line 182 and tests it on line 184 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhiteListAdmin (mx_genesis_tablet.sol, line 75) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPreSale() is false, so mintKeys, the signed entry, reverts at line 83. The owner, an account without code that has sent transactions, can turn one on with saleControl (line 163); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
