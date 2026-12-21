---
id: contract-0195d2a5-signed-shortcut-lost
format: 2
title: Pendle market LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  project: pendle
  label: 'created by Pendle: Aave Market Factory'
  code: bytecode
  code_url: https://etherscan.io/address/0x0195d2a531b207b46496f82c6dd65dc7a140a571#code
  copies: 3
  family: 0326aa8162fbc58c1525126be863f1ed
  upgradeable: 'no'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: name()(string)
  is: Pendle Market
  says: the token names itself Pendle Market
  for:
  - project
  - what
- id: expiry
  call: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: expiry()(uint256)
  is: 1672272000
  says: the market expired on 2022-12-29
  for:
  - what
- id: permit-sel
  selector: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  has: 80840390855afa158015612faa57
  says: the ecrecover staticcall is made with all remaining gas (GAS STATICCALL)
  for:
  - what
- id: invalid-sig
  bytecode: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  has: 16145b611798576040805162461bcd60e51b8152602060048201526011602482015270494e56414c49445f5349474e4154555245
  says: the recovered address is compared with the owner and the call reverts INVALID_SIGNATURE when they differ
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c8aef8b3e17b686d9c00d95a056f088ae0c03b93dd2bccb0f3f3e37680d75a1df3f0617589db111be49c95d2e401e830172f07a00354f2c5a5875606f799b9b1c'
  is: ''
  says: a permit that a test key signed for its own address succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNATURE
  says: a permit whose signature does not recover the named owner reverts INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask a signer with code through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: supply
  call: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: totalSupply()(uint256)
  is: 48972073
  says: LP tokens are outstanding
  for:
  - whose
- id: locked-min
  call: '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 1000
  says: only 1,000 of them are the locked minimum at address 1; the rest belong to LP holders
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0195d2a531b207b46496f82c6dd65dc7a140a571'
  is: 8459019
  says: the market holds 8.46 USDC of pool reserves backing the LP tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0195d2a5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. This expired Pendle market''s
    LP token (PENDLE-LPT) accepts an ECDSA-signed permit whose recovered address must equal the owner, with no ERC-1271
    path; a direct approve still works, and nothing is locked. It holds about 8.46 USDC for LP holders. The project
    rests on the on-chain name() ''Pendle Market''. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and compares with owner (invalid-sig bytecode, permit-ok/permit-bad calls), no ERC-1271 selector, and approve by direct call returns true: a PQ-19 signed shortcut"
  claims: "0d41553fdb0fd7cec4a619f61eb4f6de56fd72c96e9114f41501ea1642ac845b"
related: []
---

## What happens

This expired Pendle market's LP token lets a holder approve a spender with a signed permit, which recovers the signer and requires it to be the named owner. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x0195d2a531b207b46496f82c6dd65dc7a140a571#code) has permit, which reverts with INVALID_SIGNATURE when the recovered address is not the owner, and no ERC-1271 check.

## Reviewer notes

### Mechanism

The code is unverified. permit (selector 0xd505accf) checks the deadline (PERMIT_EXPIRED), builds the EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH with nonces(owner), calls the ecrecover precompile with all remaining gas (staticcall at pc 0x2f99), then requires the recovered address to be non-zero and equal to owner (EQ at pc 0x1752), else reverts INVALID_SIGNATURE, and sets the allowance. A permit signed by a test key for its own address succeeds at the block (empty return); the same call with a wrong owner or signature reverts INVALID_SIGNATURE. approve(address,uint256) called directly returns true. The market expired at 1672272000 (2022-12-29); the LP token still has a supply of 48,972,073 wei, of which 1,000 sit at address 1, and the market holds about 8.46 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: a closed path: the expired market's permit still runs at the block (a valid permit succeeds, no expiry guard reached before the signature check).
- Ruled out: other copies: the family has 3 addresses; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
