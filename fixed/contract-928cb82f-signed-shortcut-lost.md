---
id: contract-928cb82f-signed-shortcut-lost
format: 2
title: Kyotox LP token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still calls approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  project: kyotox
  code: bytecode
  code_url: https://etherscan.io/address/0x928cb82fdac02f722368d83ce35856be0bc64516#code
  copies: 2
  family: ba222632620cc9e10cf70bacedceb80d
  upgradeable: 'no'
value:
  usd: 586
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Tell LP holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: pair-name
  call: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: name()(string)
  is: Kyotox - LP
  says: the token is the Kyotox LP token
  for:
  - project
  - what
- id: token0
  call: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: token0()(address)
  is: '0x168e209D7b2F58f1f24b8Ae7B7d35E662bBF11Cc'
  says: token0 is LAI
  for:
  - what
- id: token1
  call: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: token1()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token1 is USDC
  for:
  - what
- id: permit-sel
  selector: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - what
- id: approve-sel
  selector: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the EIP-2612 permit digest
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  has: 5afa158015611aac573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590611ae25750886001600160a01b0316816001600160a01b0316145b
  says: permit recovers with all remaining gas and requires a non-zero recovered address equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  has: 4b796f746f783a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with ''Kyotox: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - project
- id: no-1271
  bytecode: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xeFe9f6A4Ba5fda500d8dC08fBb011e6d2680D39E'
  is: 'true'
  says: the LP holder can approve by a direct call, no signature
  for:
  - action
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x928cb82fdac02f722368d83ce35856be0bc64516'
  is: '586519412'
  says: the pair holds 586.5 USDC
  for:
  - evidence-2
- id: supply
  call: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: totalSupply()(uint256)
  is: '125004999900003999'
  says: the LP token supply
  for:
  - evidence-2
- id: holder
  call: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeFe9f6A4Ba5fda500d8dC08fBb011e6d2680D39E'
  is: '125004999900002999'
  says: one account holds the supply less 1,000
  for:
  - evidence-2
- id: burned
  call: '0x928cb82fdac02f722368d83ce35856be0bc64516'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the other 1,000 are locked at the zero address
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-928cb82f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kyotox LAI/USDC LP token (unverified code): permit recovers the signer with ecrecover and requires
    the owner, no ERC-1271 path; approve does the same act by a direct call, so PQ-19, re-rated from the old LOW
    to INFORMATIONAL. whose stays empty: one EOA holds the LP supply less 1,000 and nothing shows whose it is. The
    refuter agreed. Copy in use 0xa7c0c55d4497659d6809ad76f481202be1c734ec (same code, about 7.6 USDC) is listed
    on the task, no row. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: permit recovers with ecrecover and must equal owner, with no 1626ba7e in the code; approve succeeds by a direct call; the pair holds 586.5 USDC and token0's symbol is LAI."
  claims: "948f3e33f2b7afe0109c36a87dac8aff3ef6f72c573346c1b1e5439177a9ac9a"
related: []
---

## What happens

This Kyotox liquidity-pool token for USDC and LAI lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x928cb82fdac02f722368d83ce35856be0bc64516#code), permit recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the owner; no ERC-1271.
- The [pair](https://etherscan.io/address/0x928cb82fdac02f722368d83ce35856be0bc64516) holds about 586 USDC; one account holds every LP token but the 1,000 locked at the zero address.

## Reviewer notes

### Mechanism

Unverified UniswapV2-style pair (Kyotox - LP, factory 0xafc9a9fa...5b49, token0 LAI 0x168e209d..., token1 USDC). permit (0xd505accf) builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae... and the domain separator, increments nonces[owner], staticcalls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x1a9c), and requires the recovered address to be non-zero and equal to owner, else reverts 'Kyotox: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature. Under EIP-8151 a holder whose account has real code recovers nothing and permit reverts; approve by a direct call stays open. No gas amount is fixed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the final selector 0x1626ba7e is absent from the code, so a holder with real code is not asked another way.
- Ruled out: Fixed gas: the recovery call passes GAS (all remaining gas), so nothing fails with nobody migrating.
- Ruled out: Proxy or upgrade: the tool reads no proxy and upgradeable no; nothing to rotate.
- Ruled out: Copy: the factory's other pair 0xa7c0c55d4497659d6809ad76f481202be1c734ec runs the same code (USDC/0xd04e772b...) with its own holders and about 7.6 USDC in reserve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
