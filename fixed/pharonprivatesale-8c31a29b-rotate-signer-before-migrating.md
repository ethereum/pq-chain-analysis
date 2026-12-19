---
id: pharonprivatesale-8c31a29b-rotate-signer-before-migrating
format: 2
title: 'PharonPrivateSale: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Contribute is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  name: PharonPrivateSale
  code: verified
  code_url: https://etherscan.io/address/0x8c31a29b6ec367f8222c845e88b954161545c5a1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x613fed93b6aa30dd203dbb4ae48f13aad52c24bc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  file: contracts/PharonPrivateSale.sol
  line: 101
  has: address signer = ecrecover(digest, v, r, s);
  says: contribute recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  file: contracts/PharonPrivateSale.sol
  line: 102
  has: 'require(hasRole(WHITELIST_SIGNER_ROLE, signer), "PharonPrivateSale: Invalid Signature");'
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  file: 'PharonPrivateSale.sol'
  line: 92
  has: 'require(contributionEnabled, "PharonPrivateSale: Contribution is disabled");'
  says: 'contribute reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  fn: 'contributionEnabled()(bool)'
  is: false
  says: 'contributionEnabled at the block: contribute is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  file: 'PharonPrivateSale.sol'
  lines: [157, 158]
  has: 'function setContributionEnabled(bool _contributionEnabled) external onlyOwner { contributionEnabled = _contributionEnabled;'
  says: 'the owner can turn it on with setContributionEnabled'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x8c31a29b6ec367f8222c845e88b954161545c5a1'
  fn: 'owner()(address)'
  is: '0x613fed93b6aa30dd203dbb4ae48f13aad52c24bc'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: contribute recovers with ecrecover (line 101) and checks WHITELIST_SIGNER_ROLE (line 102); no 1271 selector; signer replaceable via grantRole/grantRewardSignerRole by a live owner EOA."
  claims: "e2e92eaba01316c27424671c340570c14a7f258643ba494c2a5be1634f4df5fa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contribute is shut at the block (contributionEnabled() read; PharonPrivateSale.sol:92); the owner can reopen it with setContributionEnabled (line 157); recovery against the signer, no 1271 selector."
  claims: "0a412cb96868f00990795b49d7a6b40ec0170bd5f4c8aed6d67ca7858471ee36"
related: []
---

## What happens

PharonPrivateSale's contribute checks the stored signer's ECDSA signature, and at the block contribute is shut: contributionEnabled is off. The owner can turn it on; then a signer that takes real code breaks contribute. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [contribute](https://etherscan.io/address/0x8c31a29b6ec367f8222c845e88b954161545c5a1#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x8c31a29b6ec367f8222c845e88b954161545c5a1#code) changes who may sign.
- At the block contributionEnabled is off; the owner can turn it on with [setContributionEnabled](https://etherscan.io/address/0x8c31a29b6ec367f8222c845e88b954161545c5a1#code).

## Reviewer notes

### Mechanism

contribute (contracts/PharonPrivateSale.sol, line 91) recovers a signer on line 101 and tests it on line 102 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: contributionEnabled() is false at the block, so contribute reverts (line 92). The owner, an account without code that has sent transactions, can turn it on with setContributionEnabled (line 157); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
