---
id: angryapesunited-9546eeb8-rotate-signer-before-migrating
format: 2
title: 'AngryApesUnited: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allow list is off. If the owner turns it on, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  name: AngryApesUnited
  code: verified
  code_url: https://etherscan.io/address/0x9546eeb89df8f010da4953c2ef456e282b3db25a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x50e5fe7464d0f80d93f92ec45213b368024ea4cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  file: contracts/AngryApesUnited.sol
  line: 174
  has: return signerAddress == hash.toEthSignedMessageHash().recover(_signature);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  file: contracts/AngryApesUnited.sol
  line: 90
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  file: 'contracts/AngryApesUnited.sol'
  line: 178
  has: 'require(isAllowListActive, ''Allow List is not active'');'
  says: preSaleMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  fn: 'isAllowListActive()(bool)'
  is: false
  says: At the block isAllowListActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  file: 'contracts/AngryApesUnited.sol'
  lines:
  - 61
  - 62
  has: 'function setIsAllowListActive(bool _isAllowListActive) external onlyAuthorized {'
  says: The owner can turn it on with setIsAllowListActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9546eeb89df8f010da4953c2ef456e282b3db25a'
  fn: 'owner()(address)'
  is: '0x50e5fe7464d0f80d93f92ec45213b368024ea4cb'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isAllowListActive, ''Allow List is not active'');') that fails at the block ( fn: 'isAllowListActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setIsAllowListActive(bool _isAllowListActive) external onlyAuthorized {'). Every claim is backed by a check that passed on the node."
  claims: "c1383e62e922c1ba09f175c03897be5d0c055a4a1170bb364c738c6bf49f8df9"
related: []
---

## What happens

AngryApesUnited checks the signer's ECDSA signature for allowlist mints, but the allow list is off. The owner can turn it on; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x9546eeb89df8f010da4953c2ef456e282b3db25a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setIsAllowListActive](https://etherscan.io/address/0x9546eeb89df8f010da4953c2ef456e282b3db25a#code) change the signer and turn the allow list on, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

isValidAccessMessage (contracts/AngryApesUnited.sol, line 172) recovers a signer on line 174 and tests it on line 174 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/AngryApesUnited.sol, line 90) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isAllowListActive() is false, so preSaleMint, the signed entry, reverts at line 178. The owner, an account without code that has sent transactions, can turn it on with setIsAllowListActive (line 61); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
