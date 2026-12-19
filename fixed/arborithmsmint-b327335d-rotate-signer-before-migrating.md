---
id: arborithmsmint-b327335d-rotate-signer-before-migrating
format: 2
title: 'ArborithmsMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is locked. If the owner unlocks it, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  name: ArborithmsMint
  code: verified
  code_url: https://etherscan.io/address/0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4085b8cac734637c564022d12cab6b7a55914387'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  file: src/ArborithmsMint.sol
  line: 35
  has: keccak256(abi.encodePacked(tokenId)).toEthSignedMessageHash().recover(signature) == signerAccount,
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  file: src/ArborithmsMint.sol
  line: 59
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  fn: signerAccount()(address)
  is: '0xfe1dd7d9701353b492c0dab2c92245afa09ae95b'
  says: The signer it keeps in storage is 0xfe1dd7d9701353b492c0dab2c92245afa09ae95b at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xfe1dd7d9701353b492c0dab2c92245afa09ae95b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  file: 'src/ArborithmsMint.sol'
  line: 31
  has: 'require(unlocked, "ArborithmsMint: minting locked");'
  says: mint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  fn: 'unlocked()(bool)'
  is: false
  says: At the block unlocked() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  file: 'src/ArborithmsMint.sol'
  lines:
  - 71
  - 72
  has: 'function setUnlocked(bool _unlocked) external onlyOwner {'
  says: The owner can unlock it with setUnlocked
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c'
  fn: 'owner()(address)'
  is: '0x4085b8cac734637c564022d12cab6b7a55914387'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(unlocked, \"ArborithmsMint: minting locked\");') that fails at the block ( fn: 'unlocked()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setUnlocked(bool _unlocked) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "cb982f029aae89cfc3376d53c3d5ff7f3443fbd795a7c27a78ee39abe39ab2ff"
related: []
---

## What happens

ArborithmsMint checks the signer's ECDSA signature for signed mints, but minting is locked. The owner can unlock it; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setUnlocked](https://etherscan.io/address/0xb327335d3b6ecbd414ec2cd8221dbf2baff9bc7c#code) change the signer and unlock minting, which is locked; only the owner can call them.
- The signer at the block is [0xfe1d…e95b](https://etherscan.io/address/0xfe1dd7d9701353b492c0dab2c92245afa09ae95b), an account without code.

## Reviewer notes

### Mechanism

mint (src/ArborithmsMint.sol, line 30) recovers a signer on line 35 and tests it on line 35 against the signer it keeps in storage (signerAccount() returns 0xfe1dd7d9701353b492c0dab2c92245afa09ae95b). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/ArborithmsMint.sol, line 59) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: unlocked() is false, so mint, the signed entry, reverts at line 31. The owner, an account without code that has sent transactions, can unlock it with setUnlocked (line 71); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
