---
id: gearpod-3adf71d5-rotate-signer-before-migrating
format: 2
title: 'GearPod: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every pod window is closed. If the owner reopens one, a signer with real code breaks batchMint; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  name: GearPod
  code: verified
  code_url: https://etherscan.io/address/0x3adf71d5fbb59e32730ceb8e6605af958a204e6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79a20cf7331f37432e078d923074e42512e3585a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  file: contracts/GearPod.sol
  line: 109
  has: if (hash.toEthSignedMessageHash().recover(_signature) != signer) {
  says: batchMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  file: contracts/GearPod.sol
  line: 221
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x7ef9154d113f6ed7b520a87dfa2273a5d2ab6324'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - notes
- id: shut-condition
  source: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  file: contracts/GearPod.sol
  lines: [117, 118]
  has: 'revert windowClosed();'
  says: batchMint reverts windowClosed unless every pod it mints holds its sale window
  for: [what, evidence-1, justification, notes]
- id: shut-window-0
  call: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  fn: 'pods(uint256)(uint256,uint256,uint256,string)'
  args: [0]
  is: [0, 1, 0, 'QmY9QaRqUtrFsvWxhwCs5tsBoaaL4BK3nKA7gVABT3ajwQ/0.json']
  says: 'pod 0 opens at unix 0 and closes at unix 1: its window closed before the block'
  for: [what, evidence-3, justification, notes]
- id: shut-window-11
  call: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  fn: 'pods(uint256)(uint256,uint256,uint256,string)'
  args: [11]
  is: [1, 2, 0, 'QmY9QaRqUtrFsvWxhwCs5tsBoaaL4BK3nKA7gVABT3ajwQ/11.json']
  says: 'pod 11 opens at unix 1 and closes at unix 2: its window closed before the block'
  for: [what, evidence-3, justification, notes]
- id: shut-window-12
  call: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  fn: 'pods(uint256)(uint256,uint256,uint256,string)'
  args: [12]
  is: [0, 0, 0, '']
  says: 'pod 12 reads zeroed: its window closed before the block'
  for: [what, evidence-3, justification, notes]
- id: shut-window-20
  call: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  fn: 'pods(uint256)(uint256,uint256,uint256,string)'
  args: [20]
  is: [0, 0, 0, '']
  says: 'pod 20 reads zeroed: its window closed before the block'
  for: [what, evidence-3, justification, notes]
- id: shut-setter
  source: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  file: contracts/GearPod.sol
  lines: [53, 76]
  has: 'onlyOwner'
  says: 'addPod (line 53) and editPod (line 70) set a pod''s sale window; only the owner can call them'
  for: [what, evidence-2, justification, notes]
- id: shut-owner
  call: '0x3adf71d5fbb59e32730ceb8e6605af958a204e6b'
  fn: 'owner()(address)'
  is: '0x79a20cf7331f37432e078d923074e42512e3585a'
  says: the owner is 0x79a20cf7331f37432e078d923074e42512e3585a at the block
  for: [what, evidence-2, evidence-3, notes]
- id: shut-owner-code
  code: '0x79a20cf7331f37432e078d923074e42512e3585a'
  is: contract
  says: the owner is a contract that can call the setters
  for: [what, evidence-2, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: batchMint is shut at the block: pods 0, 11, 12 and 20 read closed or zeroed windows, the guard reverts (GearPod.sol:117-118), and only the owner can reopen a window or replace the signer"
  claims: "fbd089404e7e4a22564cfec7afcf14dd0b26d5180cf6fc462a5c8593e18c9a4c"
related: []
---

## What happens

GearPod's signed path, batchMint, is shut: every pod's sale window closed, so any mint reverts windowClosed. If the owner reopens a window, batchMint needs the stored signer's ECDSA signature, and fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [batchMint](https://etherscan.io/address/0x3adf71d5fbb59e32730ceb8e6605af958a204e6b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x3adf71d5fbb59e32730ceb8e6605af958a204e6b#code) changes the signer; the owner can also reopen a pod's window with addPod or editPod.
- Every pod's window is closed at the block: pod 0 closes at unix 1, pod 12 reads zeroed. The owner, [0x79a2…585a](https://etherscan.io/address/0x79a20cf7331f37432e078d923074e42512e3585a), is a contract.

## Reviewer notes

### Mechanism

batchMint (contracts/GearPod.sol, line 94) recovers a signer on line 109 and tests it on line 109 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/GearPod.sol, line 221) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: all pods, ids 0-20, were read at the block. Pods 0-11 hold placeholder windows that ended at unix 1-2; pods 12-20 read zeroed. A mint of any pod reverts windowClosed (lines 117-118). The owner, a Safe proxy at 0x79a2…585a, can reopen a window with addPod (line 53) or editPod (line 70) and can replace the signer with setSigner (line 221); the path is not closed for good.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-08-19, recovering 0x7ef9…6324; 45 transactions called the address in the 90 days before the block. 4 different addresses were recovered on record (a wrong signature recovers a random one).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pod windows that are closed and the owner's way to reopen one; migration notice and rating stand.
