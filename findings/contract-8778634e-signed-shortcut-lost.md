---
id: contract-8778634e-signed-shortcut-lost
format: 2
title: HootSwap LP holders whose accounts take real code lose the permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost, for holders who move to real code; approve() keeps the same act open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  code: bytecode
  code_url: https://etherscan.io/address/0x8778634ea80e976fdfd8e96a74f17bd235bb2e87#code
  copies: 2
  family: 5dfe8e8af70dc8f5e2a979f11ed2f619
  upgradeable: 'no'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Approve the router with approve() instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  has: 855afa15801561178e573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117c45750886001600160a01b0316816001600160a01b0316145b61181557
  says: permit calls ecrecover with all gas, then requires the recovered address to be non-zero and equal to the
    owner argument
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  has: 537761703a20494e56414c49445f5349474e4154555245
  says: 'the code carries the revert reason ''Swap: INVALID_SIGNATURE'' of a failed permit'
  for:
  - evidence-1
- id: permit-sel
  selector: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair has an ERC-2612 style permit
  for:
  - what
- id: no1271
  selector: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  fn: approve(address,uint256)
  says: the pair has a direct approve
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2d91dd9eec5e45cac44432bfe4fc9bded308293f'
  - '1'
  from: '0x77742fc34feed4e64dc0800b82721588b99ad46f'
  is: true
  says: a holder can approve the router by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: name
  call: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  fn: name()(string)
  is: HootSwap-LP-Token
  says: the token names itself a HootSwap LP token on chain
  for:
  - what
- id: supply
  call: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  fn: totalSupply()(uint256)
  is: '59208899441953956417654'
  says: 'LP tokens are outstanding: the reserves belong to liquidity providers'
  for:
  - whose
- id: reserves
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  is: '2441361974323859'
  says: the pair holds WETH reserves
  for:
  - whose
- id: tx-permit
  tx: '0xbd6163ff3e1fa9101ccb0da88f2fe567c78a20b93e35e34e5aa3a9016d343670'
  to: '0x2d91dd9eec5e45cac44432bfe4fc9bded308293f'
  ok: true
  says: a holder removed liquidity through the router with a permit (removeLiquidityETHWithPermit), and it succeeded
  for:
  - evidence-2
  - what
- id: log-approval
  logs: '0x8778634ea80e976fdfd8e96a74f17bd235bb2e87'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 16989699
  to: 16989699
  topics:
  - '0x00000000000000000000000077742fc34feed4e64dc0800b82721588b99ad46f'
  min: 1
  says: in that block the pair logged an Approval from the holder, set by the permit
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8778634e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style pair named HootSwap-LP-Token on chain; read from bytecode, so the
    card stays a candidate. permit calls ecrecover with all gas and reverts unless the result is non-zero and the
    owner; no ERC-1271 path; approve stays open. A signed shortcut only: PQ-19, re-rated LOW to INFORMATIONAL. Fix:
    holders moving to real code approve directly. Refuter agreed. Reader''s correction: removed project ''hootswap'',
    which rested only on the pair''s own name() (a contract''s own claim, not a team source); the refuter''s answer
    is kept as refute-before-edit.json.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show permit's ecrecover==owner requirement with no isValidSignature, approve works by direct call, and the cited tx calls removeLiquidityETHWithPermit (0xded9382a)"
  claims: "89f2b37fd3c1d966a4d164be620fddd9b98172827203966d91d2d941aa7dd343"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit calls ecrecover with all gas and requires recovered==owner with no ERC-1271 selector (recover, no1271), approve works by direct call, and the cited router permit tx and its Approval log re-read ok"
  claims: "89f2b37fd3c1d966a4d164be620fddd9b98172827203966d91d2d941aa7dd343"
related: []
---

## What happens

This HootSwap pair's LP token accepts a permit: an ECDSA signature of the holder sets an allowance, which the router uses to remove liquidity in one step. A holder whose account takes real code loses the permit; approve() still works, and an EIP-7702 delegation keeps the permit working.

## Evidence

- The [pair's code](https://etherscan.io/address/0x8778634ea80e976fdfd8e96a74f17bd235bb2e87#code) accepts a permit only if the recovered address is non-zero and equals the owner, with no ERC-1271 path.
- [A router call](https://etherscan.io/tx/0xbd6163ff3e1fa9101ccb0da88f2fe567c78a20b93e35e34e5aa3a9016d343670) removed liquidity with a permit; the pair logged the holder's approval.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (name() HootSwap-LP-Token, factory 0x1ffec294...). permit (0xd505accf) checks the deadline, increments nonces[owner], builds the EIP-712 digest, and calls the ecrecover precompile forwarding all remaining gas (GAS then STATICCALL at 0x177c). It then requires the result to be non-zero and equal to the owner argument, else reverts 'Swap: INVALID_SIGNATURE', and writes allowance[owner][spender]. There is no isValidSignature call. approve (0x095ea7b3) sets the caller's allowance with no signature, so a holder with real code approves directly and then calls the router's removeLiquidity instead of removeLiquidityWithPermit. The pair is in use: totalSupply is non-zero, reserves are held, and the dossier counts 13 transactions in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a signature held for later: the permit is consumed in the same transaction by the router (tx 0xbd6163ff...: Approval then Transfer from the holder), so nobody relies on it afterwards.
- Ruled out: a proxy: the tool read no proxy and the code has no delegatecall to an implementation; the family's other address 0xbecc1d7bf81f1f355e28d81c6daaeb630ee7198b is a separate pair with its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
