---
id: contract-abc27681-rotate-signer-before-migrating
format: 2
title: IDO pool's claim signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the stored signer takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  code: bytecode
  code_url: https://etherscan.io/address/0xabc276813a317632c5497cf8ca06a55d8e1b113e#code
  copies: 4
  family: 5651f24277f3d30a3f20af848b73816b
  upgradeable: 'no'
  admin: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
value:
  usd: 796
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setNewSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  fn: claimTokens(address,uint256,bytes)
  says: the pool has the signed claim function
  for:
  - evidence-1
  - justification
  - what
- id: claim-match
  bytecode: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  has: 504f4f4c3a3a4e4f545f414c4c4f575f544f5f434c41494d
  says: the code holds the revert reason given when the recovered address is not the signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  slot: '0x4'
  is: '0x0000000000000000000000008879d9422458bbc66fead96430363bdb08fdfbff'
  says: the stored signer is set
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x8879d9422458bbc66fead96430363bdb08fdfbff'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: setter
  selector: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  fn: setNewSigner(address)
  says: the pool has a function that replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  fn: owner()(address)
  is: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
  says: the owner is set
  for:
  - action
  - justification
- id: owner-eoa
  nonce: '0xe962eee9a89bd4f8b1927f1bf904fb2abc3524f8'
  min: 117
  says: the owner is an account that sends transactions
  for:
  - action
- id: claimable
  call: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  fn: claimable()(bool)
  is: 'true'
  says: claims are open
  for:
  - what
- id: paused
  call: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused
  for:
  - notes
- id: unclaimed
  call: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  fn: totalUnclaimed()(uint256)
  is: '154828049999999984517195'
  says: buyers have 154,828 tokens left to claim
  for:
  - what
  - whose
- id: held
  call: '0xf8a6572b2a0457dc8112522904edf34a35a2a697'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  is: '154828050000000012057095'
  says: the pool holds the sale tokens owed to buyers
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xabc276813a317632c5497cf8ca06a55d8e1b113e'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector
  for:
  - notes
- id: symbol
  call: '0xf8a6572b2a0457dc8112522904edf34a35a2a697'
  fn: symbol()(string)
  is: DSYNC.AI
  says: the sale token is DSYNC.AI
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abc27681, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token-sale pool (read from bytecode and a decompile): buyers'' tokens are released
    only on a claim signed by one stored signer, a key account; no ERC-1271. The owner, a live key account, replaces
    it with setNewSigner. Holds about 154,828 DSYNC owed to buyers. Re-rated from LOW to INFORMATIONAL PQ-17; stays
    a candidate on unverified code. The refuter agrees. Three other addresses run the same code.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node: claims need one stored signer (slot 4, an account with no code) that the live owner EOA can replace with setNewSigner, and the pool holds the buyers' unclaimed DSYNC. That makes it a PQ-17 migration notice rated INFORMATIONAL with impact liveness, and the action follows the rules."
  claims: "14c478ddb905f53ae8daa021fb1525ec00bf7b887c797ffe36af8b83bbb91cdc"
related: []
---

## What happens

This token sale pool lets buyers claim their tokens only with a claim signed by one stored signer key. It holds the 154,828 DSYNC tokens buyers have not claimed. If the signer's account takes real code, claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xabc276813a317632c5497cf8ca06a55d8e1b113e#code): claimTokens checks the recovered signer and reverts with POOL::NOT_ALLOW_TO_CLAIM; setNewSigner replaces it.

## Reviewer notes

### Mechanism

Decompiled: claimTokens(address,uint256,bytes) requires the caller to be the candidate, recovers the signature with ECDSA (65-byte check, s and v checks) and requires the result to equal the signer stored in slot 4, else POOL::NOT_ALLOW_TO_CLAIM. The buy-with-permission and refund functions check the same signer (POOL:INVALID_SIGNATURE). setNewSigner(address) is owner-only (owner in slot 0) and writes slot 4. At the block the signer is 0x8879d942..., which has no code; the owner 0xe962eee9... has no code and has sent transactions; claimable() is true; the sale closed in March 2023.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector.
- Ruled out: a paused pool: paused() returns false.
- Ruled out: copies of the same code at three other addresses are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
