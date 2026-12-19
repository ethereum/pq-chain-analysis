---
id: contract-10998981-signed-shortcut-lost
format: 2
title: LP token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; approve still works by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  code: bytecode
  code_url: https://etherscan.io/address/0x1099898146a5aa42904a58ddeec5d4fbd1cedb84#code
  copies: 3
  family: 919c0435066dd7fe189e9710be70563b
  upgradeable: 'no'
value:
  usd: 192
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Use approve instead of permit for this pair's LP token before the holder's account takes real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: approve
  selector: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: approve(address,uint256)
  says: the LP token has approve, called directly by the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  selector: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: transferFrom(address,address,uint256)
  says: the LP token has transferFrom, which spends an allowance
  for:
  - evidence-2
  - what
- id: compare
  bytecode: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  has: 60015afa1561026957855116908115159182610462575b50
  says: the ecrecover precompile is called with all gas and its result must be non-zero, then compared with the
    owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-reverts
  call: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2f7743a189838d8a58ceef29caea48980e7cfc5f'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'permit with a signature the owner did not make reverts: the signer is checked'
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x2f7743a189838d8a58ceef29caea48980e7cfc5f'
  is: true
  says: a direct approve by the LP holder succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair
  call: '0x20ec976be39d470568548a6bc3a4638f6b736230'
  fn: allPairs(uint256)(address)
  args:
  - 0
  is: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  says: the address is a pair of its factory
  for:
  - what
- id: token0
  call: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: token0()(address)
  is: '0x71b849c6e59b6aba5141e81417632004f9153fb3'
  says: token0 is the Refund Burn token
  for:
  - what
- id: token0-name
  call: '0x71b849c6e59b6aba5141e81417632004f9153fb3'
  fn: name()(string)
  is: Refund Burn
  says: token0's name is Refund Burn
  for:
  - notes
- id: token1
  call: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: totalSupply()(uint256)
  is: 945179682264004625039
  says: the LP token's supply
  for:
  - whose
- id: holder-lp
  call: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f7743a189838d8a58ceef29caea48980e7cfc5f'
  is: 945179682264004624039
  says: one account holds the whole LP supply but the 1,000 minimum liquidity
  for:
  - whose
- id: token-owner
  call: '0x71b849c6e59b6aba5141e81417632004f9153fb3'
  fn: owner()(address)
  is: '0x2f7743a189838d8a58ceef29caea48980e7cfc5f'
  says: 'that LP holder is the owner of the pair''s token0: the pooled funds are the operator''s'
  for:
  - whose
- id: holder-code
  code: '0x2f7743a189838d8a58ceef29caea48980e7cfc5f'
  is: empty
  says: the LP holder's account has no code
  for:
  - notes
- id: holder-nonce
  call: '0x1099898146a5aa42904a58ddeec5d4fbd1cedb84'
  fn: nonces(address)(uint256)
  args:
  - '0x2f7743a189838d8a58ceef29caea48980e7cfc5f'
  is: 0
  says: the LP holder has never used permit here
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10998981, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified RoboDex V2 Refund Burn/WETH pair whose LP permit accepts only an ECDSA signature
    from the owner named, beside approve and transferFrom: INFORMATIONAL under PQ-19 (was LOW); whose operator (one
    key holds the LP supply). Bytecode, so a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and must equal owner (compare bytecode, permit-reverts INVALID_SIGNATURE); approve by holder returns true; no ERC-1271 selector in code; no other card"
  claims: "b0d0cbcde5be84517c3b08ccc2eb1246d22cb796ef9d29b0039382570ce6b815"
related: []
---

## What happens

This Refund Burn-WETH exchange pair issues an LP token with a permit: it recovers the signer with ECDSA and requires it to be the owner named in the call. A holder whose account takes real code loses permit; approve and transferFrom still work, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x1099898146a5aa42904a58ddeec5d4fbd1cedb84#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x1099898146a5aa42904a58ddeec5d4fbd1cedb84#code) has approve and transferFrom, which take no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (LP token name 'RoboDex V2', symbol RBIF-V2), pair 0 of 3 of factory 0x20Ec976b...6230; token0 is the 'Refund Burn' token 0x71b849c6..., token1 WETH. permit (0xd505accf) checks v and the deadline, builds the EIP-712 digest with the standard PERMIT_TYPEHASH and the DOMAIN_SEPARATOR, increments nonces[owner], calls the ecrecover precompile with all gas (PUSH1 0x01 GAS STATICCALL at 0x3f4-0x3f7), and requires the result to be non-zero and equal to the owner argument (0x3fd-0x409, EQ at 0x463), else reverts 'UniswapV2: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly, and an eth_call of approve from the main LP holder returns true at the block; transferFrom spends the allowance. At the block the account 0x2F7743A1...Fc5F, which is owner() of the Refund Burn token, holds every LP token but the 1,000 minimum liquidity; it has no code and its permit nonce is 0. No owner or upgrade path in the pair (the tool read none); the factory's feeTo and feeToSetter are zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: the permit path has no isValidSignature call; the recovered address is compared directly with the owner argument.
- Ruled out: fixed gas: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating; the other static calls are balanceOf reads of the two tokens.
- Ruled out: a closed path: permit is open; the deadline is the caller's argument and the pair has no pause.
- Ruled out: copies: the factory's 2 other pairs (0x4F5b7f61c32E3c88EafCFb16221E903Bd8aAeBe5, 0x286Ee235a1242b59e19BF3DB454ad7A9Eda1837D) are copies with their own LP holders; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
