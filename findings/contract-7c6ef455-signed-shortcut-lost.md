---
id: contract-7c6ef455-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: a holder can still call approve itself, and nothing breaks until
  it moves to real code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve directly once a holder's account takes real code; permit stops accepting
  its signatures.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: 60015afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the permit reverts with ''UniswapV2: INVALID_SIGNATURE'' when the recovered address is not the holder'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call exists in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - notes
- id: permit-approve
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: '6105549261291356'
  says: after the signature check, permit jumps to the allowance routine at 0x2913
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: '3361291356'
  says: approve passes the caller to the same allowance routine at 0x2913
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-evt
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: 7f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: the allowance routine emits Approval
  for:
  - evidence-2
- id: deadline
  bytecode: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  has: 4282106105f757
  says: permit compares its deadline with the block time
  for:
  - notes
- id: t0
  call: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: t1
  call: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: supply
  call: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 units
  for:
  - evidence-3
  - what
- id: zero
  call: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 units
  for:
  - evidence-3
  - what
- id: mint-open
  call: '0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e'
  fn: mint(address)(uint256)
  args:
  - '0x00000000000000000000000000000000000000b1'
  is: 1000
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x33db0645b65590fb2bbf3715f5f01e28b40a94c3e5cbbddb5c310417b9151951': '0x0000000000000000000000000000000000000000000000000000000001a0a01e'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xece503891d93995dc2a871ad40cba3111a26da681bdabc33e2564fa0291e4d4f': '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: with the pool's WETH and USDT balances raised by its reserves, anyone's mint returns 1,000 new units
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c6ef455, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified WETH/USDT pool token (a lookalike Uniswap V2 pair): permit accepts only ECDSA, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; dormant
    (the zero address holds the whole supply; anyone can mint). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover-only check (no 1626ba7e/20c13b0b) and approve's shared routine at 0x2913 are in the bytecode; supply 1000 all at 0x0 and the mint simulation back 'dormant'"
  claims: "45d5768228db3af660d3888cee5d2afb4f952741d565484d2d77d80a4effb507"
related: []
---

## What happens

This WETH and USDT pool token lets a holder approve a spender by ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. The zero address holds the whole supply, so the permit is dormant until someone adds liquidity.

## Evidence

- [permit](https://etherscan.io/address/0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e#code) recovers the signer with ecrecover and reverts unless it is the holder; it never asks ERC-1271.
- [approve](https://etherscan.io/address/0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e#code) sets the caller's allowance with the same routine as permit, with no signature.
- [Supply](https://etherscan.io/address/0x7c6ef45542cab51faa3aeac431ab08a61ca5df4e#code): the zero address holds all of it; anyone who deposits both tokens can mint more.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. permit (0xd505accf) checks the deadline against the block time, builds the EIP-712 digest with the stored domain separator, the permit type hash and the holder's nonce, calls precompile 1 with all remaining gas and reverts with 'UniswapV2: INVALID_SIGNATURE' unless the recovered address is nonzero and equals the holder. It then jumps to the allowance routine at 0x2913, which emits Approval. approve (0x095ea7b3) passes the caller to the same routine. No ERC-1271 call exists. The permit has no flag, window or cap beyond the deadline and nonce. totalSupply and the zero address's balance are both 1,000 units. A simulated mint, with the pool's WETH and USDT balances raised by its reserves, returns 1,000 new units.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the code.
- Ruled out: a break under EIP-8151 alone: the recovery forwards all remaining gas (PUSH1 0x01 GAS STATICCALL), and the dossier lists no replay.
- Ruled out: a direct path missing: approve gives the same allowance from the caller with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
