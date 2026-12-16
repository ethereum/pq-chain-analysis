---
id: contract-d184d634-signed-shortcut-lost
format: 2
title: Permit of this WETH/USDT liquidity token stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost and approve stays open; nobody but the zero address holds the token.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  code: bytecode
  code_url: https://etherscan.io/address/0xd184d63431bae0e2927bbb90a81a62686606fb6a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a permit once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: name()(string)
  is: Uniswap V2
  says: the contract's name() reads Uniswap V2
  for:
  - what
- id: token0
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is the WETH contract
  for:
  - what
- id: token1
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is the USDT contract
  for:
  - what
- id: weth-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token0's symbol() reads WETH
  for:
  - what
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token1's symbol() reads USDT
  for:
  - what
- id: permit-sel
  selector: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - notes
- id: permit-cmp
  bytecode: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  has: 600051168015159081611aad575b50612c54565b613a27565b905073ffffffffffffffffffffffffffffffffffffffff83161438611aa2
  says: permit requires the recovered address to be non-zero and equal to the owner before approving
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  has: 838052039060015afa
  says: permit staticcalls the ecrecover precompile at address 1 with all remaining gas
  for:
  - notes
- id: bad-sig
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the owner reverts with INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is absent too
  for:
  - evidence-1
- id: approve
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any account can set an allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's total supply is 1,000
  for:
  - evidence-2
  - justification
  - what
- id: zero-holds
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 tokens
  for:
  - evidence-2
  - justification
  - what
- id: mint-open
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x10e6d5bf58122eafec788393e9d2205986f1a2ea2734f4a0a8ce147431dc3fa0': '0x0000000000000000000000000000000000000000000000000de0b6b3a803fbdf'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x1e44e1c374afa2a2f66d70600b967e32b6be1c1038c7487ac5fae0e08180fe74': '0x0000000000000000000000000000000000000000000000000000000005f5e101'
  is: 100000000000
  says: with 1 WETH and 100 USDT more deposited, any caller's mint creates new tokens
  for:
  - what
- id: approve-sel
  selector: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - notes
- id: factory
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: factory() returns 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: that factory's WETH/USDT pair is another address
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  is: 10484703
  says: the contract holds 10,484,703 wei of WETH
  for:
  - notes
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  is: 1
  says: the contract holds 1 base unit of USDT
  for:
  - notes
- id: bal-c39e
  call: '0xc39ef963053c9d168416478a7ed541d2a70b5529'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  is: 999999999999999000000
  says: the contract holds 999,999,999,999,999,000,000 units of the token at 0xc39e
  for:
  - notes
- id: c39e-sym
  call: '0xc39ef963053c9d168416478a7ed541d2a70b5529'
  fn: symbol()(string)
  is: USDT
  says: the token at 0xc39e's symbol() reads USDT
  for:
  - notes
- id: bal-self
  call: '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd184d63431bae0e2927bbb90a81a62686606fb6a'
  is: 0
  says: the contract holds none of its own liquidity token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d184d634, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp, bad-sig and no-1271 show an owner-only ecrecover permit, approve stays open, and supply/zero-holds/mint-open back the stated dormant state"
  claims: "1ce003c39f9df2eeb4f402fe1ffc06ae3cec2ab4a0b84febe67125bbae368682"
related: []
---

## What happens

This contract, named Uniswap V2, issues a WETH/USDT liquidity token whose permit takes only the holder's ECDSA signature. A holder whose account takes real code loses permit but can still call approve. Dormant: all 1,000 tokens sit at the zero address; anyone who deposits both and mints reopens it.

## Evidence

- [permit](https://etherscan.io/address/0xd184d63431bae0e2927bbb90a81a62686606fb6a#code) recovers with ecrecover, reverts with INVALID_SIGNATURE unless it is the holder, and never calls ERC-1271.
- [totalSupply and balanceOf](https://etherscan.io/address/0xd184d63431bae0e2927bbb90a81a62686606fb6a#readContract) read 1,000 tokens, all held by the zero address.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline, increments the owner's nonce, hashes the EIP-2612 permit struct under the stored domain separator, and staticcalls the ecrecover precompile with all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE', and on success writes the allowance. approve (0x095ea7b3) sets the same allowance for the caller with no signature. The code is unverified; the path was read from the bytecode. totalSupply is 1,000 and the zero address holds all of it, so no holder exists who could sign a permit at the block. mint(address) has no caller check: with WETH and USDT balances of the contract raised in a simulated call, a call from an arbitrary address mints 100,000,000,000 new tokens, so anyone who deposits both tokens can create holders and the signed path opens again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the code, so a holder with real code has no other signed route.
- Ruled out: a fixed gas amount: the precompile call pushes address 1 and forwards GAS, so nothing breaks under the change with nobody migrating.
- Ruled out: being a factory pair: factory() returns 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f, whose getPair(WETH, USDT) returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, another address.
- Ruled out: holdings: it holds 10,484,703 wei of WETH, 1 base unit of USDT, 999,999,999,999,999,000,000 units of a token at 0xc39ef963053c9d168416478a7ed541d2a70b5529 whose symbol() reads USDT, and none of its own token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
