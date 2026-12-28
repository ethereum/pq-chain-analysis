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
  for: [evidence-1, justification]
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
  for: [evidence-1]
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
  for: [evidence-1, what, whose]
- id: claim-real
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  data: "0xbc1133de00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000760000000000000000000000000000000000000000000000000000000069a3c02c00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000186d7871356679336f7268326937786b633865766a6769686b0000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000aa00be18c289000000000000000000000000000000000000000000000000000000000000000000041621c17fbdb891e0f055d68fd174ce43e427ece759d0b0331c0cb492c7541955a69f71e99e214ca958da76e8ad6f7889aadca20b99ce473538ab5c76b9dfd8f711b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x70f7c6f22bc64b1aa37562d860738c7b213079f1"
  is: "0x"
  at: 24559901
  says: "a real claim, called again one block before it was sent, is accepted"
  for: [what, justification, notes]
- id: claim-altered
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  data: "0xbc1133de00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000760000000000000000000000000000000000000000000000000000000069a3c02c00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000186d7871356679336f7268326937786b633865766a6769686b0000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000aa00be18c289000000000000000000000000000000000000000000000000000000000000000000041621017fbdb891e0f055d68fd174ce43e427ece759d0b0331c0cb492c7541955a69f71e99e214ca958da76e8ad6f7889aadca20b99ce473538ab5c76b9dfd8f711b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x70f7c6f22bc64b1aa37562d860738c7b213079f1"
  reverts_with: "0x8baa579f"
  at: 24559901
  says: "the same claim with one digit of its signature changed is refused with InvalidSignature()"
  for: [what, justification, notes]
- id: claim-other-signer
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  data: "0xbc1133de00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000760000000000000000000000000000000000000000000000000000000069a3c02c00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000186d7871356679336f7268326937786b633865766a6769686b0000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000aa00be18c289000000000000000000000000000000000000000000000000000000000000000000041621c17fbdb891e0f055d68fd174ce43e427ece759d0b0331c0cb492c7541955a69f71e99e214ca958da76e8ad6f7889aadca20b99ce473538ab5c76b9dfd8f711b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x70f7c6f22bc64b1aa37562d860738c7b213079f1"
  reverts_with: "0x8baa579f"
  at: 24559901
  override:
    '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000beef00'
  says: "and so is the real claim once another address is stored as signer"
  for: [what, justification, action, notes]
- id: ecrecover
  bytecode: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  has: "6020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile"
  for: [what, justification, action, notes]
- id: no-1271
  bytecode: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for: [justification, action, notes]
- id: no-upgrade
  selector: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgrade function"
  for: [justification, action, notes]
- id: withdraw-tx
  tx: "0x31b0d901009d94ecc0b47813eaafa6ce91e9a25a406f17b957c1737e660a814f"
  to: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  ok: true
  says: "the owner withdrew tokens with 0x401d4482 before"
  for: [action, notes]
- id: withdraw-address
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  fn: "withdrawAddress()(address)"
  is: "0x7d7e03d8f6c3870752249cbea0f787690e29d462"
  says: "the account that may withdraw is the owner"
  for: [action, notes]
- id: not-paused
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for: [what, notes]
- id: claim-paused
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  data: "0xbc1133de00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000760000000000000000000000000000000000000000000000000000000069a3c02c00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000186d7871356679336f7268326937786b633865766a6769686b0000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000aa00be18c289000000000000000000000000000000000000000000000000000000000000000000041621c17fbdb891e0f055d68fd174ce43e427ece759d0b0331c0cb492c7541955a69f71e99e214ca958da76e8ad6f7889aadca20b99ce473538ab5c76b9dfd8f711b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x70f7c6f22bc64b1aa37562d860738c7b213079f1"
  reverts_with: "0xd93c0665"
  at: 24559901
  override:
    '0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000057f2969f27438bc1241837405fea7822d7851e7601'
  says: "the real claim is refused with EnforcedPause() once the pause flag is set"
  for: [evidence-1, notes]
- id: update-by-owner
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  data: "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x7d7e03d8f6c3870752249cbea0f787690e29d462"
  is: "0x"
  says: "the owner can store another signer address"
  for: [evidence-1, justification, notes]
- id: pause-by-owner
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  data: "0x8456cb59"
  from: "0x7d7e03d8f6c3870752249cbea0f787690e29d462"
  is: "0x"
  says: "the owner can pause"
  for: [evidence-1, notes]
- id: pause-other
  call: "0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0"
  data: "0x8456cb59"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x118cdaa7"
  says: "another account cannot"
  for: [evidence-1, notes]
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
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All my points landed: 22 checks pass; ecrecover, no-1271, signer-only claims, withdraw and pause are checked; MEDIUM holds by design (no upgrade, the fix is a new distributor)"
  claims: "92cb8df3ad22c03eda8b3840387e758c0eab03dc5cc4644c2c2ea1ed1f142090"
related: []
---

## What happens

The contract pays MUTY to callers of claim whose claim is signed by one ECDSA key, signer(). A quantum attacker who recovers that key can sign claims and take whatever MUTY the owner deposits. It is not paused, and it holds no MUTY at the block.

## Evidence

- The [contract](https://etherscan.io/address/0x9f954ca511ea6c453fc743d0d9b8fbf17e7d86c0#code) has claim, signer, owner-only updateSigner and pause; its MUTY balance is 0.

## Reviewer notes

### Mechanism

Unverified code. claim(string,uint256,uint256,uint256,bytes) accepts only a signature by signer() (claim-real, claim-altered, claim-other-signer). updateSigner(address) and pause() are the owner's, and a paused contract refuses claims (claim-paused). The owner 0x7d7e03d8 is an EOA and also withdrawAddress; at the block the contract holds 0 MUTY and paused() is false. A replacement signer is one more ECDSA key, because the code asks no contract signer (no-1271). Rated MEDIUM (exposure rubric, step 3): the code can't change, so the fix is a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A proxy or upgrade path: the tool reads it as not upgradeable.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): the code cannot change, so the fix is a new distributor. The open question on paused() is answered: a paused contract refuses claims.
