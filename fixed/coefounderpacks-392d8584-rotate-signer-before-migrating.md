---
id: coefounderpacks-392d8584-rotate-signer-before-migrating
format: 2
title: 'COEFounderPacks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block. If the owner reopens the allowlist mint, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  name: COEFounderPacks
  code: verified
  code_url: https://etherscan.io/address/0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  file: contracts/COEFounderPacks.sol
  line: 86
  has: require(recoverSigner(hash, signature) == owner(), "Address is not allowlisted");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  fn: owner()(address)
  is: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
  says: Its owner is 0x6564b7706e1ffca9f13dd7c3d41c75773847a770 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  file: 'COEFounderPacks.sol'
  lines: [76, 80]
  has: 'whenNotPaused'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  file: 'COEFounderPacks.sol'
  lines: [111, 112]
  has: 'function unpause() public onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  fn: 'owner()(address)'
  is: '0x6564b7706e1ffca9f13dd7c3d41c75773847a770'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: allowlist-branch
  source: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  file: 'COEFounderPacks.sol'
  line: 84
  has: 'if (msg.sender != owner() && _isAllowListOnly) {'
  says: 'mint checks the signature only while its allowlist is on'
  for: [what, justification, evidence-2, notes]
- id: allowlist-flag
  call: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  fn: '_isAllowListOnly()(bool)'
  is: false
  says: 'the allowlist is off at the block'
  for: [what, evidence-2, notes]
- id: allowlist-setter
  source: '0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3'
  file: 'COEFounderPacks.sol'
  lines: [50, 51]
  has: 'function setAllowListOnly(bool isAllowListOnlyActive) external onlyOwner { _isAllowListOnly = isAllowListOnlyActive;'
  says: 'the owner can turn the allowlist on with setAllowListOnly'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (paused() read; COEFounderPacks.sol:76); the owner can reopen it with unpause (line 111); recovery against the signer, no 1271 selector."
  claims: "1a55880e114c6871eebb72af0679d9851b28d97f955c5e091ed6771319255e78"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Paused at the block, but unpause() and setAllowListOnly() are onlyOwner and supply 253/3000, so the owner can reopen both paths; signer is the codeless owner."
  claims: "4ea2dd6a7113d82d6dc77a4a7e24ffee8d3d43483edf0dcf966c77f8eb1a2a8a"
related: []
---

## What happens

COEFounderPacks's mint checks its owner's ECDSA signature only while its allowlist is on; at the block the contract is paused. Unpausing alone opens an unsigned mint; the allowlist mint needs the allowlist on too. A signer with real code breaks the allowlist mint. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [unpause and setAllowListOnly](https://etherscan.io/address/0x392d8584ce1eafdc1a5a5f25422e4d1fe2dc9dd3#code) reopen mint: unpausing alone opens an unsigned mint, and the allowlist flag turns the signed path on.
- The signer at the block is [0x6564…a770](https://etherscan.io/address/0x6564b7706e1ffca9f13dd7c3d41c75773847a770), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/COEFounderPacks.sol, line 76) recovers a signer on line 86, inside the branch at line 84 that runs only while the allowlist is on, and tests it on line 86 against its owner (owner() returns 0x6564b7706e1ffca9f13dd7c3d41c75773847a770). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so mint reverts (line 80), and _isAllowListOnly() is false, so the signature branch does not run even unpaused (line 84). The owner, an account without code that has sent transactions, can unpause it with unpause (line 111) and turn the allowlist on with setAllowListOnly (line 50); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording finds the allowlist off: unpausing alone opens an unsigned mint; migration notice and rating stand.
