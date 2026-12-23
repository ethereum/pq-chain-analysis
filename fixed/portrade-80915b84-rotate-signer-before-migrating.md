---
id: portrade-80915b84-rotate-signer-before-migrating
format: 2
title: 'Portrade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  name: Portrade
  code: verified
  code_url: https://etherscan.io/address/0x80915b847e591384e0bfea3026faddb9acd5bc05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3d2198075d52019ba2d8ff67b4701560f5c12df6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  file: src/Portrade.sol
  line: 73
  has: message.toEthSignedMessageHash().recover(signature) ==
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  file: src/Portrade.sol
  line: 106
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x79a91e41c9de7c9f26aa904e23169703513c8ef3'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  file: 'Portrade.sol'
  line: 57
  has: 'require(!isPaused, "Portrade is currently locked.");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  fn: 'isPaused()(bool)'
  is: true
  says: 'isPaused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  file: 'Portrade.sol'
  lines: [94, 95]
  has: 'function flipPause() external onlyOwner { isPaused = !isPaused;'
  says: 'the owner can unpause it with flipPause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x80915b847e591384e0bfea3026faddb9acd5bc05'
  fn: 'owner()(address)'
  is: '0x3d2198075d52019ba2d8ff67b4701560f5c12df6'
  says: 'the owner is a Safe with a threshold of 1'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0x3d2198075d52019ba2d8ff67b4701560f5c12df6'
  fn: 'getThreshold()(uint256)'
  is: 1
  says: 'the owner is a Safe with a threshold of 1'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (isPaused() read; Portrade.sol:57); the owner can reopen it with flipPause (line 94); recovery against the signer, no 1271 selector."
  claims: "aa4b9dca343afe33522f933bb3ebea085bf62083cfec5d3492c0eb656c35b305"
related: []
---

## What happens

Portrade's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x80915b847e591384e0bfea3026faddb9acd5bc05#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and flipPause](https://etherscan.io/address/0x80915b847e591384e0bfea3026faddb9acd5bc05#code) change the signer and reopen mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x79a9…8ef3](https://etherscan.io/address/0x79a91e41c9de7c9f26aa904e23169703513c8ef3), an account without code.

## Reviewer notes

### Mechanism

_verify (src/Portrade.sol, line 67) recovers a signer on line 73 and tests it on line 73 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (src/Portrade.sol, line 106) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPaused() is true at the block, so mint reverts (line 57). The owner, a Safe with a threshold of 1, can unpause it with flipPause (line 94); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
