---
id: contract-d5a5b39b-signed-shortcut-lost
format: 2
title: Holders of this LP token lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  code: bytecode
  code_url: https://etherscan.io/address/0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: symbol()(string)
  is: UNI-V2
  says: the token at this address calls itself UNI-V2
  for:
  - what
- id: token0
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: its first pooled token is WETH's address
  for:
  - what
- id: token1
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: token1()(address)
  is: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  says: its second pooled token is the KSX token's address
  for:
  - what
- id: weth-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the first pooled token's symbol is WETH
  for:
  - what
- id: ksx-sym
  call: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  fn: symbol()(string)
  is: KSX
  says: the second pooled token's symbol is KSX
  for:
  - what
- id: factory
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: it names Uniswap's V2 factory as its factory
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  is: '0xb9e1e7a38eddc0e3fd6aef46fcaf7d38544761c7'
  says: the factory lists another address as the WETH-KSX pair, not this one
  for:
  - notes
- id: permit-ok
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c91e16a51a7b784261c01e73c4a63576fb1b3b852995be0331888e4a289d4fcd076db0414ad0d467d3d5d419c4a79b55148d4ab86959fad6212e8493abde5e3bb'
  is: 0x
  says: a permit ECDSA-signed by the holder's key, sent by anyone, succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c91e16a51a7b784261c01e73c4a63576fb1b3b852995be0331888e4a289d4fcd076db0414ad0d467d3d5d419c4a79b55148d4ab86959fad6212e8493abde5e3bb'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a signature that does not recover the named holder is refused
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  has: 60015afa
  says: the code calls the ecrecover precompile, passing all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x2222222222222222222222222222222222222222'
  is: true
  says: a holder sets its own allowance by a direct approve call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: totalSupply()(uint256)
  is: 1000
  says: the LP token's supply is 1,000 base units
  for:
  - evidence-3
  - what
- id: zero-bal
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 base units of the supply
  for:
  - evidence-3
  - what
- id: mint-open
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  is: 1000000000000000000
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x86ffd1879b930c24e5ecda2144d9d65321ecf514133f91f583970145bfe5ca85': '0x00000000000000000000000000000000000000000000000000038d7ea4c68001'
    '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f':
      stateDiff:
        '0x0b0996c16e0870b53dae1cd6ba0c402194fb3cefb201bd777175a6ea18fc6efb': '0x00000000000000000000000000000000000000000000003635c9adc5deaf4240'
  says: after both tokens are added, any caller mints new LP tokens to any address
  for:
  - what
- id: mint-now
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: without added tokens a mint call mints nothing and reverts
  for:
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  is: 1
  says: the address holds 1 wei of WETH
  for:
  - notes
- id: ksx-bal
  call: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  is: 1000000
  says: the address holds 1,000,000 base units of KSX
  for:
  - notes
- id: own-bal
  call: '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35'
  is: 0
  says: the address holds none of its own LP token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5a5b39b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen by adding liquidity, direct approve
    remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only the named holder by ECDSA with no ERC-1271 (permit-ok, permit-bad, no-1271), approve stays direct (approve-ok); dormant: supply all at zero address, mint reopens it"
  claims: "9a5ddc71be1f0ed0462106420bb15287a42190f73e9966164d5ad3b7794b302d"
related: []
---

## What happens

This WETH-KSX LP token lets a holder approve a spender by ECDSA-signed permit or by direct approve. Only the zero address holds it, so permit is dormant; anyone adding both tokens can mint more and reopen it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35#code) accepts a signature only when ECDSA recovers the named holder; the code holds no ERC-1271 check.
- [approve](https://etherscan.io/address/0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35#code) lets a holder approve a spender by its own call, with no signature.
- [totalSupply](https://etherscan.io/address/0xd5a5b39b375a535c8dac0776ed1195ceb2a63b35#code) is 1,000 base units, all held by the zero address.

## Reviewer notes

### Mechanism

The code is unverified; this reading rests on the bytecode and on calls at the block. permit calls the ecrecover precompile with all remaining gas (ecrec) and succeeds when the recovered address is the named holder (permit-ok); otherwise it reverts with INVALID_SIGNATURE (permit-bad). Neither ERC-1271 selector is in the code (no-1271, no-1271-legacy), so the holder's account is never asked. approve succeeds as a direct call with no signature (approve-ok). The supply is 1,000 base units, all at the zero address (supply, zero-bal), so no holder can sign a permit today. mint has no caller check: with both tokens added it mints to any address (mint-open); without them it reverts (mint-now).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas limit that breaks with nobody migrating: the recovery is passed all remaining gas (ecrec).
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector is in the code (no-1271, no-1271-legacy).
- Ruled out: That this is the pair Uniswap's factory lists for WETH and KSX: the factory returns another address (factory, getpair).
- Ruled out: Holdings: 1 wei of WETH and 1,000,000 base units of KSX, and none of its own LP token (weth-bal, ksx-bal, own-bal).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
