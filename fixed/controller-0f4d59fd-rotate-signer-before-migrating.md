---
id: controller-0f4d59fd-rotate-signer-before-migrating
format: 2
title: 'Controller: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The claim window is shut (state Soon). The owner can reopen it; then a signer with real code breaks token claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  name: Controller
  code: verified
  code_url: https://etherscan.io/address/0x0f4d59fd4c0235200cc111604b92db325df6b75d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdde75f5fa5b1337d30b46610ea84a98e8bc43258'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setApprover before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  file: Controller.sol
  line: 1566
  has: approver == getApprover(reward),
  says: claimToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  file: Controller.sol
  line: 1670
  has: function setApprover
  says: setApprover changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  fn: approver()(address)
  is: '0xdde75f5fa5b1337d30b46610ea84a98e8bc43258'
  says: The signer it keeps in storage is 0xdde75f5fa5b1337d30b46610ea84a98e8bc43258 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdde75f5fa5b1337d30b46610ea84a98e8bc43258'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  file: Controller.sol
  line: 1558
  has: function claimToken(bytes memory data) external inState(States.Claim) {
  says: claimToken runs only in the Claim state; its modifier (line 1476) reverts every other state
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-shut
  call: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  fn: currentState()(uint8)
  is: 0
  says: 'The state is 0 (Soon) at the block, so the Claim-state guard reverts every claimToken call'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token-balance
  call: '0xcf00ee5d2beb91bc06c797089b416aed7591d855'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  is: 0
  says: The reward token's balance held by the Controller is 0 at the block
  for:
  - what
  - notes
- id: window-setter
  source: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  file: Controller.sol
  line: 1650
  has: function setState(States state) external onlyOwner {
  says: The owner can change the state and reopen the window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x0f4d59fd4c0235200cc111604b92db325df6b75d'
  fn: owner()(address)
  is: '0xdde75f5fa5b1337d30b46610ea84a98e8bc43258'
  says: The owner is the signer's account at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xdde75f5fa5b1337d30b46610ea84a98e8bc43258'
  min: 1
  says: The owner's account has sent transactions, so it can reopen the window
  for:
  - what
  - action
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimToken (Controller.sol:1566) accepts only the stored approver via ECDSA.recover, no 1271; setApprover (1670) is owner-only; approver 0xdde7\u20263258 has no code and is the live owner."
  claims: "104d633f86a22c5bb7e41244fd0c012a211d5db71f70f94e8ac9e90799ee6ac2"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed token claims need state Claim (inState, line 1476) and currentState() is 0 (Soon) at the block; the owner can setState (line 1650) and setApprover (line 1670) replaces the signer."
  claims: "6ae45ecc03dd1c34868fbe9e1f7fc3b6f814ef213c44a97d9d982c7a3bc4b73e"
related: []
---

## What happens

Controller checks the stored signer's ECDSA signature for token claims, but the claim window is shut: the state is Soon, not Claim. The owner can set the state; then a signer that takes real code breaks token claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimToken](https://etherscan.io/address/0x0f4d59fd4c0235200cc111604b92db325df6b75d#code) recovers the signature with ECDSA against the stored signer; its inState(States.Claim) modifier admits the call only in the Claim state.
- [setState and setApprover](https://etherscan.io/address/0x0f4d59fd4c0235200cc111604b92db325df6b75d#code) set the state and replace the signer; only the owner can call them.
- The state is 0 (Soon) at the block. The signer, who is also the owner, is [0xdde7…3258](https://etherscan.io/address/0xdde75f5fa5b1337d30b46610ea84a98e8bc43258), an account without code.

## Reviewer notes

### Mechanism

claimToken (Controller.sol, line 1558) recovers a signer on line 1566 and tests it on line 1566 against the signer it keeps in storage (approver() returns 0xdde75f5fa5b1337d30b46610ea84a98e8bc43258). Neither isValidSignature selector is in the code, so that account is never asked. setApprover (Controller.sol, line 1670) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimToken runs only in the Claim state (line 1558, modifier line 1476) and currentState() is 0 (Soon) at the block; the reward token's balance held by the Controller is 0. The owner, an account without code that has sent transactions, can set the state with setState (line 1650); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the shut claim state and the owner's way to reopen it; migration notice and rating stand.
