---
id: contract-799f8eca-signed-shortcut-lost
format: 2
title: TacoSwap WETH/eTACO liquidity holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  code: bytecode
  code_url: https://etherscan.io/address/0x799f8eca11edea0c71e2a88e0197a048de07cba1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders whose accounts take real code to call approve directly, since their permit signatures
  stop working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
- id: approve-sel
  selector: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-3
- id: no-1271
  selector: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  selector: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: owner-eq
  bytecode: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  has: 6001600160a01b038116158015906117cf5750886001600160a01b0316816001600160a01b031614
  says: after the recovery, permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: all-gas
  bytecode: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  has: 601f1981019281900390910190855afa
  says: the recovery call in permit is GAS STATICCALL, forwarding all remaining gas
  for:
  - notes
- id: permit-err
  bytecode: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  has: 5461636f7377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the text TacoswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-ok
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000000000001cde73a54090ba72357e46f1bb01145a434d447db66ab468449318a19b62baba23693e42c55329ffeb6c34f506cd259cebd7d64bd7b80d3978d375e5b16e3583db'
  is: ''
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - justification
  - what
- id: permit-wrong-owner
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000000000001cde73a54090ba72357e46f1bb01145a434d447db66ab468449318a19b62baba23693e42c55329ffeb6c34f506cd259cebd7d64bd7b80d3978d375e5b16e3583db'
  reverts_with: 'TacoswapV2: INVALID_SIGNATURE'
  says: the same signature naming another owner reverts with the invalid signature error
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the permit owner approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: typehash
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the EIP-2612 Permit typehash
  for:
  - evidence-2
- id: domain
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xfbc02b6f2617fdd7d4bb25309dd637a81a4f236759c673656b2d8552646733e1'
  says: the domain separator the accepted signature was built over
  for:
  - evidence-2
- id: nonce
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the test owner's nonce is 0, the one the accepted permit used
  for:
  - evidence-2
- id: name
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: name()(string)
  is: TacoSwap LP Token
  says: the token calls itself TacoSwap LP Token
  for:
  - what
- id: symbol
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: symbol()(string)
  is: TLP
  says: the token's symbol is TLP
  for:
  - notes
- id: token0
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair's first token is WETH
  for:
  - notes
- id: token1
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: token1()(address)
  is: '0xfbbd3865ec81fcd1105219a51f0684cd288eca42'
  says: the pair's second token is the eTACO token contract
  for:
  - notes
- id: taco-name
  call: '0xfbbd3865ec81fcd1105219a51f0684cd288eca42'
  fn: name()(string)
  is: eTACO Token
  says: the second token calls itself eTACO Token
  for:
  - notes
- id: factory
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: factory()(address)
  is: '0x82690eefca40765611fae3ee9095fc909474a6d6'
  says: the pair names its factory
  for:
  - notes
- id: getpair
  call: '0x82690eefca40765611fae3ee9095fc909474a6d6'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xfbbd3865ec81fcd1105219a51f0684cd288eca42'
  is: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  says: the factory lists this address as its WETH/eTACO pair
  for:
  - what
- id: supply
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 liquidity units exist at the block
  for:
  - what
- id: lp-zero
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 units sit at the zero address
  for:
  - what
- id: lp-self
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  is: '0'
  says: the pair holds none of its own liquidity tokens
  for:
  - notes
- id: reserves
  call: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '2'
  - '647920'
  - '1624874713'
  says: the reserves are 2 wei of WETH and 647,920 base units of eTACO
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  is: '2'
  says: the pair holds 2 wei of WETH, equal to its reserve
  for:
  - notes
- id: taco-bal
  call: '0xfbbd3865ec81fcd1105219a51f0684cd288eca42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  is: '647920'
  says: the pair holds 647,920 base units of eTACO, equal to its reserve
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: no-owner
  selector: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - notes
- id: no-sweep
  selector: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: sweep(address)
  absent: true
  says: the code has no sweep(address) function
  for:
  - notes
- id: no-rescue
  selector: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: the code has no transferAnyERC20Token function
  for:
  - notes
- id: code
  code: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  is: contract
  bytes: 8660
  says: the address runs 8,660 bytes of its own code
  for:
  - notes
- id: impl-slot
  storage: '0x799f8eca11edea0c71e2a88e0197a048de07cba1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-799f8eca, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified TacoSwap WETH/eTACO pair (listed by its factory): permit accepts only ECDSA, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live.
    Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts a test owner's permit and permit-wrong-owner reverts at the block; owner-eq bytes, no 1271 selector and approve-direct returning true settle PQ-19"
  claims: "61c4f6b50619fd19e9501d1c8168754baee6c0baeaa806af416a6b5ac392f301"
related: []
---

## What happens

This TacoSwap WETH/eTACO pair's permit sets an allowance for the address an ECDSA signature recovers. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. Permit is live at the block; all 1,000 units of the token sit at the zero address.

## Evidence

- [The code](https://etherscan.io/address/0x799f8eca11edea0c71e2a88e0197a048de07cba1#code) is unverified; permit requires the recovered signer to be non-zero and equal to the owner named in the call.
- [The code](https://etherscan.io/address/0x799f8eca11edea0c71e2a88e0197a048de07cba1#code) accepts a valid permit at the block and reverts with 'TacoswapV2: INVALID_SIGNATURE' when another owner is named.
- [The code](https://etherscan.io/address/0x799f8eca11edea0c71e2a88e0197a048de07cba1#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified 8,660-byte Uniswap V2 style pair (name TacoSwap LP Token, symbol TLP); the factory lists it as its WETH/eTACO pair. permit checks the deadline, builds the EIP-712 digest over the Permit typehash and the stored domain separator, and recovers the signer with a STATICCALL that forwards all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts with TacoswapV2: INVALID_SIGNATURE. A permit signed by a test key is accepted at the block, and the same signature naming another owner reverts. approve sets the caller's allowance directly. Neither ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with real code: neither isValidSignature selector is in the code, and permit accepts only a recovered address equal to the owner.
- Ruled out: A fixed gas amount: the recovery call forwards all remaining gas (GAS STATICCALL), and the dossier lists no replay of this address.
- Ruled out: A closed path: a valid permit is accepted at the block; the only guard read is the deadline, which the signer chooses.
- Ruled out: A missing direct path: approve from the same owner returns true at the block.
- Ruled out: A proxy: the address runs 8,660 bytes of its own code and the EIP-1967 implementation slot is empty.
- Ruled out: Holdings: no ETH, 2 wei of WETH and 647,920 base units of eTACO, each equal to its reserve, and none of its own liquidity token; the code has no owner(), sweep(address) or transferAnyERC20Token function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
