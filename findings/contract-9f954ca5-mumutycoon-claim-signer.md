---
id: contract-9f954ca5-mumutycoon-claim-signer
format: 2
title: MUTY claim distributor trusts one ECDSA signer its owner can replace
status: candidate
severity: MEDIUM
justification: "One ECDSA key signs every claim; the owner can only name another such key, so the fix is a new distributor."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  code: decompiled
  code_url: code/0x0b1764dec52702263d71be7d68a46b2729525baa5b09aa53d491193d54c29995.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x7d7e03d8f6c3870752249cbea0f787690e29d462'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Move claims to a new distributor that checks a post-quantum signature, and withdraw what is deposited here."
evidence_level: bytecode
checks:
- id: sel-claim
  selector: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  fn: claim(string,uint256,uint256,uint256,bytes)
  says: the claim function is in the code
  for:
  - evidence-1
  - what
- id: signer
  call: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  fn: signer()(address)
  is: '0x57f2969f27438bc1241837405fea7822d7851e76'
  says: one signer key is set
  for:
  - what
- id: sel-update
  selector: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  fn: updateSigner(address)
  says: the signer can be replaced
  for:
  - action
  - evidence-1
  - justification
- id: update-owner
  call: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  fn: updateSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a plain address cannot replace the signer
  for:
  - evidence-1
  - justification
- id: owner
  call: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  fn: owner()(address)
  is: '0x7d7e03d8f6c3870752249cbea0f787690e29d462'
  says: the owner account
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x7d7e03d8f6c3870752249cbea0f787690e29d462'
  is: empty
  says: the owner is an EOA
  for:
  - notes
- id: sel-pause
  selector: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  fn: pause()
  says: the contract can be paused
  for:
  - action
  - evidence-1
  - justification
- id: sel-deposit
  selector: '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  fn: depositTokens(uint256)
  says: the owner funds it with deposits
  for:
  - what
  - whose
- id: muty
  call: '0xecdbe2054968acf76039c4c28c41e8acc27f77af'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0'
  is: '0'
  says: it holds no MUTY
  for:
  - evidence-1
  - justification
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-9f954ca5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): MuMuTycoon claims pay from the distributor''s own MUTY balance (0 at
    the block) on one ECDSA claim signer; claim enforces the pause flag, and the live owner EOA alone can pause
    or replace the signer (its own key could reverse that): LOW. Re-rated MEDIUM to LOW (candidate). Refuter agreed.'
related: []
---

## What happens

The contract pays MUTY to callers of claim whose claim is signed by one ECDSA key, signer(). A quantum attacker with that key could claim whatever MUTY the owner deposits; it holds none now and nobody called it in 90 days.

## Evidence

- The [contract](https://etherscan.io/address/0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0#code) has claim, signer, owner-only updateSigner and pause; its MUTY balance is 0.

## Reviewer notes

### Mechanism

Unverified code. claim(string,uint256,uint256,uint256,bytes) recovers an EIP-712 digest and compares it with signer() (0x57f2969f). updateSigner(address) is owner-only (reverts for a plain address) and stores a new signer address; pause() and unpause() are owner-only. The owner 0x7d7e03d8 is an EOA (nonce 42), also withdrawAddress, and funds the contract with depositTokens; at the block it holds 0 MUTY and paused() is false. A replacement signer is still ECDSA. Rated MEDIUM (exposure rubric, step 3): the code can't change, so the fix is a new deployment. The owner can pause claims and withdraw deposits, which stops the claims too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A proxy or upgrade path: the tool reads it as not upgradeable.

### Questions

- Whether claim checks paused() could not be confirmed from the decompiled code.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on holding no MUTY; the other claim signers with the same fix are MEDIUM.
