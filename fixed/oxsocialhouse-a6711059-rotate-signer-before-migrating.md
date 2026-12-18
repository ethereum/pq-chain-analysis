---
id: oxsocialhouse-a6711059-rotate-signer-before-migrating
format: 2
title: 'OxSocialHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sales are paused at the block. If an admin lifts the pause, a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  name: OxSocialHouse
  code: verified
  code_url: https://etherscan.io/address/0xa6711059664ba3df6ae2c17bbdcebb5fbc664070#code
  copies: 1
  upgradeable: 'no'
  admin: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  file: contracts/0xSocialHouse.sol
  line: 145
  has: address signerOwner = signatureWallet(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  file: contracts/0xSocialHouse.sol
  line: 151
  has: 'require(signerOwner == signerAddress, "0xSH: Not authorized to mint");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  file: contracts/0xSocialHouse.sol
  line: 293
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  file: '/contracts/0xSocialHouse.sol'
  line: 69
  has: 'require(!PAUSE, "0xSH: Sales not open");'
  says: 'mint (saleIsOpen) reverts while PAUSE is set'
  for: [what, justification, notes]
- id: shut-flag
  storage: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  slot: 14
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'PAUSE (slot 14) is set at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  file: '/contracts/0xSocialHouse.sol'
  lines: [221, 222]
  has: 'function setPause(bool _pause) public onlyAdmin { PAUSE = _pause;'
  says: 'an admin can lift the pause'
  for: [what, evidence-2, notes]
- id: shut-admin
  storage: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  slot: 0xc62cda66bdb701dc22b92e0c5338229bd9a680585985d16f2a7cb7977575d468
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the owner is an admin (admins slot 22)'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa6711059664ba3df6ae2c17bbdcebb5fbc664070'
  fn: 'owner()(address)'
  is: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  says: 'the owner can call the setter'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (0xSocialHouse.sol:151) needs ECDSA recovery equal to stored signerAddress, no 1271 selector; updateSignerAddress (line 293) lets the live EOA owner rotate it"
  claims: "6ba1f965f69b305817bb799f687a73cc35ab135989f69121ee84f9e4342f49db"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint reverts at line 69 while PAUSE (slot 14) is 1; setPause (line 221) is onlyAdmin and the codeless owner is an admin (admins slot)"
  claims: "88c8add80b7df979cff435b252547d30b586d3532a4c56710f84b2984ffec1a1"
related: []
---

## What happens

0xSocialHouse's mint checks the stored signer's ECDSA signature and is shut at the block: sales are paused. If an admin lifts the pause, a signer with real code breaks mints; EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xa6711059664ba3df6ae2c17bbdcebb5fbc664070#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress and setPause](https://etherscan.io/address/0xa6711059664ba3df6ae2c17bbdcebb5fbc664070#code) change the signer and reopen mint, which is shut at the block.

## Reviewer notes

### Mechanism

mint (contracts/0xSocialHouse.sol, line 129) recovers a signer on line 145 and tests it on line 151 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/0xSocialHouse.sol, line 293) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: PAUSE (slot 14) is set, so mint reverts in saleIsOpen (line 69). The owner, an admin and an account without code that has sent transactions, can lift it with setPause (line 221); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
