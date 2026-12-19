---
id: stakingcontract-278a022f-rotate-signer-before-migrating
format: 2
title: 'StakingContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'increaseWeight reverts at the block on a reward underflow. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  name: StakingContract
  code: verified
  code_url: https://etherscan.io/address/0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1#code
  copies: 2
  family: 7cc4619e49ef475d4101ea96b79b22f3
  admin: '0xfcf62b37d43d3e4031924a6b513e3a6010ae57ca'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigAdd before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  file: StakingContract.sol
  line: 803
  has: require(signatureAddress == _recoverSigner(sender, weight_, signature),
  says: increaseWeight recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  file: StakingContract.sol
  line: 1124
  has: function setSigAdd
  says: setSigAdd changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  fn: signatureAddress()(address)
  is: '0x3e974b6bb6b4580ef1d467640d077f8ed43f727f'
  says: The signer it keeps in storage is 0x3e974b6bb6b4580ef1d467640d077f8ed43f727f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3e974b6bb6b4580ef1d467640d077f8ed43f727f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  file: 'StakingContract.sol'
  line: 789
  has: 'rewardPerPeriod = (latestRewardPeriod - totalStaked)'
  says: 'calculateRewardPerPeriod subtracts the total stake from the period number, which underflows when the period being closed holds stake'
  for: [what, justification, notes]
- id: shut-condition-call
  source: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  file: 'StakingContract.sol'
  line: 799
  has: 'handleNewPeriod(currentPeriod());'
  says: 'increaseWeight first closes the elapsed periods with handleNewPeriod, which calls calculateRewardPerPeriod (line 755)'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  fn: 'handleNewPeriod(uint256)()'
  args: [2]
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000011'
  says: 'closing the periods up to the current one (2) reverts with an arithmetic underflow at the block: increaseWeight is shut'
  for: [what, justification, evidence-3, notes]
- id: shut-period
  call: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  fn: 'currentPeriod()(uint256)'
  is: 2
  says: 'the current period is 2, the cap, while the latest closed period is 0'
  for: [what, notes]
- id: shut-latest
  call: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  fn: 'latestRewardPeriod()(uint256)'
  is: 0
  says: 'no period has been closed yet'
  for: [what, notes]
- id: shut-staked
  call: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  fn: 'totalNewStake(uint256)(uint256)'
  args: [0]
  is: 100000000000000055
  says: 'stake waits to enter the closed periods, so the total stake exceeds the period number'
  for: [what, notes]
- id: shut-setter
  source: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  file: 'StakingContract.sol'
  lines: [1145, 1146]
  has: 'function updateMaxNumberOfPeriods(uint value) public onlyOwner { maxNumberOfPeriods = value;'
  says: 'the owner can lower the period cap that currentPeriod returns (lines 1168-1169)'
  for: [what, evidence-3, notes]
- id: shut-cap
  source: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  file: 'StakingContract.sol'
  lines: [1168, 1169]
  has: 'if(period > maxNumberOfPeriods){ period = maxNumberOfPeriods;'
  says: 'currentPeriod never returns more than maxNumberOfPeriods'
  for: [what, notes]
- id: shut-setter-effect
  call: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  fn: 'handleNewPeriod(uint256)()'
  args: [1]
  is: []
  says: 'closing periods only up to 1 succeeds at the block, so a cap of 1 lets increaseWeight run again'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1'
  fn: 'owner()(address)'
  is: '0xfcf62b37d43d3e4031924a6b513e3a6010ae57ca'
  says: 'the owner can call updateMaxNumberOfPeriods'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0xfcf62b37d43d3e4031924a6b513e3a6010ae57ca'
  is: empty
  says: 'the owner is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0xfcf62b37d43d3e4031924a6b513e3a6010ae57ca'
  min: 18
  says: 'the owner has sent transactions'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: increaseWeight checks recovery against signatureAddress 0x3e97\u2026727f (line 803); handleNewPeriod(2) underflows, and owner 0xfcf6\u202657ca (codeless, nonce 18) can lower the cap so handleNewPeriod(1) runs"
  claims: "7d9bac77fd177fcb55e223e3cd3522a4a641702b385afd2090ba4a2a7884b9f5"
related: []
---

## What happens

StakingContract's increaseWeight checks the stored signer's ECDSA signature, and at the block it is shut: its reward update underflows. The owner can reopen it with updateMaxNumberOfPeriods; then a signer with real code breaks it. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [increaseWeight](https://etherscan.io/address/0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigAdd](https://etherscan.io/address/0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1#code) changes the signer; only the owner can call it.
- The signer at the block is [0x3e97…727f](https://etherscan.io/address/0x3e974b6bb6b4580ef1d467640d077f8ed43f727f), an account without code. increaseWeight reverts on an underflow at the block; the owner can reopen it with [updateMaxNumberOfPeriods](https://etherscan.io/address/0x278a022f6bfcd41dbad0fe0133cb5702c07f28d1#code).

## Reviewer notes

### Mechanism

increaseWeight (StakingContract.sol, line 798) recovers a signer on line 803 and tests it on line 803 against the signer it keeps in storage (signatureAddress() returns 0x3e974b6bb6b4580ef1d467640d077f8ed43f727f). Neither isValidSignature selector is in the code, so that account is never asked. setSigAdd (StakingContract.sol, line 1124) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: increaseWeight first runs handleNewPeriod (line 799), and with the current period at its cap of 2, no period closed and stake waiting, calculateRewardPerPeriod underflows at line 789, so every call reverts. The owner, an account without code that has sent transactions, can lower the cap with updateMaxNumberOfPeriods (line 1145); handleNewPeriod(1) succeeds at the block, so the path is not closed for good. There is no pause, and the owner is not zero.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.
