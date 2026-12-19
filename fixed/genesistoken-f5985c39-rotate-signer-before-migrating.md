---
id: genesistoken-f5985c39-rotate-signer-before-migrating
format: 2
title: 'GenesisToken: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Pass 0''s window passed and its cap is full. If an operator reopens it, a signer with real code breaks mintPass.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  name: GenesisToken
  code: verified
  code_url: https://etherscan.io/address/0xf5985c3917f857b197168f91324cb7b7d762b219#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  file: contracts/GenesisToken.sol
  line: 3988
  has: return hasRole(SIGNER_ROLE, ECDSA.recover(digest, signature));
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x808e7fe985ee69b08216fe778ff5397028ce8c9f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for: [action, notes]
- id: shut-paused
  call: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: 'paused()(bool)'
  is: false
  says: the contract is not paused at the block
  for: [notes]
- id: shut-dates
  call: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: 'getClose(uint256)(uint256)'
  args: [0]
  is: 1645800357
  says: 'pass 0 closes at unix 1645800357 (2022-02-25), before the block'
  for: [what, evidence-3, justification, notes]
- id: shut-dates-guard
  source: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  file: contracts/GenesisToken.sol
  line: 3874
  has: 'require(block.timestamp <= pass.close, "INVALID_CLOSE_DATE");'
  says: mintPass reverts after the pass's close date
  for: [what, justification, notes]
- id: shut-supply
  call: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: 'totalSupply(uint256)(uint256)'
  args: [0]
  is: 500
  says: pass 0's supply is 500 at the block
  for: [what, evidence-3, justification, notes]
- id: shut-cap
  call: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: 'getMaxItems(uint256)(uint256)'
  args: [0]
  is: 500
  says: 'pass 0''s cap is 500 at the block: its supply fills it'
  for: [what, evidence-3, justification, notes]
- id: shut-cap-guard
  source: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  file: contracts/GenesisToken.sol
  lines: [3895, 3898]
  has: 'PURCHASE_EXCEED_MAX_ITEMS'
  says: mintPass reverts when a mint would pass the cap
  for: [what, justification, notes]
- id: shut-counter
  call: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: 'getCounter()(uint256)'
  is: 1
  says: 'the pass counter is 1 at the block: pass 0 is the only pass that exists'
  for: [what, evidence-3, notes]
- id: shut-existence-guard
  source: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  file: contracts/GenesisToken.sol
  line: 3866
  has: 'require(pass.maxItems > 0, "TOKEN_ID_NOT_EXIST");'
  says: mintPass reverts unless the pass exists
  for: [what, notes]
- id: reopen-setter
  source: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  file: contracts/GenesisToken.sol
  lines: [3722, 3726]
  has: 'onlyRole(OPERATOR_ROLE)'
  says: 'setDates reopens a pass''s window; an OPERATOR_ROLE holder calls it (setMaxItems, line 3825, lifts the cap)'
  for: [what, evidence-2, justification, notes]
- id: reopen-cap-setter
  source: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  file: contracts/GenesisToken.sol
  lines: [3825, 3827]
  has: 'onlyRole(OPERATOR_ROLE)'
  says: setMaxItems lifts a pass's cap; an OPERATOR_ROLE holder calls it
  for: [what, evidence-2, justification, notes]
- id: reopen-operator-role
  call: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929', '0x13254ef1c0dd22f054cc5876db0389b4b977a68b']
  is: true
  says: the deployer holds the OPERATOR_ROLE at the block
  for: [what, evidence-2, evidence-3, notes]
- id: signer-role
  call: '0xf5985c3917f857b197168f91324cb7b7d762b219'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70', '0x13254ef1c0dd22f054cc5876db0389b4b977a68b']
  is: true
  says: the deployer holds the SIGNER_ROLE at the block
  for: [what, evidence-3, action, justification, notes]
- id: role-holder
  nonce: '0x13254ef1c0dd22f054cc5876db0389b4b977a68b'
  is: 31
  says: the role holder has sent transactions (31 at the block)
  for: [what, evidence-3, notes]
- id: role-holder-code
  code: '0x13254ef1c0dd22f054cc5876db0389b4b977a68b'
  is: empty
  says: the role holder is an account without code
  for: [what, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pass 0's window reads closed (getClose 1645800357) and its supply (500) fills its cap (getMaxItems 500) at the block, the counter is 1, and an OPERATOR_ROLE holder reopens it with setDates (line 3722) and setMaxItems (line 3825)"
  claims: "2390ffe67e74e794af745a98c280500d1be6ed3fd1d35920fb44a28a791b19bf"
related: []
---

## What happens

GenesisToken's signed path, mintPass, is shut: pass 0's sale window closed in 2022, its 500 items fill its cap of 500, and no other pass exists, so a mint reverts on the dates or the cap. If an operator reopens it, mintPass needs a SIGNER-role signature, and fails if that signer takes real code.

## Evidence

- [_verify](https://etherscan.io/address/0xf5985c3917f857b197168f91324cb7b7d762b219#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0xf5985c3917f857b197168f91324cb7b7d762b219#code) changes who may sign; [setDates and setMaxItems](https://etherscan.io/address/0xf5985c3917f857b197168f91324cb7b7d762b219#code) reopen a pass, and an OPERATOR_ROLE holder calls them.
- Pass 0 at the block: its window closed on 2022-02-25 and its supply is 500 of a cap of 500; the pass counter is 1, so no other pass exists. The roles sit with [0x1325…7a68b](https://etherscan.io/address/0x13254ef1c0dd22f054cc5876db0389b4b977a68b).

## Reviewer notes

### Mechanism

_verify (contracts/GenesisToken.sol, line 3983) recovers a signer on line 3988 and tests it on line 3988 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: pass 0's window closed at unix 1645800357 (2022-02-25) and its supply (500) fills its cap (500), so a mint reverts INVALID_CLOSE_DATE or PURCHASE_EXCEED_MAX_ITEMS; the pass counter is 1, so passes 1 and up do not exist (TOKEN_ID_NOT_EXIST). The contract is not paused. An OPERATOR_ROLE holder can reopen with setDates (line 3722) and setMaxItems (line 3825); the OPERATOR and SIGNER roles sit with the deployer 0x1325…7a68b, an account without code that has sent transactions; the path is not closed for good.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-03-08, recovering 0x808e…8c9f; 9 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states pass 0's closed window and full cap and how an operator reopens it; migration notice and rating stand.
