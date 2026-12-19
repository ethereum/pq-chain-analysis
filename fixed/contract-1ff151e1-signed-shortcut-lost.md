---
id: contract-1ff151e1-signed-shortcut-lost
format: 2
title: Saitamask LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ff151e1af418deeb96f24fb3c0f6812193b58a3#code
  copies: 13
  family: 817822bcb4f727f623554870ac0a8e3a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  has: 855afa1580156115a8573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  has: 6001600160a01b038116158015906115de5750886001600160a01b0316816001600160a01b0316145b61162f576040805162461bcd60e51b815260206004820152601e60248201527f53616974616d61736b56313a20494e56414c49445f5349474e4154555245
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call, else it
    reverts INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-fn
  selector: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: only 1,000 LP units exist
  for:
  - evidence-2
  - what
- id: burned
  call: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all of them
  for:
  - evidence-2
  - what
- id: reserves
  call: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '57'
  - '13557'
  - '1651154260'
  says: the reserves are dust and last changed at timestamp 1651154260 (2022-04-28)
  for:
  - evidence-2
  - what
- id: router-listed
  call: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  data: '0xfe13552200000000000000000000000092c2262e8a0e672636487ae47b76b17341f2b805'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the SaitamaskV1 router is on the pair's mint whitelist
  for:
  - what
- id: mint-by-router
  call: '0x1ff151e1af418deeb96f24fb3c0f6812193b58a3'
  fn: mintSaitamask(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x92c2262e8a0e672636487ae47b76b17341f2b805'
  is: '19'
  says: called by the router, the pair mints new LP tokens
  for:
  - what
  - whose
- id: router-open
  call: '0x92c2262e8a0e672636487ae47b76b17341f2b805'
  fn: addLiquiditySaitamask(address,address,uint256,uint256,uint256,uint256,address,uint256)(uint256,uint256,uint256)
  args:
  - '0x8B3192f5eEBD8579568A2Ed41E6FEB402f93f73F'
  - '0xAFbF03181833aB4E8DEc24D708a2a24c2bAaa4a4'
  - '57'
  - '13557'
  - '0'
  - '0'
  - '0x1111111111111111111111111111111111111111'
  - '99999999999'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'TransferHelper::transferFrom: transferFrom failed'
  says: an arbitrary caller's add-liquidity passes the router's checks and fails only for lack of tokens
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ff151e1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Saitamask LP pair (unverified): permit accepts only ECDSA (SaitamaskV1: INVALID_SIGNATURE), no
    ERC-1271; approve stays open. No one holds LP at the block (only the 1,000 burned units), but the factory''s
    whitelisted router can mint LP again, so not retired. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on
    bytecode. The author''s removal was overturned by the first refuter; the second refuter agrees with the notice.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner with no 1271 selector (rec, cmp, no-1271 checks), approve 0x095ea7b3 present; supply 1000 at zero address, reserves and router mint path re-read"
  claims: "13ffaa10ed06121e387f1efae2b8c07da32edd87fad049cbf3de5eb903015c59"
related: []
---

## What happens

This Saitamask pair's LP token takes a permit only if an ECDSA signature recovers the holder, with no ERC-1271 path; approve stays open. No one holds LP tokens and the reserves are dust, but new liquidity through the router would mint LP again.

## Evidence

- The pair's [bytecode](https://etherscan.io/address/0x1ff151e1af418deeb96f24fb3c0f6812193b58a3#code) reverts permit with INVALID_SIGNATURE unless the recovered address is nonzero and equals the owner.
- Of the [LP token](https://etherscan.io/address/0x1ff151e1af418deeb96f24fb3c0f6812193b58a3#readContract) only 1,000 units exist, all at the zero address; reserves are 57 and 13,557 units.

## Reviewer notes

### Mechanism

permit (0xd505accf) builds the EIP-712 digest with the standard Permit typehash, calls the ecrecover precompile with all remaining gas (a failed call reverts), and then requires that the recovered address is nonzero and equals the owner argument, else it reverts 'SaitamaskV1: INVALID_SIGNATURE'; on success it runs the internal approve. The code holds neither ERC-1271 selector. approve (0x095ea7b3) sets the caller's allowance with no signature. mintSaitamask (0xf772f45d) is restricted to a whitelist; the factory's SaitamaskV1 router 0x92c2262e8a0e672636487ae47b76b17341f2b805 is on it, and its addLiquiditySaitamask accepts any caller up to the token transfer, so new liquidity mints LP tokens again.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a retired pair closed for good: totalSupply is the 1,000 minimum liquidity at the zero address, but a mint from the whitelisted router returns 19 LP and an arbitrary caller's addLiquiditySaitamask fails only at the token transferFrom.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes all remaining gas (GAS opcode before STATICCALL).
- Ruled out: the other 12 pairs of the same factory run the same code with their own state; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
