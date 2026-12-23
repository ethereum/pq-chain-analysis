---
id: crosschainbridge-r2-c437df90-rotate-signer-before-migrating
format: 2
title: 'CrossChainBridge_R2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The bridge is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  name: CrossChainBridge_R2
  code: verified
  code_url: https://etherscan.io/address/0x85ea08796eb66820379039cab034722e69e4e16c#code
  proxy_of: '0x85ea08796eb66820379039cab034722e69e4e16c'
  copies: 2
  family: b9479c0d47205e66ff83887e10d8907b
  upgradeable: 'yes'
  admin: '0x6a4ae724394147117832879f5f5c88608f448ad9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the signer with changeConsensus before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: project:/contracts/upgrades/CrossChainBridge_R2.sol
  line: 357
  has: require(ECDSAUpgradeable.recover(hash, proofSignature) == _consensusAddress, "bad signature");
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x85ea08796eb66820379039cab034722e69e4e16c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x85ea08796eb66820379039cab034722e69e4e16c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: project:/contracts/upgrades/CrossChainBridge_R2.sol
  line: 528
  has: function changeConsensus
  says: changeConsensus changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4069d8a3de3a72eca86ca5e0a4b94619085e7362'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x7310af5d53e08259915bc3547daf343d188b9c36db8dd6b3ff3b5e70565e88df'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: shut-condition
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: 'CrossChainBridge_R2.sol'
  line: 337
  has: 'external nonReentrant whenNotPaused override {'
  says: 'withdraw reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: withdraw is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: 'CrossChainBridge_R2.sol'
  lines: [524, 525]
  has: 'function unpause() public onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  fn: 'owner()(address)'
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: 'the owner is a Safe with a threshold of 3'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: 'getThreshold()(uint256)'
  is: 3
  says: 'the owner is a Safe with a threshold of 3'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw is shut at the block (paused() read; CrossChainBridge_R2.sol:337); the owner can reopen it with unpause (line 524); recovery against the signer, no 1271 selector."
  claims: "ece71717675d99af57d8f9266534e575a718de8db11f73da2dc77e6105e97610"
related: []
---

## What happens

CrossChainBridge_R2's withdraw checks the stored signer's ECDSA signature, and at the block withdraw is shut: the bridge is paused. The owner can unpause it; then a signer that takes real code breaks withdraw. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [withdraw](https://etherscan.io/address/0x85ea08796eb66820379039cab034722e69e4e16c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeConsensus and unpause](https://etherscan.io/address/0xc437df90b37c1db6657339e31bfe54627f0e7181#code) change the signer and reopen withdraw, which is shut at the block.
- Its latest signed [transaction](https://etherscan.io/tx/0x7310af5d53e08259915bc3547daf343d188b9c36db8dd6b3ff3b5e70565e88df) on record recovered [0x4069…7362](https://etherscan.io/address/0x4069d8a3de3a72eca86ca5e0a4b94619085e7362), an account without code.

## Reviewer notes

### Mechanism

withdraw (project:/contracts/upgrades/CrossChainBridge_R2.sol, line 333) recovers a signer on line 357 and tests it on line 357 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeConsensus (project:/contracts/upgrades/CrossChainBridge_R2.sol, line 528) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so withdraw reverts in whenNotPaused (line 337). The owner, a Safe with a threshold of 3, can unpause it with unpause (line 524); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
