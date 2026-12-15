---
id: contract-c396e955-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit here
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  code: bytecode
  code_url: https://etherscan.io/address/0xc396e955425ffccdbfbe61759aa40f6b4aa8491e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for these pool shares before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - action
  - justification
  - what
- id: approve
  selector: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: approve(address,uint256)
  says: the runtime code has the approve selector
  for:
  - action
  - justification
  - what
- id: ecdsa
  bytecode: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  has: 6101e280820193601f1981019281900390910190855afa
  says: the runtime code has a staticcall that forwards all gas, laid out as a call to the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  has: 20c13b0b
  absent: true
  says: the runtime code does not hold the legacy ERC-1271 selector 0x20c13b0b
  for:
  - evidence-1
  - what
- id: t0
  call: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
  for:
  - what
- id: t1
  call: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is 0xdac17f958d2ee523a2206206994597c13d831ec7
  for:
  - what
- id: s0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token0's symbol is WETH
  for:
  - what
- id: s1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token1's symbol is USDT
  for:
  - what
- id: supply
  call: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: totalSupply()(uint256)
  is: 1000
  says: the total supply of pool shares is 1,000
  for:
  - evidence-2
  - what
- id: zero
  call: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 pool shares
  for:
  - evidence-2
  - what
- id: reserves
  call: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 19486487
  - 1
  - 1740199331
  says: the reserves are 19,486,487 and 1, last updated at timestamp 1740199331 (2025-02-22)
  for:
  - evidence-2
- id: mintopen
  call: '0xc396e955425ffccdbfbe61759aa40f6b4aa8491e'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x58d41b1b483b522b4d1fbe5fdcae10f2306bec51e26db3c166c442980c727241': '0x00000000000000000000000000000000000000000000000000000004897c31d8'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x8f38e1b4494b6397e82e809b6e001409b0e8af2c105d521b8965f55a8f88fdca': '0x00000000000000000000000000000000000000000000000000000000000003e9'
  is: 999000
  says: with the pair's token balances raised by override, mint from an arbitrary account returns 999,000 shares
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c396e955, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen by adding liquidity, direct approve
    remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via all-gas ecrecover with no ERC-1271 selector beside approve; dormant state backed by supply, zero-holder and mint-override reads"
  claims: "3a34ebc02dfd44b05d1c56ffc1478efcf388f75b9a0cc95325ecc8941fa2a73b"
related: []
---

## What happens

This WETH/USDT pool share token lets a holder approve a spender by ECDSA-signed permit or by direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. It is dormant: the zero address holds all 1,000 shares, but anyone who adds both tokens can mint more.

## Evidence

- [permit](https://etherscan.io/address/0xc396e955425ffccdbfbe61759aa40f6b4aa8491e#code) recovers the signer with ecrecover and makes no ERC-1271 call.
- [Pool state](https://etherscan.io/address/0xc396e955425ffccdbfbe61759aa40f6b4aa8491e#readContract): 1,000 shares in all, held by the zero address; reserves last synced at timestamp 1740199331 (2025-02-22).

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (token0 WETH 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2, token1 USDT 0xdac17f958d2ee523a2206206994597c13d831ec7). permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the stored nonce, calls the ecrecover precompile with all gas, and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with 'UniswapV2: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender directly. No ERC-1271 selector is in the code. Under EIP-8151 a holder whose account has real code gets no address back, so its permit reverts; approve still works for it. Judged from the disassembly; the source is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a signature checked later: permit uses the signature in the same call, so no other party holds it.
- Ruled out: closed for good: minting is not gated on the caller; with both token balances of the pair raised by a state override, mint from 0x1111111111111111111111111111111111111111 returns 999,000 shares.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
